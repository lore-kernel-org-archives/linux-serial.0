Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321649;
	b=tLHOupik1GaX038jJ1njUWz3MuVDW+rwoeFaItVA7QWfSIpRpfQvu0hx3oIvVYcAwOuP
	 K6q2b89XtjIn4OBM3a32ZVC466MKakC3He5N0s6VkJ5suFX5kC5hP8bF2x4nhs7d087K8
	 /q3ZPAbcULIwuWXG3WDeU/w4xCAa2wtyob5S/tq3APJvlwXUdb729JKx7+XFgyruXkEAu
	 t1kIA+Qofaey7LvwswwrtMR+TF9W9KG+mLWz794q4TheG6Qjedyu1GEzEBn7lSVJ7duyO
	 bOs8OKHW0bhrnLYS2kXHK1rZHr/xVWHykEjeh/HRvDlMum8933V14qYF6JGU6huyzUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321649;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=AzQ6lZdQMPaPMsT1Lh4CijEmD2v7f6tKEhZReZ1RwyU=;
	b=t4KesA8VeSeFWGHp/Ts65/lZWhHl4P5Mmc3jQIJe/A6DUVBcsv38ul2EU/vyb3kQtHVe
	 yHqu+REZ/UFWAgIXBH01kCiJFlDji+8lBaWNHl4U3mmgQjIbQGRCTVRSMmn9lxts156XA
	 ccBtZHcWj9HpVkRw/0WWoOTqTeAKcL6IWPUghT6qZ6R4yp8wp3qT9ONfpbanxV0TZdjsN
	 w9A0O8qMaRJ/emF8yRRmesZDOiVvb0Xc6xvtiig2+okLo1tGRMhgPRLzjfeQJM9snWIOe
	 +Egdio5s6qXvqVPHKkKZQxdA4QZ4BoU94lLgu1gNZmfH1sMxkU39Q9N4nScBh8nFIeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yLeUhq9s;
	arc=none smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FBC8606A69F
	for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 08:00:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FBC8606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yLeUhq9s
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-70b875f6f13so324611eaf.0
        for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 00:00:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797321647; x=1797926447; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AzQ6lZdQMPaPMsT1Lh4CijEmD2v7f6tKEhZReZ1RwyU=;
        b=yLeUhq9sDmV4kERicG1UD6MkFloEbXNkFny8k7j/QnEGhwBC2KMoBPZ4IdIbps82xY
         fIrCMd2GeaN3W7m4o8QehRQ58wKtZN9BDQ/r1Cmfo4P+NJMCFswnK823M1An35x391b0
         7tMZB7fTeZ3ChtoQgD+dSzEPq1bEdA0V6VYIMSejIdxEArfU7phNEegNNJV51C5V7niM
         req5ARzCT6FW348MgxbgeY6dkwdNTRoGo1WJwm/FcRMD6dTlaspeC8cCErdxjs8GofNU
         x0i/DQpMpYYBuDB9keAgP8hG+bqR7nTHqVmkbrO0aTYrw13BsPlcSTApo4K6FC0Emuww
         cEIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797321647; x=1797926447;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AzQ6lZdQMPaPMsT1Lh4CijEmD2v7f6tKEhZReZ1RwyU=;
        b=jNKWicPwo80d8QWnO9lRDkc3AcQLnnpv+/+/lSNX7JySBzwiJJ8pW5Po8B0XpZj+7R
         gLp9HLEpe2Ir4uxnkuvvAWi3+U20alp4xXGLsUf4uu43yvJHVC4suQqxK46ccZuHgJgy
         rY6E0Qt5ICUV/XuvTfKPqz/yzyB3mCWF7eTMEFCvGajEx9Zx+X35zcepWoyyqL2pklWE
         teGDdTU7fGat03SoydJWP0K8l48UnATbbw+Xhhm9BDXirqCREKwfQh6BCysfd0uHTinq
         Z2s8wdABVQZ+ysmPIB46yPb3I/2TJhFeg1zh4EYMjzlwtKM/sb5VJaORMTOD04rQxo3c
         9nBg==
X-Gm-Message-State: APuU4Z9I2BLRwBOQBdmD4c7QMV7hJOcHFhnW6MCvNYav2A0l4fncMXus
	K17Z8Xsv2/WWuSmDiW2SZBYRqKPiI2sKx5NZwZJ9THRMBUwYw1FlTuAS
X-Gm-Gg: AZFdTZcfY73foz+Rkso6GisPfSqV3gDrTTkZpNfBK4CXaie3kzPDy6+6FuAOm3QzuVm
	ABcMLcva7P6PjpkK2Qn6Z7GnzFNWPMwipDhUQYzigLYMSzNaEoRngABXgykGxC1RvRD+n39i4ik
	NDUC9k5xvzPRPa2H9n3Mpxv0LECKZAbX7LlYnjmFSjnSRFNlQ60HXkiZ3cysPCjKIWzCddS5vMx
	8Liig3g97W40iWclim9RxPtdThxJ9nCLpexVCNmgTCs5tBVWYyLmsdFSHiiGbzE5IFI2aRrPiJE
	y5S4vI/aR2rna/3RS04yeXKm7dNVR/8+P39TbO/1MbC7YJyjrqoXAtB5i8aVvUW0w8qqRvMhY2p
	ly6yvg12gM0gSF5h1jTC5+HEHmJmRFHUAJYIaVKGi8Hq+TpJIIK0RW4Qc2KxXvFpqKF1YBYIwd5
	C6leLCVLhzZoZhVD0XWi8hp2/MhrJrje7r+ZG130wawUVCtgXTaud89j/pK55u8mAjYAJCIACv8
	70OxlhCbkJ3KLzp0tr51pr46YY/UM2O/D2FinRvRuCyKRLu9eQ1V4rd0r4YfVt/cFhlclczM+Xi
	LvyO4bkvPqjl+UQwVBBNdvu0Ow9x2s6S8GcsE3Wn7/nyHkNEm2ofHJOYfevD2l3quqPrR514/K/
	LjbomEX8ARQ0ViubwCuzXMqOPfSETvUsHcYkwQp2VNE8JKuNSjv3EhZQD6v2aosaaqgCGYsnVce
	uqw3taqY//iNmzLUmRBXoDkjznZzMYXxCpTv4GVM2eOtd8LGA0BWC6uILePlH23jf56+Us1ctfD
	cne
X-Received: by 2002:a05:6820:a702:10b0:71c:4867:c77d with SMTP id 006d021491bc7-71dfa1b1598mr756215eaf.54.1797321647479;
        Tue, 15 Dec 2026 00:00:47 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71dfa2d0271sm1076671eaf.9.2026.12.15.00.00.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:00:46 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 01:00:29 -0700
Subject: [PATCH 04/16] serial: 8250: clear RX trigger callbacks when
 removing a port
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
Message-Id: <20261215-submit-serial-8250-fixes-v1-v1-4-3bdc9adf25a1@gmail.com>
References: <20261215-submit-serial-8250-fixes-v1-v1-0-3bdc9adf25a1@gmail.com>
In-Reply-To: <20261215-submit-serial-8250-fixes-v1-v1-0-3bdc9adf25a1@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Crescent Hsieh <crescentcy.hsieh@moxa.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>
X-Mailer: b4 0.17-dev

After a driver is unloaded, reading or writing rx_trig_bytes on the
replacement legacy port can call into freed module text. Accessing the
sysfs attribute does not require opening the port, and the FIFO checks
in the generic handlers do not guard calls to a driver's callbacks.

serial8250_unregister_port() normally re-registers the persistent slot
as an unknown legacy port. The slot retains its RX trigger callbacks
and sysfs attribute group.

Clear both callbacks after uart_remove_one_port() has drained the old
sysfs users and before registering the fallback port. Its RX trigger
attribute then uses the generic handlers, which reject a port without
FIFO capabilities.

Fixes: 8a6c543cf8b3 ("serial: 8250: allow UART drivers to override rx_trig_bytes handling")
Cc: Crescent Hsieh <crescentcy.hsieh@moxa.com>
Cc: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_core.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/8250/8250_core.c
index 71766f88ea4b..f47a31dd58d4 100644
--- a/drivers/tty/serial/8250/8250_core.c
+++ b/drivers/tty/serial/8250/8250_core.c
@@ -948,6 +948,9 @@ void serial8250_unregister_port(struct uart_8250_port *uart)
 	uart->gpios = NULL;
 	uart->port.get_divisor = NULL;
 	uart->port.set_divisor = NULL;
+	/* The fallback port must use the generic RX trigger handlers. */
+	uart->port.get_rxtrig = NULL;
+	uart->port.set_rxtrig = NULL;
 	if (serial8250_isa_devs) {
 		uart->port.flags &= ~UPF_BOOT_AUTOCONF;
 		uart->port.type = PORT_UNKNOWN;

-- 
2.53.0

