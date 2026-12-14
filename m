Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797242711;
	b=XYfWmKAzSpo1cQy2ME6hipchYJjKYlwgfMyKjN5c+ObNIxRNqfA+KmEY9yBV6PxNXl4x
	 dpjrwkuFjIVEcSjtGS2JrX6ZPXWtKpE25YZ19C7PMeFy4yaR7AWCz4sxQ0/VIKm3EUKuW
	 QZl9qNWUYsbMCFDQl8NlBJdM5RDhj607iPX5GmQ+u5IpVjVcZtJI3+yQOPJhWXEJ0PyIb
	 bf92iuIM1KaL+uB67sIfEOSGeOrQ2ZwiHG58VY7KT7oY6lDS5OqQRnvQOrEN5bjX9pr4B
	 pn909xp/fhCMezc16T2lKlmyyvqzFlCNw8NeQTKPKFmlUfwUqrfMXC/8TP4NoDlhbTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242711;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=zhbEx2//n/bJPzQVsu6i0EPBdCLhewxbNbBHWTeooX0=;
	b=yZ2rtitad0QvRMOsnFsROC7maNtqkfxlUH1u+u3ABTUfSCSEZgNKJV1zmt7BemR/ckF4
	 efo/FKvX2FCxqjtbx1t/2eHKZkXoxwCFX6+mJGZksz2f9kco/pbumfGNNqqDvrz7HhSTu
	 fNdwLqAf0ZUiutLaw4jsz0k4Jx/A5GJ4egK1smsiPByoU4A4Vg2jQ4GRnYMbq4nW9tqzX
	 U/nZnnKlBlcuWV5KvqglvejoZIYhDUwV9jUkcgEQFDUtj/UChoSexqSKzLQRMj8gbtbZ8
	 wQYzXHED+9sfCxy8S4vfSCXP5T4ewBKh1WKbTHicqxZgyO27D7o7xPHmLSiHC05tL/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=g3t3vq+x;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 703DB606A32F;
	Mon, 14 Dec 2026 10:05:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 703DB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=g3t3vq+x
Received: from drehscheibe.grey.stw.pengutronix.de (drehscheibe.grey.stw.pengutronix.de [IPv6:2a0a:edc0:0:c01:1d::a2])
	(Authenticated sender: relay-from-drehscheibe.grey.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 2D38D201F7C;
	Mon, 14 Dec 2026 11:05:08 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797242708;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=zhbEx2//n/bJPzQVsu6i0EPBdCLhewxbNbBHWTeooX0=;
	b=g3t3vq+x1KOxmiXNnpWw8K0dj2N4Us7++vGccv8bDWWPt3skwAz8+R5hkTo1zyIUfYWwrg
	43eGdsfyh03+s4B4uOtWzT76f4EgKBoOKoK/sUNF/DHC9eBA6YkA/0X+Ip+3fQca/92q18
	BF+BKlUrgcEF8868m/L7qbNj6Js4/lhM86q6kcifMkPD2cXnUOa5ilt9hkJdLEY7UdEtTf
	vmay3djqUeRpsndpRnrpcE/ip7QXO4g3RnSKqZJigrauA7p5Fwr4YfONkEzuIhhwG9HamL
	mYoS1BnMu8bb7QttDbC31mWSefIDw9ea2G36Olj0dXtRhM7N62lmr1YgWsL27w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797242708;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=zhbEx2//n/bJPzQVsu6i0EPBdCLhewxbNbBHWTeooX0=;
	b=g3a6jBL3Go4ttiyEbXvYn3JGqkd4gxwhZfcLQZm1XJSMv5SJDy1HuCjVI28vJ5KXv5HGYV
	80Xf5ChNrozHlCF/xuRbqpSyFcqbfPvVa5Sv73cea35w45e6IAxX5QQopSMc6Z27VyQsFh
	urIXPiXaurDIXDG+uISKeeS1QEAa3ppq8VYXbun8o3PX6hmSpdtWb0ybgQf+gYDcVxgsXt
	6dCufQVh4TQ4DyEFdVGEgsJIKrBiPFxhid7gVKb2Hlw+ijF+a5JNcG7Ag6HFhAKkelzfDs
	8eeWtTaKYtyxjO7yVtQlA8n17mCouCNGWLAwBR3DkiFQG/7LDC/gIcdWqvtnTA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-drehscheibe.grey.stw.pengutronix.de smtp.mailfrom=f.diener@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797242708; a=rsa-sha256;
	cv=none;
	b=YhgVGrbC9S746VTwv54pBpybQ9WSQwUTFLn0ytNois9FSTw0ZHNkcYCPLSAtF5Wrigv3YK
	6F2jzBF/Z17IModliYS3qVZ2c3jFT15LKLoTkDUoJf0+FdCAD8/GDQ3Bw2TrcWM9YgzpHJ
	cps+79Yn0WKKylgbWk+WXwcMGnRIt3awcIOeriAXRBZkVLQ3dFjXREwYRDsx/HqgXxY5KH
	CisikjlG8tdPIvqohSiOxXhfWbZtuEuHVmBkzzq9KzBb7O/A52wCdCkntqMC3VoOzBIPTW
	htWyJIpo59a6mGJucjwFsnqD/HsRndXHujdQs+Lgc3/tXfscEbU9Pf8/VSn2XQ==
Received: from ptz.office.stw.pengutronix.de ([2a0a:edc0:0:900:1d::77] helo=[127.0.0.2])
	by drehscheibe.grey.stw.pengutronix.de with esmtp (Exim 4.96)
	(envelope-from <f.diener@pengutronix.de>)
	id 1xd2vc-000nru-0L;
	Mon, 14 Dec 2026 11:05:08 +0100
From: Freimut Diener <f.diener@pengutronix.de>
Date: Mon, 14 Dec 2026 11:05:07 +0100
Subject: [PATCH] serial: 8250_dw: Skip DMA setup when no DMA resources are
 described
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-8250_dw-skip-undescribed-dma-v1-1-6557b6dd6617@pengutronix.de>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMUQrCMAwA0KuMfBtoClrnVURG20SNYh2NU2Hs7
 lb9fD9vBpOqYrDrZqjyVNN7aaBVB/kcy0lQuRm88xvy5HDr127gF9pVR5wKi+WqSRj5FjFS4ES
 94xB6aMVY5ajvX78//G1Tukh+fE9Ylg/FJ37QgAAAAA==
X-Change-ID: 20261210-8250_dw-skip-undescribed-dma-a17db190d779
To: =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>, 
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 Freimut Diener <f.diener@pengutronix.de>
X-Mailer: b4 0.15.2

Only prepare DMA for DT-described UARTs if the dmas property is
present to avoid unnecessary DMA requests and warnings during
port startup. Preserve the existing behaviour for non-DT platforms.

Currently, the driver prepares DMA for every UART with a non-zero
FIFO size, regardless of whether DMA resources are described in
the device tree. Opening a UART without DMA properties results
in the following warning on the ROCK 5T:

  dw-apb-uart feb40000.serial: failed to request DMA

The change also allows DMA setup for kernel console ports to be
skipped by omitting/deleting the DMA properties from their device
tree nodes, avoiding the following warning:

  dw-apb-uart feb50000.serial: forbid DMA for kernel console

Signed-off-by: Freimut Diener <f.diener@pengutronix.de>
---
The initial motivation for this patch came from investigating boot
warnings on the ROCK 5T.

I tested this on the ROCK 5T using UART1 with and without DMA
properties in the device tree:

- Without DMA properties, the DMA request failure warning is
  no longer emitted when opening the UART.
- With DMA properties present, allocation of both TX and RX DMA
  channels was confirmed through the DMA engine debugfs summary.
---
 drivers/tty/serial/8250/8250_dw.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index eca02e8bd6d1..3c9c885944f6 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -768,8 +768,8 @@ static int dw8250_probe(struct platform_device *pdev)
 	if (!data->skip_autocfg)
 		dw8250_setup_port(p);
 
-	/* If we have a valid fifosize, try hooking up DMA */
-	if (p->fifosize) {
+	/* Skip DMA setup for DT devices without DMA resources */
+	if (p->fifosize && (!dev->of_node || device_property_present(dev, "dmas"))) {
 		data->data.dma.rxconf.src_maxburst = p->fifosize / 4;
 		data->data.dma.txconf.dst_maxburst = p->fifosize / 4;
 		up->dma = &data->data.dma;

---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261210-8250_dw-skip-undescribed-dma-a17db190d779

Best regards,
--  
Freimut Diener <f.diener@pengutronix.de>

