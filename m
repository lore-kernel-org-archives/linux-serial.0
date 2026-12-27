Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798374821;
	b=q99fh74GN2KJPjsRR3miL0ZZXm7dCdmvTRYJrMBANOhB6IrV7yWgD9CEmR81pAS5GXGT
	 g1CsfPfJX27v4FMDyBZaWkDR/IdoE6Y1AZh1XL7iKM6mrelc3UDvgau4eOqww/th9dPGt
	 HTAJOV2KHQk14vByFB8guXEn+TO/HXUKpVAmjhMybAAh1CR5gn/CIoCipkuYIfpwMdS7r
	 RXSpnXeLVup1hn6RuZ3p5K1Dz/jnb1Uwk178M7hACggjzheAbCbYvh8fI5mLOai6L45R2
	 Tn/hmXiiSHw5mYUDlDpQW1MKjtXhAmeEElRaTB/reuWorK/W5jqH6yOy2aOpbnQ9SAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798374821;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XujXstWDeeLXKA46Mr2piQqeXxovP0zfSEx3t0bfOjE=;
	b=w+06jJk8I4/YJMaZot55R6BJEViSnpkXTMwFU+Hw+AFe8klYnh/Rc8MWkELuApI2h6va
	 /LfQq87rrNRSpT1B6tM2xO2ZqlIoMYE1vM61TeKCIIMw3i4JmExxVGO8L7ELQgHiyL0gV
	 FIUDAsSDNmjwcmdQxFsHP4q0ZSl7hBpMJtnApdQkEovQz3qHuRD+uKknW1ThdIrOlSLaG
	 TfvgB2Uydz+7aoP0sikGHpKVlz6s68CHpfGKV/0Mn8WPVeue9/HQ3zDn0RBOjEvDFlHDJ
	 ZRyG+sgjPcoA5w6rV+b5nfFRWv11q20DeP1qDlgyHnV1u7j0f8FhlS4g0SLlQoAMpeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l+Gky16u;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E429F606A321
	for <linux-serial@vger.kernel.org>; Sun, 27 Dec 2026 12:33:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E429F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l+Gky16u
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso4141986f8f.1
        for <linux-serial@vger.kernel.org>; Sun, 27 Dec 2026 04:33:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798374819; x=1798979619; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XujXstWDeeLXKA46Mr2piQqeXxovP0zfSEx3t0bfOjE=;
        b=l+Gky16uLDSybTTAf5T4A4/l0QdBjjmQRTnTNt7XU+O+jp50kcIxxGtejFVMRse/ba
         /dE2CCxT8RMNeQK9+KjTp0gdfU+ZqzZcKZU8+BF3q1x6lb5CZqJCWbJZ5L6pB06wZRxh
         Ucsg5CERGmGj0ayymYdv01Xxo4isH03rgNPXM7MYjMAyK8lvdXcwT0EzwwIHHFHTKhn1
         wmIMPdWqncrQP3KOkZr7xgVaczY/vOnbhrydGfFMs1sySJ8CFkPFIS1Zd25ZvcIcgHUi
         zohevob+AQcMQR0nRd/u8Ko+anTzO0FTv52q6N4eLwPvivePjCHmLSkjGnqYwcSBUSbU
         wJpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798374819; x=1798979619;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XujXstWDeeLXKA46Mr2piQqeXxovP0zfSEx3t0bfOjE=;
        b=TP1vdM8dvH5HIpRvovyzDpluMunsjHbZBHh0RSIDZmc4FPIHjP1dV10Hykb0y/XIL7
         bAZoB0t3SFXs2HKKilgZomCSrxHk36LrmriUUHLeJy+FHdbUenpCvUIwHU+sL/7thvYX
         fllaJBiuzbWpJ/WfmEZrC2yCvaghWbSENhGK2CfRosuthR3nngWHA+A21zPr7U26yOzs
         CpWfMNSEZZfMhBhfEIb7Wiq0/4lSG8oKRGyzsI+tCkmFYF3TylMLzl8hKi4Te+lHMHeE
         ogqD85e9pMpyhBX+r26ar8mF9auw+TvZzAU8iNRSpvk/izQsBPp1PQa4hlgOXxU9RvQG
         BsJA==
X-Forwarded-Encrypted: i=1; AL+hErHw0lMPcQWKvJLPJSpryOn1mLZ0FQPNtpF7iOEUg1VywQ1EVAern4MTVj2V8ExMoWqgd+KlYV5ACCvZQlc=@vger.kernel.org
X-Gm-Message-State: AB4q+uE64l/jNRnduLqQPXQGQ0hNDoXRCkSFDlo57YTRTjtIu8vUDd9G
	0dKjc8Qo8k7G04cFuxjOXa/qlpbQCocLf1KA+H1p83bJ8AZG1O6YmhK9
X-Gm-Gg: AZFdTZeO/JJb94SWh58brn6sbZNEd6R7vbN4isY8tdbGgn2Mp1Q0/kahO7nU/F3FFhS
	dtfB56KEzIJ/9lNvhmkJeSVKeRkyx73h/DHQy7xvywyI3uEW7p2IRhZe+7hxKVyZdQkeA/JjrPQ
	XyyDOAzRgtka7ukhf0+3gJ9Jd0diVQwyF4oVc9ZXU2PB1Hy35Sg9Qj+IF4/W+NPuCsNInX3eDRL
	sOfnok4CTmtnveh+OV0UcizfeIt8HLbHAZtz8COdw9WuMAgd3ZFN7KQQNhv9xqTlxT7wgK9CAA2
	Unv5PZI3og6u7VjQ0FJTWBJq9egG65gveyB98fx0Xl6LKoNGHz30CAlasCG5ykSHy6rpeXVa7Wy
	GzZC9EojO3Xi4wqpPq+rOM4eirDTjj9d31ZB6c6xrM/s8DsKqWbbW2t8a9r1WG1dCZP8VDwVI79
	ERXKsUkN/g3nsKBqOmSWoyXfYhJaW4S/RHqGOe+Nwao+ekVUgcgzNmhHrTgISy5AWNQNzlJVDn7
	raAof0oT+ah2CzyCqyIeinPf64g8Hvwe0T+vYquznOKMTVqANYP7MSO7PiQivookmniox8tgCd/
	GlVfJfymMnBLgIScZL/xhdg5k5lBKmEJPbZI7zGSTg4gd1je75NKKfjC5rhFeEOCZo9LqLqJaAm
	mwbwVXVl/8S4grosc
X-Received: by 2002:a05:6000:2285:b0:4c3:5e14:c4 with SMTP id ffacd0b85a97d-4effe8c38e0mr26028336f8f.11.1798374819139;
        Sun, 27 Dec 2026 04:33:39 -0800 (PST)
Received: from DESKTOP-C7CH80I.localdomain ([154.121.80.47])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8187493sm36183308f8f.33.2026.12.27.04.33.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 04:33:38 -0800 (PST)
From: Mohammed Benachir <hacenbm144@gmail.com>
To: gregkh@linuxfoundation.org,
	jirislaby@kernel.org,
	krzk@kernel.org,
	peter.griffin@linaro.org
Cc: alim.akhtar@samsung.com,
	linux-serial@vger.kernel.org,
	linux-samsung-soc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] tty: serial: samsung: Allow baud rates up to 4 Mbaud
Date: Sun, 27 Dec 2026 12:33:17 +0000
Message-ID: <20261227123318.615-1-hacenbm144@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The Bluetooth controller of the Broadcom BCM4389 in the Samsung Galaxy
S22 Ultra (Exynos 2200) runs its UART at 4 Mbaud. The driver limits the
rate to 3 Mbaud since commit ec18f48bbc41 ("tty: serial: samsung:
Increase maximum baudrate"), so a request for 4 Mbaud is not honoured.
The controller has already switched to the new rate at that point, and
the download of its firmware stalls.

Raise the limit to 4 Mbaud. The UART is clocked at 200 MHz on this SoC,
for which the driver already computes an exact divisor (UBRDIV 2,
UFRACVAL 2). The value is only an upper limit, ports that use lower
rates are not affected.

The limit was found and this patch and its text were prepared with the help
of an AI coding assistant (Claude). The test below was done on the phone.

Signed-off-by: Mohammed Benachir <hacenbm144@gmail.com>
---
Tested on a Galaxy S22 Ultra: the function from v6.17 with this change sets
the port to 4000000 baud (UBRDIV 2, UFRACVAL 2), the firmware download of
about 780 kB completes and Bluetooth starts. Built and tested on v6.17 only;
v7.4 has the same code here. Not tested on other SoCs.

A 4 Mbaud limit was proposed in 2012 and not applied:
https://lists.infradead.org/pipermail/linux-arm-kernel/2012-February/083151.html

 drivers/tty/serial/samsung_tty.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/tty/serial/samsung_tty.c b/drivers/tty/serial/samsung_tty.c
index 7ce8f2f..285e2b9 100644
--- a/drivers/tty/serial/samsung_tty.c
+++ b/drivers/tty/serial/samsung_tty.c
@@ -1485,7 +1485,7 @@ static void s3c24xx_serial_set_termios(struct uart_port *port,
 	 * Ask the core to calculate the divisor for us.
 	 */
 
-	baud = uart_get_baud_rate(port, termios, old, 0, 3000000);
+	baud = uart_get_baud_rate(port, termios, old, 0, 4000000);
 	quot = s3c24xx_serial_getclk(ourport, baud, &clk, &clk_sel);
 	if (baud == 38400 && (port->flags & UPF_SPD_MASK) == UPF_SPD_CUST)
 		quot = port->custom_divisor;

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.43.0
