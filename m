Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662801;
	b=huPNLbQEQRklOG7XopyUNe4gDOveOjYhQaoBSadMWW9U/r6+swdqgrmgOZSuIQkWHw4B
	 tQo396yVFWJHPcSR7qc0faNuYkfF0NNSu7CmuIO+S6/AwQGt6TPdMcFjjkSYdE3b0YU5E
	 UlGwExAzit0QriZS2Ed+UJ7fDIVTvFQNnMtf86S/m8gs4atU4bExpQ0M+6GczyTAp+qyD
	 n0lSNfVCdOs+1tZJtcHJ2viq1UoKHrU2n5Mgr8dU9bsvKqfjo7RBz4F/UbJW8Ho/oXaIR
	 zw0ND9YqQFpOeqL4Qxah2WaY9oMhHgeBFlXe8Nw9Sz61WCyw0G4cNulyF0e3oEZmn4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662801;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=fUcLOjSHk7FtdxJwUjZEhq5betozwP7B9RSa9Od+E9Y=;
	b=mxkn8LS0JbW98S6HgOFlD31gQ0Iz8kxUfoMgeznd3rMylDBpJ2QrL2+8edasfQ+aRxQb
	 VqYiN6s80fWoq+KmmiNOrh3wzjCntqtiSb3nnS8xcyZ2Dh+OLkN5k30m2SO48sW/GCyDn
	 9z8RhdZ+nbPJe5ORRHsNfiYXB0aulQmE1Tpy2y/KPThfeGZZlRKu4EdYiH8/4E+rSn4zB
	 WC5kJFb6f3NzCF+dLgTm3rXZhppT9YAzmzGeK6snyJ1B94Te+DgteNN1KV1EbbRZfSTVd
	 Z7rQ17mAebk2QYFGubccFu6fG2L0R895TvfCLuD5KpCvc2Lct/tH/1TCby2ie44+mmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CkfB20uF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE478606A337;
	Mon,  7 Dec 2026 17:00:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CkfB20uF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A03F1F00936;
	Mon,  7 Dec 2026 16:59:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796662801;
	bh=fUcLOjSHk7FtdxJwUjZEhq5betozwP7B9RSa9Od+E9Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CkfB20uFmtoAHX8LFNntNY8VXark5SR2f1w+vQuh7uV+WuHbSE+Icf3HXAAGOEAn2
	 TYEVT2FyBwrpte1SuXTH4aO4pcf/h/s/s/UN8vPqdmT/BJYyIYMlq+/QK5kC/IhzEI
	 5xqDqx5148YjVihC8ABaWy1pUJrrAH+lLScC+YaWZQ4JNfeMPVsRV4jDwRBGnXJDB/
	 1x4GUMWki3QcmmIlrTu2Nddz1K/4F2StCMVVg41r5HG90McpyWBzMbu9ylkGCKVLuX
	 7Bjeo7k/11HbIpTN3ksMulwQJ3tvbN7T7a6I62rpgmO4Iw1J7TWYNg1t3oijF/469P
	 2mXsv7KHsZiuA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Stefan Roese <sr@denx.de>,
	Yegor Yefremov <yegorslists@googlemail.com>,
	Mika Westerberg <westeri@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH 06/10] serial: 8250: Clear uart->gpios on unregister and registration failure
Date: Mon,  7 Dec 2026 16:58:23 +0000
Message-ID: <20261207165913.619240-7-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261207165913.619240-1-lee@kernel.org>
References: <20261207165913.619240-1-lee@kernel.org>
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

mctrl_gpio_init() allocates struct mctrl_gpios with devm_kzalloc() tied
to the registering device.  When the port is later unregistered or
registration fails, devres frees that memory while uart->gpios retains a
dangling pointer on the reused static serial8250_ports slot, causing a
use-after-free when the slot is re-bound or handed back to ISA control.

Clear uart->gpios before mctrl_gpio_init(), on registration failure, and
after uart_remove_one_port() in serial8250_unregister_port().

Fixes: 4a96895f74c9 ("tty/serial/8250: use mctrl_gpio helpers")
Closes: https://sashiko.dev/#/bug/linux-794f0c11-2b9a-449d-9b2a-cef585bb61a7
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/tty/serial/8250/8250_core.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/8250/8250_core.c
index a14e31d3dd75..777c1c4ecf93 100644
--- a/drivers/tty/serial/8250/8250_core.c
+++ b/drivers/tty/serial/8250/8250_core.c
@@ -804,6 +804,7 @@ static int __serial8250_register_8250_port(struct uart_8250_port *uart,
 	 * Only call mctrl_gpio_init(), if the device has no ACPI
 	 * companion device
 	 */
+	uart->gpios = NULL;
 	if (uart->port.dev && !has_acpi_companion(uart->port.dev)) {
 		struct mctrl_gpios *gpios = mctrl_gpio_init(&uart->port, 0);
 		if (IS_ERR(gpios))
@@ -933,6 +934,7 @@ struct uart_8250_port *serial8250_register_8250_port(const struct uart_8250_port
 	ret = __serial8250_register_8250_port(uart, up);
 	if (ret < 0) {
 		uart->port.dev = NULL;
+		uart->gpios = NULL;
 		return ERR_PTR(ret);
 	}
 
@@ -957,6 +959,7 @@ void serial8250_unregister_port(struct uart_8250_port *uart)
 	}
 
 	uart_remove_one_port(&serial8250_reg, &uart->port);
+	uart->gpios = NULL;
 	if (serial8250_isa_devs) {
 		uart->port.flags &= ~UPF_BOOT_AUTOCONF;
 		uart->port.type = PORT_UNKNOWN;
-- 
2.56.1.915.g69d5ec7298-goog

