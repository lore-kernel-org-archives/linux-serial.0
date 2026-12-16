Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414270;
	b=nuhM4j77KlwDxf1wug5oi5pDJNtje3f5u+o/uUG1H92oBZeVOFmJsrnhmekiQHcTgxIE
	 FM9swpMJrBp4Zr9Rxsubk3841u9XQl6NifA8eU0EcHkV0IChvCREpJCZisF5h6cfB4J/6
	 4L5b7nh7rs4opsPx378RqlajMSzDOLybowokcn5o95fmjDnkh2uCC2ICvp+/jBraaF3QL
	 V4hC/8o/5k2lgdWIi+z6rFBBErUT+JHowT11ttLS9ifK1x8k3DIpJ4a7sB+OsBqnQrCn3
	 JgwR8K0BGSFZUYAG9HErfdatStgXjE6Ue1A8V3pYJJh8qW7+YvgmUVRWzIOZd3Y5LTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414270;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3X0p1kWJ/gwz3FkfjpnIauhxfBlSmrrboLdRDtdMzyk=;
	b=epd6KTpYbziI6sKilI6Rk97bGA8+EnJV5XHB030D5ZOlD6ypSWK8Zx++RpQ28K/47tLF
	 CVDvKpKw4OqqSbJkIhUSVzbAL9tYaw1WsmpdJwNBAgKGsIuvQwYysdCpCVyU8pQbyAehF
	 yqtl8KWd/qhF9D0rsClM9StdYT9CkcZv9DUq94JEO1UlwWjLAJKqtfR0OTtdovTVFCeyG
	 nF8cZLNjoL0aOqo446GgcSG3+8R6tzjUqZLNBJ63KThsNuBsH+P5h371BxKmRAOidvfIY
	 cSXDpPfpZbH//0PgPTsd0C2cAy80YJVDgUwGMCmcnQCT73rQ/VgIrfBlEwnfY9bynhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xPLQQdTx;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E861606A31F
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 09:44:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E861606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xPLQQdTx
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f02f04a426so12666635ad.1
        for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 01:44:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414270; x=1798019070; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3X0p1kWJ/gwz3FkfjpnIauhxfBlSmrrboLdRDtdMzyk=;
        b=xPLQQdTxqmIvR3J0COrjC+dp6lwzwxI1G93736UrxOT+p3lQ3tYG8yVafP6GjhCvQY
         ergatz9fqHhlxHKGBlVDmhjas/cwXZWcDtDPFI7r6YyNTKdmOdSf8p6K2TtpLErfw2eU
         MVEYHKcbpFszhanDF5yEDWgCwNKBl6OoBoCatBIaZZuu0ksFD8Vvgcd8A1IS3r362jwq
         3+xEDqqp+UcshdUCw5oGfj/f/23r/uNwJGw9W8iigqEcVbZshVjjGkZjSj12ROgagpkn
         04nOj+vJ+oS5cYnLigymBcaxfg+xJQ+gIm3kaEe9BZqJ+Eg3Iba88a/JlYZMWedTZeWP
         x4qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414270; x=1798019070;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3X0p1kWJ/gwz3FkfjpnIauhxfBlSmrrboLdRDtdMzyk=;
        b=kohEAcGoGASxa0z5BoQslxFM8Yc75BN271DdqA1WUOuZLBUX3gOEfJOawjuA7rd9VD
         W0iXBf1o3w7wg6x7qyBCNtQLlHtsNYVWAGatDtAsdh6inL+6H3OjiigGVS3WHx7QeoqH
         hKGdCtrP7eoJgB2IGf1zp1Nz/s5lf9EB/aOfCHd1kdJJXz+dAWB8ZXiZYFIXCjXNmuwd
         m/qDSCbJtpebVQYPu9j92qVlSIRtfS4pqqGMa8KuGHNthh+i6woRShicIuYQYFhh5va1
         PymEgAsQbc1Mbb4t/wUE7ZdzPB37fflHuUafFmOXzOsCy+rHcLKE/iCH4X3t+npm9cku
         2ABg==
X-Forwarded-Encrypted: i=1; AL+hErFPsXaei67pyVNt1UF2R0cJ4TBf98xCV55W3hDxDip45QDsMtanLK2hiOzN1h5AoNGPIR9b2PBRAZ63PFw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHA6A9CW8iPt8jjoFAe2lm5Y6dvmrwySZWay5YYyR+yLa1kDKC
	VfXgAblYv2G+cdJcSLzLUFm6ZKkTRvNg+kWZI04iqHEQQgyRjWlfN+bV
X-Gm-Gg: AZFdTZdUbw+76Bf6nAlgZNTnhf5DJ+X4zd22kSgO+iCZw3dHkxJJWZyq4Xq+65ngGHQ
	KnWjrsALa3PQyAuoo2v6Cb4Wa/IbP+2/i9UgOIy/pVNmCiw1OlaY4aptJ1kJiVzS7UJaK/5gPDz
	vficQ9sLePTS3BwtRbyTsV2v8wQ/38PWKkDl6XNThSwD7OXATMhX9ePfZAsZaP3BV8NetRqbie+
	SDMJLAWJ2wCcBEfZcFACSyK/odGZrpidguDtzrclVTRWQ0Aef9VtOzX9CN0Cz29bYGKscslAnyI
	zJkGmbdipwmFkC2wONtKClCM96s9v2IwSTevcAx6OS0Xo5TiuJP6NzYBgwM9tIbJRQNe/bHfwvt
	hWzX1magwJeHnU2GqVKSsVaV6qtiqRBbS8zt87FfnHSYPmQFEMaK0TRu1CoavVzPjL6j5nvLK9B
	NukmXpPo0XzfWqmhsEk2VqRNj0EHRcrXedCCZJqH+Zr26sv5F6w8SqGj0OfgLLS0cImgVG1qgiY
	NT2Hh3yJ1eVJD7pJ1keCHeJh7MJBPD73mW8vyjtJ2I9OFfyQw+aMTZQeowEhTnUIdb4r6iH4BDA
	54nYxJa9KZ8ZvB7+gunUwR7scZTXJupluL8UtOgzWy5OgaVLXUigbJxptU400g==
X-Received: by 2002:a17:903:37cc:b0:2ee:1f51:32ea with SMTP id d9443c01a7336-2f51ff750a7mr17346625ad.25.1797414269602;
        Wed, 16 Dec 2026 01:44:29 -0800 (PST)
Received: from shan-YTG-XXX.. ([209.33.166.175])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9b4bbsm42539625ad.44.2026.12.16.01.44.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:44:29 -0800 (PST)
From: ShanShanZhang <shanshanzhang711@gmail.com>
To: Thomas Gleixner <tglx@kernel.org>,
	Radu Rendec <radu@rendec.net>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Cristian Birsan <cristian.birsan@microchip.com>,
	Joshua Henderson <joshua.henderson@microchip.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Kees Cook <kees+treewide@kernel.org>,
	Brian Masney <bmasney@redhat.com>,
	Andrei Pistirica <andrei.pistirica@microchip.com>,
	Alan Cox <alan@linux.intel.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Clark Williams <clrkwllms@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	linux-rt-devel@lists.linux.dev,
	baijiaju1990@gmail.com
Subject: [PATCH v3 1/3] irqchip/irq-pic32-evic: Set IRQCHIP_EOI_THREADED for level IRQs
Date: Wed, 16 Dec 2026 17:43:50 +0800
Message-ID: <20261216094352.137749-2-shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216094352.137749-1-shanshanzhang711@gmail.com>
References: <20261216094352.137749-1-shanshanzhang711@gmail.com>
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

PIC32 EVIC level/persistent interrupts require the peripheral condition
to be cleared before the IFS bit can be acked.  The ->irq_eoi callback
writes IFSCLR for that purpose.

When such an interrupt is handled by a threaded handler,
handle_fasteoi_irq() masks the interrupt and wakes the thread.  Without
IRQCHIP_EOI_THREADED, cond_unmask_eoi_irq() calls ->irq_eoi before the
threaded handler has cleared the peripheral condition.  Unmasking the
interrupt after the thread completes can therefore retrigger the same
level interrupt.

Set IRQCHIP_EOI_THREADED so ->irq_eoi is deferred to
unmask_threaded_irq() and is issued after the threaded handler has
completed.  Non-threaded handlers still get the same immediate EOI via
handle_fasteoi_irq().

This is a prerequisite for threading the persistent RX/TX interrupts of
the PIC32 UART driver.

Fixes: aaa8666ada78 ("IRQCHIP: irq-pic32-evic: Add support for PIC32 interrupt controller")
Link: https://lore.kernel.org/all/sashiko-outbox-266387@kernel.org/
Signed-off-by: ShanShanZhang <shanshanzhang711@gmail.com>
---
Changes in v2:
- New prerequisite patch: set IRQCHIP_EOI_THREADED on the EVIC level
  chip so a threaded handler completes before the level interrupt is
  acked and unmasked (Sashiko).

 drivers/irqchip/irq-pic32-evic.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/irqchip/irq-pic32-evic.c b/drivers/irqchip/irq-pic32-evic.c
index 3c48288c9e6c..01a18e57d555 100644
--- a/drivers/irqchip/irq-pic32-evic.c
+++ b/drivers/irqchip/irq-pic32-evic.c
@@ -280,7 +280,8 @@ static int __init pic32_of_init(struct device_node *node,
 		gc->chip_types[0].chip.irq_eoi		= irq_gc_ack_set_bit;
 		gc->chip_types[0].chip.irq_mask		= irq_gc_mask_clr_bit;
 		gc->chip_types[0].chip.irq_unmask	= irq_gc_mask_set_bit;
-		gc->chip_types[0].chip.flags		= IRQCHIP_SKIP_SET_WAKE;
+		gc->chip_types[0].chip.flags		= IRQCHIP_EOI_THREADED |
+							  IRQCHIP_SKIP_SET_WAKE;
 
 		/* Edge interrupts */
 		gc->chip_types[1].type			= IRQ_TYPE_EDGE_BOTH;
-- 
2.43.0

