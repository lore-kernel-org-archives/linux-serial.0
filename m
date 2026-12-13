Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797168398;
	b=c9zJcRBqMsRVDV5eyr/nVCH962OdS1fBM8Zm9juGOc5ZomfJ7Z/C5EEYBN68ZpAxH43j
	 m48VWrD7BQpDaNt3WbYHgzOYHb0ZAlKm+UQzz6ZX11h/c1hfd272xBI3il8fBD3Q+Rhzf
	 sfRYZW98CoctLuJhR6wPi4GI6lkcvn4F/HnL9fFItnfWeXQU2TgCAkjq2K6Ce+4+S0cH+
	 z66gYuPwo7Nyesa8klJz29r16eq2gXe4Jbztwhqmktxm0koyIVogSq5OngyH8uhp9M5q6
	 Ls4qvRyDwoNRe7KiBO7KqDxdU+4LdikdKkssWOkv5R6kLTcW0BJ4KP7uPccxii/R+Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797168398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sh23AfV+j5pNS56wX226GuZVPE+UO5l7rDT4SVss7Uo=;
	b=Ll60scpD2p8jRSMOg++umtO8trnltkCq4+A1BttbOvCvaLBPeg1nmVaqWoYRvav/KwYT
	 KTRwvvO2r0Ua8KmljpYBATil5zLa5xBK9nfGptGeQJifPXfeVnUK70hj7TV/Fjclhiq6z
	 Ac8g5tH5fbmWM6f1qCLdFiRp+yMW3rAJLj4kSjONlyt9u0vmAT1biWiLZa2PjHXtR+QXV
	 ZnO/vpSdmNm2H2MLPG847gN3yW6F5X42BtRy4AbAcYzqsKqne4YbmbBwjBQDVpeGum7Gc
	 7n3yMXxawJ9KXfLBYvxt3TcafBVj7zIfHnadxoE60Q/+JaEnRnzQmlXFYCpZRJJAFag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wEsEjEwT;
	arc=none smtp.remote-ip=74.125.227.201
Received: from mail-pi2-f9.google.com (mail-pi2-f9.google.com [74.125.227.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2229A606A329
	for <linux-serial@vger.kernel.org>; Sun, 13 Dec 2026 13:26:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2229A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wEsEjEwT
Received: by mail-pi2-f9.google.com with SMTP id 41be03b00d2f7-ce1b5850629so391564a12.1
        for <linux-serial@vger.kernel.org>; Sun, 13 Dec 2026 05:26:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797168397; x=1797773197; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sh23AfV+j5pNS56wX226GuZVPE+UO5l7rDT4SVss7Uo=;
        b=wEsEjEwTd2aO+DwAwqnbNdPdcyHwTdKfqZmyjkOwAO7H9/mJ+kXsWw1wcBxia8fll6
         /5nQHxObjLhOPzq/scw+i6mP4gRSs0Vy4Ni5MeVSyCoamEO2p3CeNNGqNxPKfSfpZuLZ
         VRwSHWzKDWiT7FLIjZpvKXxvpERpE9T74IQdtKrgAAMFha7EkrjtFe8M679moJP77p7f
         fGMH6YgGdKTYcc2u1SSwXmks6bpkXigv5llfg2wXema8uAmWLjlQ0sa7GEDbkb0g3hl0
         C74DMzum2eJvfvT4ZxY3w9QvENNYCHg9nco6lwiUVWj2CjcpOw/On2+s/KrgPquta3T/
         e26w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797168397; x=1797773197;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sh23AfV+j5pNS56wX226GuZVPE+UO5l7rDT4SVss7Uo=;
        b=reeLPNMIyw9KHBNHjt3cmUNgbl2COmWKmk6wsKAzj1iWycD8V/Buyh9OULrukLBCfS
         /ZLKm/HKuiXzYIxH9BgPaZbRLAhvLt9Xa5OmbyuTK3viEvT4AXLLLjmvPnSNqTT8aQjJ
         2lz6UY1jtEdMqaqiQjomIQkF4oup06a51aa5kcZhC/GhdJUn4OkiElBltwSXYr6HiAHm
         QelBp1Xcyd1x4WunRP45Sy7MOjNM58AW4GDWUOhPfVJTOX8WpsshcGZGzITFrR8yaQk1
         qXHOvAc3BFE/GH6/CJpjyrxIVyB4PPVLaN2zlEgwbZ4B27u5khpK7TCokROksNTZCK5u
         ymLg==
X-Forwarded-Encrypted: i=1; AL+hErHWVTJXns69E/05anGy59UiEn6w4tVlHI6RSXojbToAGoaHGKZCCy6Fy/+l/6gW6jgpL9SG5LgLwoQKa/M=@vger.kernel.org
X-Gm-Message-State: APuU4Z+9qBGAjR0ybn6LeBvIVcX8I5pOElGXsMhMmCNeb0/X9MJ8LHHo
	D5uYHEbnRwWFIqdtRAMrD0L/ruNSVO3sGKu0UPLwDVM0VsmNlfzTe5Py
X-Gm-Gg: AZFdTZfK0MtJ3UmjAVRXmNWnvqqeiRqVk5XGd8XNAh593bA9twbkX3MIzwF/tAQQXZ+
	h+3WXYaRQzqJosxXSB3EjqZy0V3AcQVzSfFJb2QFydQoKyu7+MtFUPyxw9xAmu+uM3x1/WPBHih
	GbAmjwGtH+oV9csesBGs1qmrNG9j7eRHBr6dX+mzHRgQVd7ueYz6SyLoBRM/1x8REVbqQ/9WTZy
	b9tNsVGplBX94Q+C+SAxz5JUNzLlhD4woNCkeGOcPW2VrOZfslErTSakW7gUpAujYkBxYUXy0cF
	OoZqzRguVfbw0MrwhvBHVkEEIRof/e+WxmoPXc1kUN3T/hhfsAP0S2s0noNvvduZ0INWpfN1xaC
	xKMXiVontdWrrIsk263noM39iW92jgf9X64XVadQPup/prGYhmIvubGiwbq1T10650SrKDNhvZE
	oaS1sjg5NCHIZ6EYPD2e7e+hoYHf14fFsDw7lLj+TmvApYBYYPRKjB7qaz5apDmiZUxZtzuIF45
	oqMzV1t17x8ukW1ptHNAqrONRj47GQU95Ekn+xuF3/sHTKSGsY258JoHGEEYprzC0BtSu+VsDJg
	fhtkJFhTxhGCn67IVzFNZE3QnRfOUd/oVIV0xdY2MdRJS5kmbRRGpzdCKEx4ka6lC5YuSGjcA0c
	vJNvYtpWTblpjP5pFn08=
X-Received: by 2002:a05:6a21:2c04:b0:40b:68e:ea21 with SMTP id adf61e73a8af0-42341f1ac34mr3142645637.19.1797168397495;
        Sun, 13 Dec 2026 05:26:37 -0800 (PST)
Received: from shan-YTG-XXX.. (ec2-16-106-84-210.ap-east-1.compute.amazonaws.com. [16.106.84.210])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bb6f98edsm1006532a12.0.2026.12.13.05.26.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 05:26:37 -0800 (PST)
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
Subject: [PATCH v2 1/3] irqchip/irq-pic32-evic: Set IRQCHIP_EOI_THREADED for level IRQs
Date: Sun, 13 Dec 2026 21:26:03 +0800
Message-ID: <0a79dd708e4e86c789f5bbabf88d5819c46f9df7.1797168239.git.shanshanzhang711@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797168239.git.shanshanzhang711@gmail.com>
References: <sashiko-outbox-266387@kernel.org> <cover.1797168239.git.shanshanzhang711@gmail.com>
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

