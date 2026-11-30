Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796079452;
	b=uevUl2pO/liE40GWNgMWhA932QTV5p4NDJIMEezV6ItLeka17grNWjsVRKMkgLcwDimo
	 KE1yj5lxTu595/AbOzWxF0WenkBWsXUjTNKoCw0yxr2ubhamgvS1+vYJeDez7DthURRy5
	 unLPfi6/53hsEM/HVeMLjS6aKROTkFcolGSqKRgkiOI1aK8V2macfKFR0Ovt8k5DzCvom
	 B4OOkKT+mu0gPbFa4zHMT7nvnghPLMtGWjdoQlX7N+uHgHuSGYf4saJqP3qyp1Us2oR2y
	 tlS4suw+450liiDJcXHdn7xnn5cnn0M279jLTYzi+UPOW95F9FaLWlGmEi61bvDxtcw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079452;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WKcm2svtpUHdQXBLqOYDu3+cImsPvGU2irHjgV/2fWI=;
	b=Wzh4tv6galkiA7t2dpwi1CYKBxedIo/0UkKE87wrS+Cao8E8qr8xQwajkTAALqFNbmnX
	 vc2x34bzmp8GRFQn9QDf2gu6vi5LsBGSu5py5MZKOMdxzMWmb0ciuDyOszuOr9DvukQQ0
	 5r6cfmp6IptLTpc834ehmbpxIJZ33hDcftBLGZ9PeB1+z2WkPFZzWhUQ1+BHQIFrWlTDd
	 2/+Pxh8jJN/SOJiiu0la74/NI+fa8RqgleP7qKzBdf/xDq5dqbaEG9L6ugLoc9z5DBQR6
	 FJSTKPV663POG+zrR9x5vnH2K1KdTv0a3QM29CE5FYMu1cayfS9sJUoXd8iuRZK9kBQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SEwylBYi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E52B2606A331;
	Mon, 30 Nov 2026 22:57:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SEwylBYi
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796079451;
	b=xlBeu4+Dbx+ponOeqi+t4PrnDeV1+xBMcmnf06FY1ku+YTdt70X3fsjiPME3/CpbMq0+
	 Y8GNSuxQTaotMaEPmAoE+3F+32yRi+fMtpbFzM7QO231/dRx2PQdHwJQDAMleAyGwBvfS
	 xDbMNon9cc6oyWoP9q1QyhLcXw80Ruu/wpvSfWmLlVKiCWP8kx0LDDYvoThuwkXt5dCW8
	 u2jqwoPEwO36hawvvOlSU8Bi175y7Fq/2QAgF2rHp4oGXXZsHkI8VikOEYEjD9EtuAYSN
	 9vyuVY/kss/LFVOboeWYnOG92ou5YWCN3CPopN5eBnzJY+JBdsZHbR1hnnsJsWt+0Cg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796079451;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WKcm2svtpUHdQXBLqOYDu3+cImsPvGU2irHjgV/2fWI=;
	b=MAX0iV8du4xA9C2wyRTwca+ex8grqcGRCcgrCT3kNmrmK86x4kJ/bZA6Y0QWVfn6fVKZ
	 FjHFlj8Sve+I7QpeEXZ0xS/N23gv6jbXNHDKjM9tsCN6NCFhF/VlRAKCfWZnaDj/Ix6uz
	 gTXU4hcTnywwodgqU8cinm3OgOu/xL+i/Zp9C95WWef05E8nfTnGRz2y0iavp31fLOmH2
	 4iXNmMw67C4EDfLROZIIUr9m1an51imyXxbinArjFAHc0ffjN8Kzub0C8JW1gcbtc01uf
	 Qn0wqCIACQUHnd8ntVqZrwDXLcB+DIlCzP3QayiwQksQsS4MXs/vDieWXAE+ZWx0j+g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E6A7C1F00925;
	Mon, 30 Nov 2026 22:57:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796079451;
	bh=WKcm2svtpUHdQXBLqOYDu3+cImsPvGU2irHjgV/2fWI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=SEwylBYiAmQY0Raz+MQ5BGM10Ab/6reuhxnyH7AnstKdjW0X+9F83ysmGRqazftjQ
	 5vR5DpE8LsZfEORXMEXsQ37JZtqr6uFhdAT5xNQhYvfABa8/Uc/OJTnoPDmnb/bNae
	 K0AYFBouqGnPv1BAv85pUw2KA+fT2h3rCU1fcO0MQ0NMmwKMcf+Cb7HDpRPDUCX9W4
	 rIqOZvNuVuSM566tzwY0dylCsG3JfLTpYGqZ9khUi4BaHiDwtwb79uU7JvZc8Vk04r
	 XOVCeyqPaQtPvoRriXt3GPhGZFCuBgclmQYCq45MQWgPTX0AX7llSGaFtOnruA4RKB
	 Wb2nANyOEcCwQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6FB324EAEA;
	Mon, 30 Nov 2026 22:57:20 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 02:57:18 +0400
Subject: [PATCH 2/2] serial: pic32_uart: do not disable the clock in remove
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
Message-Id: <20261201-s2p-v02-v1-2-3d50322ceb25@mbzuai.ac.ae>
References: <20261201-s2p-v02-v1-0-3d50322ceb25@mbzuai.ac.ae>
In-Reply-To: <20261201-s2p-v02-v1-0-3d50322ceb25@mbzuai.ac.ae>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Alan Cox <alan@linux.intel.com>, 
 Joshua Henderson <joshua.henderson@microchip.com>, 
 Ralf Baechle <ralf@linux-mips.org>, 
 Andrei Pistirica <andrei.pistirica@microchip.com>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796079439; l=1330;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=25KQDbcJYQrsXh/8D4U5wAHljKR85TZ9dyBQoetQV1I=;
 b=uWebjx4iUCBsDUfxnhysT/WHPuIklSRm/lou2C3AO/Xj9CJoA5K0pEixOTW8cvyIbmbEafaJr
 Bc8cKEY6HjpA5zE4Nk/Q0K8wJmcqeQArr3Tr8Imfek/IIDwDXGsrvDV
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

The UART clock is enabled by pic32_uart_startup() and by the console
setup. The first is undone by pic32_uart_shutdown(), the second in
probe. pic32_uart_remove() nevertheless calls clk_disable_unprepare()
after uart_remove_one_port() has shut the port down, so every unbind
drops an enable this driver no longer holds.

On PIC32MZDA this clock is PB2CLK, which the clock driver enables once
as a critical clock and which all UARTs share. The first unbind can
gate it while other users still need it, and later unbinds make the
clock core warn.

Drop the call from pic32_uart_remove().

Fixes: 157b9394709e ("serial: pic32_uart: Add PIC32 UART driver")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
 drivers/tty/serial/pic32_uart.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/tty/serial/pic32_uart.c b/drivers/tty/serial/pic32_uart.c
index 6c8874e50fa4..1dfee267c3ed 100644
--- a/drivers/tty/serial/pic32_uart.c
+++ b/drivers/tty/serial/pic32_uart.c
@@ -943,7 +943,6 @@ static void pic32_uart_remove(struct platform_device *pdev)
 	struct pic32_sport *sport = to_pic32_sport(port);
 
 	uart_remove_one_port(&pic32_uart_driver, port);
-	clk_disable_unprepare(sport->clk);
 	platform_set_drvdata(pdev, NULL);
 	pic32_sports[sport->idx] = NULL;
 }

-- 
Git-157)


