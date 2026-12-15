Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321651;
	b=pyGI2A+swIup5F14PiV9VLtyp1gnSLev1vhVZ+Z0/PA8w1Eav6D/lsEaWPIaFojownab
	 Qgh6t4XoEtxyHPtAbMlFLWKcW79sIUVUgEzv94hDTV/bmN3e7y9CuAE3Php5Q8deN/MHZ
	 jUfP/HhTgmMTuTdAoed2e8CZCd0MkuGz9m7kUAexSkuPdYh6AGYLvYCSj92swtNWiLCJr
	 JOUsac7KZJmlyTaVR8jZpLcoRebiTHlf47us9zhfONM7TKyAT0EkC/CsyGvuWvVrwv6ur
	 2uXubMcZKf8RhHcOR0xZIphtka/DnEcgR6d/+ub6f39XhLan/VAuwnbUbD4KNCTniYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321651;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=2Ffwui54iyYAq9SZK6AtCpxNb+4s+CHELeRXDjmWK50=;
	b=iRZksrx4Yip570Jiq5O9coMSDtvfik56z6qzQIO9MRB88wE64ADUbTFhZ/z0VNKb/dlu
	 eW1Oakp3r3GtiYs5ye1o1tBsvSaGgF/Qm71YXaqWCztuFNpQ4cyjI0WQDCFmWRGIDg2QP
	 Hyu5w5fDlRaSmQiHSEmrTPpBh2Kp8zEcPRkfMcGqROgsFFK0/FA4hL8Lus1DLKHhtYL6S
	 yqHEidqI82x4mrEoCgLZS7uWR7prSW8JXWcRLEKuVPiMUydpZaOL28q+xuJPbXfEna9ih
	 KmKnv6MHIBLDmHjGXxC7vhUiNa8KRNCZgXJo5eBRgR9QtRtwFB7j6mk5grBMqWOlSxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MxgpWY5x;
	arc=none smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 329C2606A6BD
	for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 08:00:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 329C2606A6BD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MxgpWY5x
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-71dfdc6c0a2so149762eaf.2
        for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 00:00:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797321650; x=1797926450; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2Ffwui54iyYAq9SZK6AtCpxNb+4s+CHELeRXDjmWK50=;
        b=MxgpWY5x7d0TvS5YbZucz/QT4uUR4/4nE2ZQJBCBILH3dn43NaazrZM7lmzsdQZTuV
         lTuHGKBlvLrFVFdEE1g7mB9cwRRvYwqf+Wbt8IAc6byOSWT2dJ64XZjGKVvVVSVBASRp
         aPpRdFbA8saFJojFezaH0/djAqzk+NSao9RLOxVQk7oLp/58LfVL+xtrbguN3vZ/dwUJ
         0zt05trshlGCddA/jq+VfA4WJtda+P15y0XmRLMaP924hE76evgSvGs54LTiiTtkF3j5
         E2jrlkJ/wRN0tDDxqLZ/R9iMIV88EJ2TePKrfmDPXtrITXdPH11gcn+6sLQizCzKnlEB
         9a+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797321650; x=1797926450;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2Ffwui54iyYAq9SZK6AtCpxNb+4s+CHELeRXDjmWK50=;
        b=eIugMtgsRxCkJCozVLMh/3Hr1KvlsUbODFrd/9d9R636FlZM3lUqsz+PK6SH+OYb0v
         +o6c57LU8t+rQmLs4kmQUk1sAOSSI5FtX0rS3REX+kWS067E2UcMSBc8jir5tA5WzPN7
         eif0dn2WJFMIxyHS4aSFuJh7uXuE9UnFVoIL+LoJnMLooZDF6hj6r76KGnup0WQWb63D
         EW6OA5MheXZQ1TVd8KB2STsI51t22Cb5nBgYnEBhx/uGILBokZaEFj/SbuD5NcmQ5IHR
         8cJDSDAHkgccK5TdOyCbflPJUCopwcap4TThwSWLCTHUFm6Oc7iHKhqnf85SAvJ0vRx4
         HwcA==
X-Gm-Message-State: APuU4Z+B5zgEaQs/y4AMqoCbgH72u7Br/Z/s3FIwjaTK/HjUZElGrTQv
	waAsS/YFkuGLd3iNhSTF1N74nbv8UiMXJ1kRrF0V1CfT/6gQdl9kFZ7/
X-Gm-Gg: AZFdTZfD2tOcX5u/M27mtiYTymRrrAUv4RCgxC78d4GbhiaSWcJLhzJQwdyCPnkVW2G
	Wb4TQAyl3RBU4gY3xtvH3GWcqOnCyUd3I2uVfN+R6RwFgNLeZZIWPUr7bVjUAUyMWT48e57LUG7
	tDqr4APwOsH+ZbjVWiKBp8VJNM/i9t7nl7+GZgQBLODTBGQ2H5xGlv1ETN8QK0B+bOc6blSnY6Y
	qLOgrERbHr/Gsf5+t7qazZ1vIggDcaG8Vxnr1/kiyR00X9cXoan2RhRnwxejkILN/r+N1diRq3B
	EaGX/N/xIgUNKcuWgADCfh2UA6amnn2paKpwEsgNcjTH2uQVfSM7euzsbWa0zmFhLP79+TQRPpF
	OIkViBXAAikzci8ds8lvhMDVCWpYyOkKtOuwt6T9I5yltaUlUbmaraHKHn78mHCNjieTWDjZfgv
	NRtVeNxrXt+pWmj3DzpGDaYGR/ET3Q5V2ONBsZjgwbKdJmK8uTxqf6AR1ukhn3SmbjMCxauZHM+
	aIyo4aHP4a8nq0KA+3iD0COJl01/amYqktMKBNNT7ic2jl+MVkKc/DQhepK809ryaLEUNYF2BXH
	Y8BrnCbbgLuEUNqcHku9exe8zPbs6+pEhfbs+pciF7iYNm5QrAxXKeAGpohTHT2TJApYRXGJUGo
	ut5wHiD2ASmoMI/BWr1QkYAhxRnePdhLKsj2RXuKm22F4iXgUCqK/FOKE/DuSe+wGhxuderQKOF
	fq1NH1kcnaaYNJVftrScST0lZ3LZa0o2ajyo48YcEqVsv/Dr1kRONe5DwHjGspUkQ/UyguRkLNU
	khv/rfvMpvR/dUBq2FXjw7+zw==
X-Received: by 2002:a4a:d559:0:b0:71b:51b:368 with SMTP id 006d021491bc7-71dfa0fc6c2mr798920eaf.31.1797321649849;
        Tue, 15 Dec 2026 00:00:49 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71dfa2d0271sm1076671eaf.9.2026.12.15.00.00.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:00:49 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 01:00:31 -0700
Subject: [PATCH 06/16] serial: 8250_mid: lock RX DMA timeout flushing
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261215-submit-serial-8250-fixes-v1-v1-6-3bdc9adf25a1@gmail.com>
References: <20261215-submit-serial-8250-fixes-v1-v1-0-3bdc9adf25a1@gmail.com>
In-Reply-To: <20261215-submit-serial-8250-fixes-v1-v1-0-3bdc9adf25a1@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 "Chuah, Kim Tatt" <kim.tatt.chuah@intel.com>, Vinod Koul <vkoul@kernel.org>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Raul E Rangel <rrangel@chromium.org>
X-Mailer: b4 0.17-dev

The Tangier and Denverton DMA timeout handlers call
serial8250_rx_dma_flush() without holding the UART port lock. The helper
pauses the transfer, copies received data, updates RX state and terminates
the channel. The DMA completion callback accesses the same state under the
port lock, so it can race an unlocked timeout flush. The IRQ-chain lock
held by serial8250_interrupt() does not serialize the completion callback.

Take the port lock around each timeout flush. Release it before handling
the UART interrupt, since serial8250_handle_irq() acquires the port lock
itself.

Fixes: 692aa1905679 ("serial: 8250_mid: Read RX buffer on RX DMA timeout for DNV")
Fixes: 4831e0d9054c ("serial: 8250_mid: handle interrupt correctly in DMA case")
Cc: stable@vger.kernel.org
Cc: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Cc: "Chuah, Kim Tatt" <kim.tatt.chuah@intel.com>
Cc: Vinod Koul <vkoul@kernel.org>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: Raul E Rangel <rrangel@chromium.org>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_mid.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_mid.c b/drivers/tty/serial/8250/8250_mid.c
index df721418e97e..81a1081abfdd 100644
--- a/drivers/tty/serial/8250/8250_mid.c
+++ b/drivers/tty/serial/8250/8250_mid.c
@@ -94,7 +94,8 @@ static int tng_handle_irq(struct uart_port *p)
 	/* Rx DMA */
 	err = hsu_dma_get_status(chip, mid->dma_index * 2 + 1, &status);
 	if (err > 0) {
-		serial8250_rx_dma_flush(up);
+		scoped_guard(uart_port_lock_irqsave, p)
+			serial8250_rx_dma_flush(up);
 		ret |= 1;
 	} else if (err == 0)
 		ret |= hsu_dma_do_irq(chip, mid->dma_index * 2 + 1, status);
@@ -148,7 +149,8 @@ static int dnv_handle_irq(struct uart_port *p)
 	if (fisr & BIT(2)) {
 		err = hsu_dma_get_status(&mid->dma_chip, 1, &status);
 		if (err > 0) {
-			serial8250_rx_dma_flush(up);
+			scoped_guard(uart_port_lock_irqsave, p)
+				serial8250_rx_dma_flush(up);
 			ret |= 1;
 		} else if (err == 0)
 			ret |= hsu_dma_do_irq(&mid->dma_chip, 1, status);

-- 
2.53.0

