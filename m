Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752586;
	b=lHpxjXR8BgIsTWRKyXI9RfbI34ecP40lnu4x399voDbT62UxFE0dk8aZX3PGBKy0oPKI
	 DtuW2LcK4/MGQNO/Wgy/gqXHRdwsqzl2s5JbLhWG6SdGHQnGZwbjl3y2/Y7lz/YwsG4zL
	 r4Zns/8DP3oKCMHZlKyog/9m2akSs0z9YXuns0gJdYOR3VQbzrnkMm3EBdVPmTTWdu595
	 zPivW/7zVQlxDDb+ieQJ7iTsdjQ+LPTYCmilgxLYRhqfGx7jGCJH830IlucOPHh4UaPRe
	 X2RmyX4opbDhSSTX4+ZSr6sTE+ELQ5sHwTVc0EUpBnq7AmKVBvU/JM65AtM1xgWBmhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752586;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=v8NczgAX2r2aaqiK9K94VwDrXtm9kFnNh0rziFZyv0U=;
	b=GboOWh0VYemNXhjx4OOSYWxlBAbKKlzdkQNQTc6kWG42P1GHneeW9BRxCjNHaG95/6SX
	 pz8yTfcHyjuc2tNVvSMshRGgs2nfRSgHbeLuElD9W7WwbB03SfCIZMZ55XlzyAy16Sb5Q
	 O7OCig+ogbBtI/FFGxrNhUFpzeqJfctKguoANAjoAcJ2GMsucxXNB2Iit7U1ukGcmgKqH
	 S35uP5cogt+Q2HfPGFJa12oxseby9iaG5ScjCe6oZ1OvJV7ymHx9itrVrhUCvsbchkWIB
	 IU7XTDm+/DKSxccd2AbktTS6mbDhZfJkmjjtUMfTRCW6WuR7gklwbAllfVJ133fDsJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h904UESc;
	arc=none smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F8D7606A6B0
	for <linux-serial@vger.kernel.org>; Tue,  8 Dec 2026 17:56:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F8D7606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h904UESc
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-70b875f6f13so15509eaf.0
        for <linux-serial@vger.kernel.org>; Tue, 08 Dec 2026 09:56:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796752584; x=1797357384; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v8NczgAX2r2aaqiK9K94VwDrXtm9kFnNh0rziFZyv0U=;
        b=h904UEScOZQSPBWVGoEx48WcSNlNeICiBKgGFsTtNqiaO6MJXRDEu6ZTYoRxd34AhX
         uogkfQedDyBpnIu+7jSosJ3aXRLDj3BU8Z/sf7VClrjnrCgDdsMzT00OZgThAVV6e7lR
         9I/lfuuYayLwguRhgrb5jyehrMGuMDg+cvdzFC3yJUpotbQZiDY+kZo8989Vso/73Hq9
         GYGrBb10PezuNJXioX9ShCAGrR4f2jRGTMgtBARyHQXKbTNYjRyYfM8a6j4DyVUiio+a
         Pf5MMoH9vlo0I8Sm1qmAPxVQi3LcFt0O82JWIP3+PaLt6D3v51BM/fwaT4F8a4EKllBZ
         q9qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796752584; x=1797357384;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v8NczgAX2r2aaqiK9K94VwDrXtm9kFnNh0rziFZyv0U=;
        b=HZeZgk8ezVCc6PXt8sC695miuARkMjUQJSbBANCYtslxKHD6Q0pVFFVI/p8tbF3kQl
         HT52GrellWwT7FjQDiyLkK3zjwtmeToycL+AWPggzLx9qe2gwBdMC2RK7CW+bWUnqT0b
         QaBGpb8lb+6OxoMbNUJuXtwTJqDJxsWBtdJ+mYgsffz5WhMmt53TwViJalif66cZ1Cbx
         ZvM2R5to5hk3tRS1SjVqE0gOiqj3pNa5uVI1YkRedbHxh5sU/X6OQw6NEMUUwx9fftjH
         mmANhDjvlITC0EwXz1n1nWjuoVnS+u/v/PlDUssBkh2TqhX2zl5rk4nfpH5aabKSYsn3
         Htog==
X-Forwarded-Encrypted: i=1; AL+hErHVPMK1xR0MZLLKW+aH/V+cmKH0qmBxULQmFo/L69IeS5Gec3d3N7s3x/KNjrBuSyNMA4+xFm6o2YtasAU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9lNKOIwJqPDCP4bv3H44kpJlQy7ot2xy4nP2CyiNSJA5KeZOwQ
	6H49FakT8V6pGvp7M+VFXMJ4AXccf2tiqmrGVn/HSvVN26cFFGFipWSNmrp4VHPN0yc=
X-Gm-Gg: AZFdTZdOOqrX5TzvIVUrPHRl4MRK3QzrcwwLiMAndqhheUz/D3PFYeS6dgdztbbIXDR
	fsCHCuT62c5SmoBDdR9chlTxCDwJjx1FTbCJl8k44h6z6tQf8QVJLnv4zPEOenpavv59l50dK3l
	lw3vl802qfVdpMYYRH4tV3seu46mtaEJZI80QXwNVpx3ch2aMs5aotpo2z3nL0OcR73Awk3hkui
	dmphy71lURDLEZznNDlMAyr/bgvzRUwvfHhCYsaJUiQRCgecqcJ1GaFcnZYZqdi+CxNxSCNpw/H
	qqGF3MRjWkXzH+uI7LmHurQDby+X3EKfCbh1+l8AVLjxdW9hse3FLKrIsvtQJbtcLgTMaFMvnRb
	pFQvmaUN5+EYcILj0CEm3KiWrDvnaOyX6d7llmV7JoubXvNXTJPSFoA3JCMJUhg/9bQXu55z6dn
	U2H7sR5RhV9ruVHzCjslcHo+OJtm+yMYg3LDBssXTNH3a/gi2F/HZW2NfbCBeso49Ej09P7qIfI
	iDPpzCj9IOpWPOTSw04sJCrJ8hq1onVxbJ6X8YzAjtZ4AtzM0YvRWG/IRWE8GGtp+IUiBOjP0cb
	v09HiRdKQ5kwC3GAIeiAfRuaob3N2g+YhvYjyEgRQNQhIMFI8wq5r7j07hdzCbESHh3W5vqbn7/
	mrhl5rrDNGbJpYtsBKZJP26mAamP0XTjtjwHKTxsmJU3QS/oljW/Ci3VlA2bJS63ooYB9AEfP77
	Hgyx78z2Rc8AFJ1v9MuyKh0Uka+VxLhX5C6Zk6NcbyaLGmYv+InNPHmpY=
X-Received: by 2002:a05:6820:a788:b0:709:fa95:9929 with SMTP id 006d021491bc7-71c29b6c493mr224091eaf.62.1796752584530;
        Tue, 08 Dec 2026 09:56:24 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f835374esm13974647a34.25.2026.12.08.09.56.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:56:24 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 08 Dec 2026 10:56:10 -0700
Subject: [PATCH 4/7] serial: 8250_dw: enable framed transmit on standard
 ports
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
Message-Id: <20261208-submit-serial-framed-tx-v1-v1-4-07c7754dbdee@gmail.com>
References: <20261208-submit-serial-framed-tx-v1-v1-0-07c7754dbdee@gmail.com>
In-Reply-To: <20261208-submit-serial-framed-tx-v1-v1-0-07c7754dbdee@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Jens Axboe <axboe@kernel.dk>, linux-kernel@vger.kernel.org, 
 linux-arch@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-api@vger.kernel.org, io-uring@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Standard, unquirked DesignWare APB UARTs use normal 8250 THRE/TEMT status
and have a known transmit FIFO depth, discovered through the component
parameter register or supplied by firmware.

Advertise framed transmit for those ports. Limit the FIFO/PIO path to the
smaller of the FIFO depth, transmit load size, and 256 bytes, keeping the
interrupt-disabled load bounded. Generic 8250 DMA may raise the runtime
frame limit after DMA starts successfully.

At this point 8250 registration has not yet initialized an unset
transmit load size from the FIFO depth. Use that depth as the default
while retaining an explicit smaller load limit. CPR-only ports can then
opt in independently of firmware properties.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index a5e893e45959..a98654392837 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -54,6 +54,8 @@
 #define DW_UART_QUIRK_IER_KICK		BIT(6)
 #define DW_UART_QUIRK_SKIP_EMPTY_FIFO_READ	BIT(7)
 
+#define DW_UART_FRAMED_TX_MAX		256U
+
 /*
  * Number of consecutive IIR_NO_INT interrupts required to trigger interrupt
  * storm prevention code.
@@ -637,6 +639,7 @@ static int dw8250_probe(struct platform_device *pdev)
 	struct device *dev = &pdev->dev;
 	struct dw8250_data *data;
 	struct resource *regs;
+	unsigned int tx_loadsz;
 	int err;
 
 	regs = platform_get_resource(pdev, IORESOURCE_MEM, 0);
@@ -767,6 +770,14 @@ static int dw8250_probe(struct platform_device *pdev)
 
 	if (!data->skip_autocfg)
 		dw8250_setup_port(p);
+	tx_loadsz = up->tx_loadsz ?: p->fifosize;
+	if (data->pdata && !data->pdata->quirks &&
+	    up->capabilities & UART_CAP_FIFO &&
+	    !(up->capabilities & (UART_CAP_HFIFO | UART_CAP_MINI |
+				  UART_CAP_RPM)) &&
+	    !(up->bugs & UART_BUG_TXRACE) && p->fifosize && tx_loadsz)
+		p->framed_tx_max = min3(p->fifosize, tx_loadsz,
+					DW_UART_FRAMED_TX_MAX);
 
 	/* If we have a valid fifosize, try hooking up DMA */
 	if (p->fifosize) {

-- 
2.53.0

