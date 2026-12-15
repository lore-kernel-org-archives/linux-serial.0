Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321647;
	b=ZxpsghCLQaTCYjpQV4Q78m6eyT1Vq2sxevUykx78Y7goxBcdW9ZJ84DppHtvV1yH4zZT
	 GXN9EP/lUgpAnPOOs7Y0OTGcT6bIABloW4Rpe5YzSkEBmpdgLnzQjiVi9hAMVTz7nfyGG
	 vpSvmhLIAMxI8EHmnhCAYPpaHndD8nRLTG637fhb/mxiZnN6mamGZxKeokP7lfJGnKdHe
	 mAe7Jy6VSpSfeWtUEwA66dpetHOr5qo9AdkWjwhgOR8mDsrHAQrnru43Sjsig4jIUVAel
	 MOu8R09p26BIQOgMzYvmzpPKk9M1KZlqPdmzmt7JnuqNRZidjcUaSUaL1XfaxruF8sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321647;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=Vm4l2HosZaPNbPKo7FlrSX/JtPxhrdUgngrj92B/zaI=;
	b=WOsAT1tGVkckE402tc3pckmDEABLxhKtOevwXYH58xWVynVy8jfJfuDC85/vVKAfIzd+
	 7Psh7wfwE/Q6g25Cilty9GW0hptamaBzx80dQz5MMSh/n2qustkv9fPGeNpYutmcDfEq6
	 XAfjQj8hcQ6JArZv8McLUiMRgMm+EQa0o5KcmbmkgAAZ/I4b9A1doo97ayP9wkFdCzzRU
	 KU8fIhJf4H1d4WvEJ7W78Eok6GO2H+xepl1torURmAVrG5KtBcn+7KpbysceM2Go798RE
	 /DC4qA0lpgWdaAtH8Znr+KU0w9Ff51+V1Ap88NcJb7r4BQaviJqnAu2/lcpsN9mXI0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QCzd5lSd;
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5470B606A339
	for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 08:00:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5470B606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QCzd5lSd
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-71b45386310so317003eaf.3
        for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 00:00:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797321645; x=1797926445; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vm4l2HosZaPNbPKo7FlrSX/JtPxhrdUgngrj92B/zaI=;
        b=QCzd5lSdTy08X0u+67h+8LrP4qC3fnty1XPdBs75SmXYwDPwH2PWT56L+bWVN74hT0
         PnrV0jpyyZMxBC7nr7Vu3jT+rsCP1VmlOT+NPrF3g9D9O7foGAunQVh8cYlQ1n3jrXlz
         lz+Ba8JKryxK6BavJWZUhbWkq+srh+fctWKSRewKsihE3SbXFPEws0CYmIdOq98Pxkb8
         x4DJtmjUxN8o0jSrPX4/qEnoEorfWfMX38Xu0CWELMxzlAYwtyVbm+F0ioiJD+p3KiXw
         JZm0xVxUv4T/hxwYUL9loXHLHyjLDNGO6P/cQ+s/mXCdkmh2U5FSvhjPBCkTOlXTfKr0
         EYfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797321645; x=1797926445;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Vm4l2HosZaPNbPKo7FlrSX/JtPxhrdUgngrj92B/zaI=;
        b=FXO+hqqfJNSuI1BNyCWR54OD94Vb0r4tThatd5F/HI2DRJhRnQgg09ii31fsLPvzup
         U7q2+Lap3p4PhvIlgWhqw/ILvvn+1iWOiq0tlCUPnb4a/xtejRBH8ZRr7LUUjqlmhDc1
         u07XaeEbJ/P4XSGGwuSIfvLE4pnTd8zTJNSYpv+n4GLimzQY51f0RU02S5k9wxF5G3UB
         rhEfQ+nXP8prWu0IbXynMDQiiZsXYd8BerbZ3lgC8S5vXe9Zcj/syMtXbZfX+56q58t7
         DZTZ/vUmPSorjMdcZh0IrDfXFZ2MgYcCFQ+Yy5kMVgbUvB281v2mUvEWAZz2gQKLe1Bd
         r6ZQ==
X-Gm-Message-State: APuU4Z9TS0GhvWElF3Klg21b7SbTqjyva0sZ+vqR/yVWDbDGxJr7eqQv
	GQSIHLeaS3Syn33GdaPC+/HNzRQ/h274vl82TSE+wThy98ak/cL2x193
X-Gm-Gg: AZFdTZeRnj50R/f1mN+tq1n6HEM4w/60Ilo6uVvs0OtGSbzw7m3NA33keiXVnwhiwEE
	MuqX4sPhMBbLbkeg3kg1ZUdtpHowb16JGazXM6YzJFy+jFjg8EPowkuZMQ8UtBx9uVWltKOhtl9
	FUzIye4ocWfcyOZmCiBupJzguSKaIXfNqXb+UGbvqXQ7kL8gqKDDzDBMbg6BDdKFSW0VwTIRUCX
	rAxnQzUQBt6ol3dML2J0OMaqy54tU3sOApA1gTKog99kx0ywCZeAavwgzeGQbDJ2nztqi9nrr9M
	zXQW4YdhANYsSJACbQRLGLOD6nZc9tKHvFPY7gl9qrpst74JLjJtWySqCx8l+Zzw3xbOpwVPcNT
	4e8nUVmkvNhssSICMxCTvptoLA3XAgWBtZ3PmDu34U9mIaBT796m1Jy7NbhIfweKSfhgl+GsM02
	/1Pe+3vTJhahY0epD0bW+kJTxHTUCEsoZhYqumfrPY+1LpffXfzUHp8SAPjgff9BuSlSSayw3UQ
	6Q6jWsXkOYXOZ4ex6pbmgjhMoW+4s7y+zzSjcU7UvgaXKXVirn13aa2UOLB7/Ua7/gvJSHmdYxj
	wcePtmH7okI9NH5Qm1ohKU8K042+Qwnbk3p/9IfaFKHxsPrlBjGLDigU3BrCqQ27iF3UZ5KWDo+
	Fr089Ia0Coxoixdi/q79epPAK501PRLTc6aXKFNzef3hW/5e1woAXaD8IOJfIBRndwF6tdw3qK9
	SJXHhWNLkPXlIGXDcMVulcpR9wgt1G1w2hx/78xOVhRfZR+icEt9oBjSnYwDSGkFUkpgy0gtUZV
	ftq
X-Received: by 2002:a05:6820:6ae4:b0:71d:ff25:748d with SMTP id 006d021491bc7-71dff257592mr332327eaf.67.1797321645199;
        Tue, 15 Dec 2026 00:00:45 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71dfa2d0271sm1076671eaf.9.2026.12.15.00.00.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:00:44 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 01:00:27 -0700
Subject: [PATCH 02/16] serial: 8250: replace both divisor callbacks on
 registration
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
Message-Id: <20261215-submit-serial-8250-fixes-v1-v1-2-3bdc9adf25a1@gmail.com>
References: <20261215-submit-serial-8250-fixes-v1-v1-0-3bdc9adf25a1@gmail.com>
In-Reply-To: <20261215-submit-serial-8250-fixes-v1-v1-0-3bdc9adf25a1@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Jisheng Zhang <jszhang@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>
X-Mailer: b4 0.17-dev

When a driver registers a UART over a matching slot, a baud rate
change can call the previous driver's divisor callbacks with the new
driver's private data.

__serial8250_register_8250_port() removes the old port directly with
uart_remove_one_port(), bypassing serial8250_unregister_port(). It
copies only non-NULL callbacks from the new port. A driver supplying
just a getter can therefore inherit an unrelated setter, or vice versa.

Copy each callback unconditionally so a missing operation selects the
generic implementation.

Fixes: 0238d2b4a4c7 ("serial: 8250: introduce get_divisor() and set_divisor() hook")
Cc: Jisheng Zhang <jszhang@kernel.org>
Cc: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_core.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/8250/8250_core.c
index b5debc2b8c06..71766f88ea4b 100644
--- a/drivers/tty/serial/8250/8250_core.c
+++ b/drivers/tty/serial/8250/8250_core.c
@@ -819,10 +819,8 @@ static int __serial8250_register_8250_port(struct uart_8250_port *uart,
 		uart->port.get_mctrl = up->port.get_mctrl;
 	if (up->port.set_mctrl)
 		uart->port.set_mctrl = up->port.set_mctrl;
-	if (up->port.get_divisor)
-		uart->port.get_divisor = up->port.get_divisor;
-	if (up->port.set_divisor)
-		uart->port.set_divisor = up->port.set_divisor;
+	uart->port.get_divisor = up->port.get_divisor;
+	uart->port.set_divisor = up->port.set_divisor;
 	if (up->port.get_rxtrig)
 		uart->port.get_rxtrig = up->port.get_rxtrig;
 	if (up->port.set_rxtrig)

-- 
2.53.0

