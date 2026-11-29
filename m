Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795937302;
	b=qjQhAdgxY3S//sE3iDldvlsOb0OiWaPZMGWXkHm9PMTUo9VLDmnJDzQ3obrQRTVgGfFc
	 XAdpnhIGxQRZPbJSjKKwIv55gg9r4dKeylLkf+15V7OAhDp5gH7oQgLZBfuLPz5dzVcK5
	 XWijDNi2tqLz9yZQIuD7ZXKvGCzgFVKsXXFKx/Pz3zh/okN5bY1phCDNfDC52hMQHJh4u
	 +5aOl80PkcP6DntwWsDfGWQFqYZU7fbSyxYqwpebe4iflYltQwBRpVH1uQ0Grxw/q0Bqb
	 qPXfXmnL0wUrvopOSaHVBY+ABxOAsfxyyGTiqC6z6gVzHu4gfJ8p1n+qwUT4mb23tLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795937302;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kK0qAF/cBVnyiJ+7YVUfsCfVNXGgDDNdqJXgTDqPRic=;
	b=IoeEr6DmE9bLcT/cLQpy4ivJDu4C9LRNp6i3Qm6gXkkoVAL6p3WuXWbQunkaMGSG/wQB
	 U48ikw9dMrqG1kfftgPVOz7hnsZgljtcJgL08/o9QvmY+0niaoG8vE3A5WJRGYAbOBs3c
	 +Tg9q/PxrYG7gMTbN+mx5ccplePwE+hK+98l8o/NmgtbLocBsFJlPlvaa0oUJwoIz3f82
	 XdXLA5on3PfIsixPTFBfuQFJvySDHQGbG8RYGs+wn8lVR0mjTexmu9j+vwJ39kANRFvJZ
	 uvbtQRBi0Kr4NOuiJwtJgkHUTHEuYaJxns3An9Ok/dzVQ1oaKQtyPkYrS9Z2cZ+seAQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kSTB4GiX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 816DF606A31C;
	Sun, 29 Nov 2026 07:28:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kSTB4GiX
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795937301;
	b=O7F2Bsc8tdJqCbFB32MJ1nk7ZleuiBdFAAdjs2f7JEISQqdRPWP2o84rtHwVBSz75/hn
	 Jq6ckMqTGZ6FhoO5ZlUI1+OivQl5eop9kSr6olqSFw276PwT/Elk1vPKwjrlyUKDc0W0a
	 DQZcPNppM1RFJNZBDFcod3PLaahih7IZgH0SvsWL/sMn5RasXLPg9ontUGOgb9jO5i7RQ
	 +KlDerVB8zBM+Qr7SLhcmAxMSc5kwNtczQWdaHS0QjDsJnYGPDI3AoJ/RhR3mYj4MnWHW
	 V/CTJ3jhNgwdoabqdOKXe8UY7ipquvNoeReSVUx6tVXlaKWaOuQhdvwGsYsvLrSB1tg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795937301;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kK0qAF/cBVnyiJ+7YVUfsCfVNXGgDDNdqJXgTDqPRic=;
	b=bnQvxvQuPHD64WBQ9NacZYAU73e7wCLJbULJU+iHlIGVUyZ+Hxd4qXt+Y6T90eQAVb+g
	 VecVY3MYEI1MYldpHxugY5ffCAyhnJ8jLq9DleAwegiHKN6MSpnZTdmmCJBxBqJJrptxL
	 8H1ZWCBieGqcns39Cm9P8T5vC8l/BUYFsD+ec/6TpXJRaEHbI4o4hDe6l9kcVNSWCu8es
	 vXgh6iTdk3KFYhLdU3+PLyO+3ui2nvKqfbzBe2ia0FuESBiE5tT7J9VQmkT7AyQxua7q1
	 eP/QTLSkgI45nGzOoKqHojmdU0ubOYC94zo7w1SO/ZxsZb4E3Hp/JBex0RRPUWTqv4w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AD93C1F00897;
	Sun, 29 Nov 2026 07:28:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795937301;
	bh=kK0qAF/cBVnyiJ+7YVUfsCfVNXGgDDNdqJXgTDqPRic=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=kSTB4GiXM6yIi2ZrunQ7LFWg5nj1Yrai/0/RDPFrq10bRQKN+J7nAy/DNPiqlYj/y
	 v/XsCKf5tqRwCJN7Txpjrb0Egwl12L8K7b2+bpHNZW52dowgLOLqgP2637tFsxK5Ie
	 L8XZzaHKwGoFsuPE+UkkAhZx5xN2VuJboOfjdfJiQAUWw4xpa6eO5Xzi/i0kfrHqJe
	 DJHmtoXG9X0yRgMClBkEsdNd/CX9PmaQ/RCq4HkYH7581w0FiTDIaGBiY1dxW40XVQ
	 hHdch1eSt9vMlnMAIGTfb0q/2Vd5TGzxK74qE2jML9K/feUw+ZBVRxzr0Q0Xs3WD9m
	 lKSy+24u0EtzA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3A7514E390;
	Sun, 29 Nov 2026 07:28:14 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Sun, 29 Nov 2026 11:28:12 +0400
Subject: [PATCH] serial: mvebu-uart: disable the clock when probe fails
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261129-s2p-v08-v1-1-342b7170e692@mbzuai.ac.ae>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMyw5AMBCF4VeRWWvSDpHWq4iFy2AskA6NRLy7Y
 vkl/zkXCHkmgTK5wFNg4XWJMGkC3dQsIynuowE1FsagU4KbCtoqdDor7JBbdAZivXka+Pyeqvq
 3HO1M3f7O4b4fVqSeJ2sAAAA=
X-Change-ID: 20261129-s2p-v08-290368f48291
To: =?utf-8?q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 Gregory CLEMENT <gregory.clement@bootlin.com>, 
 Allen Yan <yanwei@marvell.com>, Miquel Raynal <miquel.raynal@bootlin.com>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795937293; l=2392;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=hghaCF2fU/ZFcqkvVaygzboE5IQocKQyETDzX3KwuEo=;
 b=rpiweBq1RCWpOMuY/mwRIIIovnnM25FxzZH+janukwqG3M744q0+C2XZm7/Xn7vkVZL0AWjQf
 ccA0hN1RAB6B+VsKM3J8iyEzCpTJUMIuWckz8wXzLFgB4y3fDGJ2O1L
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

mvebu_uart_probe() prepares and enables the UART clock, but the later
returns for a missing interrupt, including -EPROBE_DEFER from
platform_get_irq(), and for a failed uart_add_one_port() leave it
enabled. The clock comes from devm_clk_get(), so devres only puts it,
and every deferred probe raises the enable count by one more.

Disable and unprepare the clock through a devres action registered
right after it is enabled.

Fixes: 68a0db1d7da2 ("serial: mvebu-uart: add function to change baudrate")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
Found by the spec2patch formal prover, with the help of an AI coding
assistant (Claude); I reviewed the analysis and the fix.
---
 drivers/tty/serial/mvebu-uart.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/mvebu-uart.c b/drivers/tty/serial/mvebu-uart.c
index 8a61517d81f2..d344ad2023a3 100644
--- a/drivers/tty/serial/mvebu-uart.c
+++ b/drivers/tty/serial/mvebu-uart.c
@@ -864,6 +864,11 @@ static const struct of_device_id mvebu_uart_of_match[];
 /* Counter to keep track of each UART port id when not using CONFIG_OF */
 static int uart_num_counter;
 
+static void mvebu_uart_clk_disable(void *data)
+{
+	clk_disable_unprepare(data);
+}
+
 static int mvebu_uart_probe(struct platform_device *pdev)
 {
 	const struct of_device_id *match = of_match_device(mvebu_uart_of_match,
@@ -871,7 +876,7 @@ static int mvebu_uart_probe(struct platform_device *pdev)
 	struct uart_port *port;
 	struct mvebu_uart *mvuart;
 	struct resource *reg;
-	int id, irq;
+	int id, irq, ret;
 
 	/* Assume that all UART ports have a DT alias or none has */
 	id = of_alias_get_id(pdev->dev.of_node, "serial");
@@ -935,8 +940,14 @@ static int mvebu_uart_probe(struct platform_device *pdev)
 			return PTR_ERR(mvuart->clk);
 		}
 	} else {
-		if (!clk_prepare_enable(mvuart->clk))
+		if (!clk_prepare_enable(mvuart->clk)) {
+			ret = devm_add_action_or_reset(&pdev->dev,
+						       mvebu_uart_clk_disable,
+						       mvuart->clk);
+			if (ret)
+				return ret;
 			port->uartclk = clk_get_rate(mvuart->clk);
+		}
 	}
 
 	/* Manage interrupts */

---
base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
change-id: 20261129-s2p-v08-290368f48291

Best regards,
--  
Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>


