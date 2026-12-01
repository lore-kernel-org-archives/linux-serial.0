Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796152835;
	b=QgJCHC5zzwKNPLpg/4HImRySfbbF15WHIm0MDyaEPXB0Xp1pgBiyszOIhwK6K3FPh8dW
	 VcH5u9byGymvhVT527Fl2Ba7uHDZdZO+eeZzxLU29mzPH07RLBG3IMSEgzAcDF/E4jRE5
	 Tf0URTdA/7HUR+sQbssG+59ugqLVZZ+VHuh3E+ukBi4jdfO6d4H8oaUqskuuXXfE5k5xD
	 8noKSVLl9LmcesI1mWR+mp0kAUMzGD6REqutHtKpm3QY8bzx4s9wtcsjLvtQgc/DLdkrf
	 UjkGMQrl2AqBSDnLSKbpxI2r1MuMEZvyX8RZzd2BDYoN9TeLaNxPQ/gDr3cWHv+XIxg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152835;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=07LFsM61G44YuiOqNCGXXMo0emAeCsjpTjpYw0Wo1J4=;
	b=MRZZ3NTrnkvGDelruUpjLd06LSGve1sXomcj45XO5Cn6d4wXtLeTD61lbrnx5qAFL0NO
	 ulcPE5W8hCkrYnJI4pXn0BOi8lW6pdb/vhBk/P97EJaG6qU7PpH7yUQNVzyZFO0MlQYbx
	 oDHfwFQTWXhethnO45d95pbYyZTYpmXNBzLhTHdOhNKNROumuv6DklK6GzYXK2B0uRrFx
	 BsE2rZgbXc7jo6bgy4RDFF5OpEwwWx7VapM9CyvqQCRcTG9CukCpKDgt0WA3XX9O9cw+B
	 GybKmiIcQqfuUEFgD5tjr4W7oKwwA1Cg+sKolYfywVPlfS2IfQ1MBq3PwiXMQdvI9vA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YNZOOyFO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03D37606A320;
	Tue,  1 Dec 2026 19:20:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YNZOOyFO
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796152834;
	b=tGDlUzJ12MpaeGwKGWPuWXh6ZdBOEcR0U9rQmGDsrmY+g4Qb3kRr31Oy/06DVRBnEm1H
	 GXNZOAQDj1j/MP3zZXGiNDjzJdFOv3uEV38VHlgc8yLJywvqUu9lLaS7uXG2wHtf2ygXg
	 WznXpM+RdpT3vSjkAvGKradLFLVPOXjMCV0uAUc5N4uXstPORwUt37tafLMl6eSn69Pw3
	 hUlf+z+iyFfjkOZEYQyQQrsH9wMEHG/LOp2qfJsO3aY7wJbykmGz0x51H7XiB65luA08D
	 yiuHdTgDoLmWXUxUisUKfJ6rpvk7sX52agGILGz8n6GvNHOaZzFyUOQof0+MFsholbw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796152834;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=07LFsM61G44YuiOqNCGXXMo0emAeCsjpTjpYw0Wo1J4=;
	b=Q/3wxfP67Dkn5zfawyoBk/sN1I8ymgATX3IkJ81ZZ1MErJScHMGNZW52IWaSKBpHQjb3
	 z5a4EWxGkH7Y3SHth1CT43MHRqjq/iJ1nrnn/yGstnQ41gHNMr03Um71PHWkVeqwNKvq5
	 XqVEnESjoduE/NTJpNYlgEZVjwmRGKIH1gZEL+r6kANaHKl6ppskR+HAfZgygAeXFkTNp
	 /hOhjLHpWmYN4D9tidfoqsxM0Fi35ia3Ju86x1XoiO6qjgIlacP4AtjPwJ6uVa++zJKZP
	 3ZSt02MnI2sxTDlBp3X7G5rYxKetZ1ridd3Dhqdxq/+yxM+ExLwDyXsIh6FA5YpU5OQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 558CE1F00893;
	Tue,  1 Dec 2026 19:20:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796152834;
	bh=07LFsM61G44YuiOqNCGXXMo0emAeCsjpTjpYw0Wo1J4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=YNZOOyFO0OifdKWA1uylc+vMeikwsNIbf1EIo6JG88hFyVX8geYgvIFMvlMcqrdU0
	 /mM5WTRBUixA+xAYdAq7yaTpGlznlBuljoWioRJTlHv/QdXiCgwicE6MUddEUnAE/C
	 vSw+dWW1Mu8VdRORSpEQmVIP9t1jcgiazj3NKZf4Feq0XWcwfP4p/lSQbmRmyxBV2R
	 9pmBnniy3J2gMPK5yyo2kcXOpD96VkwrUwkR/7cFEsE+6/MVEI5n96TwKPlUMM6eGJ
	 7boQffAuPnUaqukpoLiD38dY3Y/4+HeOuhsyxI2PpkplcwL8BPVKgCwlnHxLsd58WG
	 KKhdV4q0eNr2g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D7AFB4EFC4;
	Tue,  1 Dec 2026 19:20:27 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Tue, 01 Dec 2026 23:20:25 +0400
Subject: [PATCH 2/2] serial: pic32_uart: unmap the registers in
 release_port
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
Message-Id: <20261201-s2p-lpr-tty-v1-2-599ae5139f12@mbzuai.ac.ae>
References: <20261201-s2p-lpr-tty-v1-0-599ae5139f12@mbzuai.ac.ae>
In-Reply-To: <20261201-s2p-lpr-tty-v1-0-599ae5139f12@mbzuai.ac.ae>
To: Jiri Slaby <jirislaby@kernel.org>, John Crispin <john@phrozen.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796152826; l=1023;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=KkfAkq7eZK0Bf/PFYLYH1KyW/kc3Qskd1wv4uxqHUPE=;
 b=e4w5lL1bBwtuqtEK8RW+aNzqWtqC/9jAFN2HrezPMhtzfd9UW+it1QS5ZKcR/NX6LYqqZSW/k
 2GnXsfYHVVzC5xUfCGinLJk01bKD/WMYbE7sfWEJb+ZujpybUMl5PsS
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

pic32_uart_request_port() maps the registers with devm_ioremap(), but
pic32_uart_release_port() only releases the memory region. The serial
core calls release_port and then config_port on every TIOCSERCONFIG,
so each call adds a mapping that stays until the driver is unbound.

Unmap the registers in pic32_uart_release_port().

Fixes: 157b9394709e ("serial: pic32_uart: Add PIC32 UART driver")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
 drivers/tty/serial/pic32_uart.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/tty/serial/pic32_uart.c b/drivers/tty/serial/pic32_uart.c
index a645b646bf8d..9a0f5073d273 100644
--- a/drivers/tty/serial/pic32_uart.c
+++ b/drivers/tty/serial/pic32_uart.c
@@ -710,6 +710,8 @@ static void pic32_uart_release_port(struct uart_port *port)
 		return;
 	res_size = resource_size(res_mem);
 
+	devm_iounmap(port->dev, port->membase);
+	port->membase = NULL;
 	release_mem_region(port->mapbase, res_size);
 }
 

-- 
Git-157)


