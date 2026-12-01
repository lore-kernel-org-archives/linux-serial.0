Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796152801;
	b=JlXb1NOZ8TluByPf7m9WvcfJYiozPeIO2wckucrfhuvHfVZBCF1jPXIbd+4Meo3IGbu3
	 IdfDXFGXinidwGXupXSQuko4gCn6BPmBWnJz3vnrjVsWkPwlk6aJefewCvj059prx6l/S
	 1vlZy5G6wj+xzt3GYOS42EfV4OPzrPpYbn1hK2vjMAa36REM8b5poIUjIXTySB1k1NsUa
	 Nt4Mtcbxxl6iRwl7Qnk3QfTJsWBXdO8p0X7q66GFIGZiyLgbf4ZI7Sed18kJvHWuw6usn
	 yRWm7xXRuqBmS/UC/MYqL0pDHTikcMgZdcyapETVHnkTubc1wiAL4s6CEP3v0KdEjeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152801;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0yFhlwNvgG+0syg2HcYa5/O2esWq+2dOuhVO19PKZbU=;
	b=Q6XHM3WeP/WJCw837ea+Ddkf2QRxBHHYg7lmNyfTgeQzJzVSv03xvxDcqa31muyS0qbn
	 Wl0xzyqo+a1BOS+x7MGSEsa6BZmpp/FMz5lEvttIl+09zrgTMAQHnfyidBmYE4/rhRvvw
	 aODbw1Ihh/XZ+nDTNQjR+ojI+DJ3L+AjPWab+Nw8RrDBap+xTEzVn6J/v72zBCuzZcHKi
	 OmmRfG9qc1gTXhZqaxrqD4+OgNqb7Eh+SDZl8M1w9hZ2yaCd164pILOsnOZv1Ih4OoLnd
	 E5YDWN30fRbOSEe2ZIbuW9LDYYoihffspeOtsOb2N/xnAZStNl4DGfxu3gXn8LR3GZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FQ3pJUYL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AB9C606A339;
	Tue,  1 Dec 2026 19:20:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FQ3pJUYL
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796152800;
	b=Hj7eF/7KAasMGGy4DGyBVpAqQVcrdH2MAEJGzw8O+kN9ey1aCyx6Ozb+z/w2auC345Fm
	 IPgqmTBMRRxQeu3kR8BKshvDsLaQIV0d3JchdGdC6qTc64OETFmSDA9kLL0WvI/WclkWQ
	 4cOkqoqKhDN5qB4sHhdzAiPFfi0dKF3tuyccM/s2nxQoju92mJ/yYq0IblHDXJzlDkJ8n
	 aTxDSZyHtLiJtpUwAGdgJkqvOzKR+sthDp8uqlmzZ1/I7ahuIJwQ0kXpDRgG8/VquU2g1
	 0E6/3nyVBh4gPo8MDu8F07XO+4xJkuMsqSNgYtsggFGKpkKRRPCY/tVAHwM2T3/c+Sw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796152800;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0yFhlwNvgG+0syg2HcYa5/O2esWq+2dOuhVO19PKZbU=;
	b=LqcRpddGhunpqsMJQ5k8++b7hxO9cGEGUw8l6HUH3r/s0/OGJ3Iovzh/+Wr33Rnp3gOk
	 PBAI4OE1W5ZGig+5m58+PtIfgLYAj4nt0q6sgZ9ZFAXyWcjlt3nk25h7mDsenTbe07jV8
	 00emqk7BB3Uw9CITmgl0uSSILLdMHK18du0c+cZXfK6Sq1SOcLbdoBv2vggRWCkJviuv5
	 N4glCTdSQ1808jm22rG4RPkgRi5a5nPCA9wYgkHHE+k3sV94MTuWOalVtUvQnt7UqjeYU
	 4jljh9TF7V8M/zsb04s2T5MlkApUOLdtUtbZzTlD47p3rl2qpYhky0BxJSSgDltCPeg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 067FE1F00899;
	Tue,  1 Dec 2026 19:19:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796152800;
	bh=0yFhlwNvgG+0syg2HcYa5/O2esWq+2dOuhVO19PKZbU=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=FQ3pJUYL2TGAb+6beJERK63C5vlvJzprHmQI6ImiCZ0kyrom++dO6CT9kGBzEGO/f
	 u0zWHc18imkR30FGQGWYIo0esO1Ca2BemDKUa4X6C+XqFTgOJQ7WAMOaB2WooAtN30
	 SvVnQ6J8Kw3LcXT/y+Xyl9iRiDrIuYbHcEB7MQ0lKcQbgsJ4C47S5YBszYHbQlv23J
	 S5GqWRohhjTjJVe4hPRMtQHP12APYG2HpzjXxt5m117FvkKOavv1Pdw90TVR5rJhJ/
	 4ewpPwExdVk3vWerM75RJWXl9xccV1QcMAlUC4uTLNx59kP9PVpR3OlE+8yHlvZIhL
	 vDcc/OF96ofoA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8BC814EF5B;
	Tue,  1 Dec 2026 19:19:56 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 23:19:52 +0400
Subject: [PATCH] serial: mvebu-uart: do not leave a stale port behind when
 probe fails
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
Message-Id: <20261201-v08b-v1-1-add40eb9ffee@mbzuai.ac.ae>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwND3TIDiyRdg7SUNJNEU5NUSxMjJaDSgqLUtMwKsDHRsRB+cWlSVmp
 yCUivUm0tANy0YnJoAAAA
X-Change-ID: 20261201-v08b-0fdf4a54e942
To: =?utf-8?q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 Gregory CLEMENT <gregory.clement@bootlin.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796152795; l=2935;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=hKFKLyOxXa02gr/ViPodTNtl4WVBnUGrRA4m1FKUpdY=;
 b=Y8yKGqr0GI+tLlclPv/1542tL4u7Sfmw3DNZnAZ4cEJ9WRWtAr5kaLNYv9lxZKs+dOHX1WEOb
 iUq2nWAlzOwAWAguXwjAXAEPM8xDcHBRy57UE0j2ftixlMgQtBJSsYm
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

mvebu_uart_probe() stores the devm mapping in mvebu_uart_ports[] before
it gets the clock and the interrupts. If one of them fails or defers,
devres unmaps the registers and frees the private data, but the static
port keeps membase, mapbase and private_data.

mvebu_uart_console_setup() only checks membase and mapbase. When
another port registers the console first, for example with
console=ttyMV1 and ttyMV1 still waiting for its clock, the setup
callback uses the stale port and accesses the unmapped registers.

Keep the mapping in a local variable and store it in the port only
after the last step that can fail before uart_add_one_port().

Fixes: 68a0db1d7da2 ("serial: mvebu-uart: add function to change baudrate")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
The static port array keeps pointers into devm memory after a failed
or deferred probe. This patch only moves the assignment of membase and
mapbase. It is independent of my earlier clock patch for this driver
and applies with or without it.

I noticed this while working on "serial: mvebu-uart: disable the clock
when probe fails":
https://lore.kernel.org/r/20261129-s2p-v08-v1-1-342b7170e692@mbzuai.ac.ae
The Sashiko review pointed at it. With the help of an AI coding
assistant (Claude); I reviewed the analysis and the fix.
Compile-tested only, not tested on hardware.
---
 drivers/tty/serial/mvebu-uart.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/tty/serial/mvebu-uart.c b/drivers/tty/serial/mvebu-uart.c
index 8a61517d81f2..9f59fa5a706e 100644
--- a/drivers/tty/serial/mvebu-uart.c
+++ b/drivers/tty/serial/mvebu-uart.c
@@ -868,6 +868,7 @@ static int mvebu_uart_probe(struct platform_device *pdev)
 {
 	const struct of_device_id *match = of_match_device(mvebu_uart_of_match,
 							   &pdev->dev);
+	void __iomem *base;
 	struct uart_port *port;
 	struct mvebu_uart *mvuart;
 	struct resource *reg;
@@ -908,10 +909,9 @@ static int mvebu_uart_probe(struct platform_device *pdev)
 	port->irq        = 0;
 	port->irqflags   = 0;
 
-	port->membase = devm_platform_get_and_ioremap_resource(pdev, 0, &reg);
-	if (IS_ERR(port->membase))
-		return PTR_ERR(port->membase);
-	port->mapbase    = reg->start;
+	base = devm_platform_get_and_ioremap_resource(pdev, 0, &reg);
+	if (IS_ERR(base))
+		return PTR_ERR(base);
 
 	mvuart = devm_kzalloc_obj(&pdev->dev, struct mvebu_uart);
 	if (!mvuart)
@@ -966,6 +966,9 @@ static int mvebu_uart_probe(struct platform_device *pdev)
 		mvuart->irq[UART_TX_IRQ] = irq;
 	}
 
+	port->membase = base;
+	port->mapbase = reg->start;
+
 	/* UART Soft Reset*/
 	writel(CTRL_SOFT_RST, port->membase + UART_CTRL(port));
 	udelay(1);

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261201-v08b-0fdf4a54e942

Best regards,
--  
Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>


