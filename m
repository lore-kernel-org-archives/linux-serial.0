Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533482;
	b=mf7TMCbU5AaZ70Zyg+er8hY/Ylvi/M1IdEdGLSzP2NJa55nIEpvsGkKB3MaydoSNLwt7
	 q8PhfBOTNDq2go8IW3GUmcPXyQrBSc7yjo/kXLcZxq53IOsNV1XY63y2wGG5U+/H7Y4a4
	 sxj8Ly4cVJSSUgS7zjgG+m0g233OrgQybH4npwLqP0Z3QA84y6zedWO+gWGdS3EkfDzN4
	 8qxCvlrVjzJO42f64XGTZg81QPLPJlAh1F8ph4Z9ySAllKwfou78fbdeBTLRof9e7nHb0
	 2V+S5hoRN/A7TUsnq3rlB+BEzGiZtE6h//kaRLRHMwv3a6aeE3JrzDrhWqsLWmDqYtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533482;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/5kJYVb17aH/zy5k9TUbbBAg0R2Ge8H7TiWzNzD+Zug=;
	b=3qb/caOo3bWo9S0oQ3RsjFw7TVL3mov7sX71SExLgcxgWgfqtIC1iBtUQzXKEjw+X9BK
	 iqbr6qYx9cQ1lTGHDEEZWB9istLATwshNtOCPrrDOGJxiBk61QVBGcQJTIGjc3RGs6q2W
	 WFMQf/3hJWtZFp5D5vBT6vPr1utiI3ooBHdPpSsngjDvjFVE+/97qX4PGd5JEkz05pUK8
	 NeuqJQgC0vMuIuxsvvvlVg32Qj4oUlc4bqRQ4t9PgvK8MgsjqP28zsy7lJ/haTWFfrkf7
	 wJpdVknih+bExmWjUiZjbhS/AeJ3utEuHRwL1eDKe5Tu34md3CJaBD7+LRlGlstJtsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jCM6pLLz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 296A6606F3D4;
	Thu, 17 Dec 2026 18:51:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jCM6pLLz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C25631F000D9;
	Thu, 17 Dec 2026 18:51:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797533482;
	bh=/5kJYVb17aH/zy5k9TUbbBAg0R2Ge8H7TiWzNzD+Zug=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jCM6pLLz7FI6RyJgkip/IjClDjNa0dKkZoKVOJwozl4l2ytklwPkt9EOp0eI36pyi
	 YXUjizmsXoxOJhW5IiNGUQg2fyYOvoPgVuwYhetR0ehwxCPMX3QnbsCutKLNpXBFAh
	 itlQfWFZxFP9kWF1LFFjHhYKLcFNrFOkDJeSy353Pr453xVCJmYqQYVIcRv52+quyn
	 oo9OZhSGMu0tKHWGemNBD2nzJWZdRKgCbQ6NTvln0WtCtneG2Y/G8p53ALN58EE0fp
	 wFUeBuh0GuZqu4XMPzK0aF6JzUCrBs+08e4KiKPrR8/eRaa3R9you04hDP5lxHmboS
	 X/RnQ9eWnTnEw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Jingchang Lu <b35083@freescale.com>,
	linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v2 1/2] serial: fsl_lpuart: Serialise lpuart_ports[] lifetime across probe and remove
Date: Thu, 17 Dec 2026 18:50:58 +0000
Message-ID: <20261217185111.3570567-2-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
In-Reply-To: <20261217185111.3570567-1-lee@kernel.org>
References: <20261217185111.3570567-1-lee@kernel.org>
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

lpuart_probe() stores the devm-allocated sport pointer in the global
lpuart_ports[] array before probe completes, without checking whether
the slot is already occupied, and neither the probe error paths nor
lpuart_remove() clear it.  A duplicate alias ID can overwrite an active
port, and console callbacks indexing lpuart_ports[] can dereference
freed memory after probe failure or device removal.

Publish lpuart_ports[sport->port.line] and lpuart_reg.cons only
immediately before uart_add_one_port(), reject an already-occupied slot
with -EBUSY, and serialise lpuart_ports[] publication and teardown
together with uart_add_one_port() and uart_remove_one_port() under a
dedicated lpuart_ports_lock mutex.

Fixes: c9e2e946fb0b ("tty: serial: add Freescale lpuart driver support")
Closes: https://sashiko.dev/#/bug/linux-59bcc4d5-34de-4b20-87b0-a8619eb145e3
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Use scoped_guard(mutex, &lpuart_ports_lock) across
   uart_add_one_port() and uart_remove_one_port()
 - Rebase onto latest linux-next

 drivers/tty/serial/fsl_lpuart.c | 38 ++++++++++++++++++++++++---------
 1 file changed, 28 insertions(+), 10 deletions(-)

diff --git a/drivers/tty/serial/fsl_lpuart.c b/drivers/tty/serial/fsl_lpuart.c
index aaa2365090b5..29c0a9886053 100644
--- a/drivers/tty/serial/fsl_lpuart.c
+++ b/drivers/tty/serial/fsl_lpuart.c
@@ -18,6 +18,7 @@
 #include <linux/iopoll.h>
 #include <linux/irq.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/of.h>
 #include <linux/of_dma.h>
 #include <linux/pinctrl/consumer.h>
@@ -2505,6 +2506,9 @@ static const struct uart_ops lpuart32_pops = {
 
 static struct lpuart_port *lpuart_ports[UART_NR];
 
+/* Held across uart_add/remove_one_port(); console callbacks must not take it. */
+static DEFINE_MUTEX(lpuart_ports_lock);
+
 #ifdef CONFIG_SERIAL_FSL_LPUART_CONSOLE
 static void lpuart_console_putchar(struct uart_port *port, unsigned char ch)
 {
@@ -2959,17 +2963,12 @@ static int lpuart_probe(struct platform_device *pdev)
 		return ret;
 	sport->port.uartclk = lpuart_get_baud_clk_rate(sport);
 
-	lpuart_ports[sport->port.line] = sport;
-
 	platform_set_drvdata(pdev, &sport->port);
 
-	if (lpuart_is_32(sport)) {
-		lpuart_reg.cons = LPUART32_CONSOLE;
+	if (lpuart_is_32(sport))
 		handler = lpuart32_int;
-	} else {
-		lpuart_reg.cons = LPUART_CONSOLE;
+	else
 		handler = lpuart_int;
-	}
 
 	pm_runtime_use_autosuspend(&pdev->dev);
 	pm_runtime_set_autosuspend_delay(&pdev->dev, UART_AUTOSUSPEND_TIMEOUT);
@@ -2985,7 +2984,20 @@ static int lpuart_probe(struct platform_device *pdev)
 	if (ret)
 		goto failed_get_rs485;
 
-	ret = uart_add_one_port(&lpuart_reg, &sport->port);
+	scoped_guard(mutex, &lpuart_ports_lock) {
+		if (lpuart_ports[sport->port.line]) {
+			ret = -EBUSY;
+		} else {
+			if (lpuart_is_32(sport))
+				lpuart_reg.cons = LPUART32_CONSOLE;
+			else
+				lpuart_reg.cons = LPUART_CONSOLE;
+			lpuart_ports[sport->port.line] = sport;
+			ret = uart_add_one_port(&lpuart_reg, &sport->port);
+			if (ret)
+				lpuart_ports[sport->port.line] = NULL;
+		}
+	}
 	if (ret)
 		goto failed_attach_port;
 
@@ -2997,7 +3009,10 @@ static int lpuart_probe(struct platform_device *pdev)
 	return 0;
 
 failed_irq_request:
-	uart_remove_one_port(&lpuart_reg, &sport->port);
+	scoped_guard(mutex, &lpuart_ports_lock) {
+		uart_remove_one_port(&lpuart_reg, &sport->port);
+		lpuart_ports[sport->port.line] = NULL;
+	}
 failed_attach_port:
 failed_get_rs485:
 failed_reset:
@@ -3011,7 +3026,10 @@ static void lpuart_remove(struct platform_device *pdev)
 {
 	struct lpuart_port *sport = platform_get_drvdata(pdev);
 
-	uart_remove_one_port(&lpuart_reg, &sport->port);
+	scoped_guard(mutex, &lpuart_ports_lock) {
+		uart_remove_one_port(&lpuart_reg, &sport->port);
+		lpuart_ports[sport->port.line] = NULL;
+	}
 
 	lpuart_disable_clks(sport);
 
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

