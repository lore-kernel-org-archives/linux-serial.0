Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797717120;
	b=yh+pq1E5JIxXjz1djYrv7Mg92E20ATKclF8W8vcgyVyPitWlwupv2S9zD4E5FZznR+rg
	 qCD08uz60LdqSgYdngwE6uPuDYhWsl4OKPzsF2KoQHaGx2lr60SFL6YoSHmoSUSfdaPpW
	 lZSoadyxqq+40S/mBc8oCRvoWPtv3sNA2CSAfMwBIFWXdxrbcAIPSTaSw3Q6MLUVJf0lR
	 QpDUr11IlRcMjVAaxGhJWHG9sQerJpbgwl1j22nPMCkIk3mLr6QkbKU99bQrztc5O8Sbm
	 vQ0DRWEieRGVkC+RtFwyJhIGndaervKe1rzeYwqaMZu+Ci4l20LO97+z7RgS17DSmSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797717120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rODFSdZNw5TfcXI0lcw7NrjD44u66n6TGMpf1BRF71I=;
	b=0uSp5Y+mmKmjbs07TcWG7vwpoUeLV10iaSOlSX0YgUJEsna0jLRuFS7WUHuNGY4LUaJf
	 aPHaidm0+Xngc6FlTYqMErDF8PKUC2rkP1qo5derqTrVlxMR2isOJd3vgynS2XA5fMKkr
	 VaEB597egLAGIRKd5dPNyOzMLwipoMau55QSTYSZmeXcZ7NqOcuelootmMfbKNADe04z+
	 yFsyFomWav4ACEUjBigGzDxIgYgJA8BNzhm0MMAmkzyKyTciFp5dYicwi26FrORx2k5Id
	 dtOCpI0/TOvHr592Ufv2Nki0eo0J3Tr0V12ytRsQBvuKOFp8MD63rUychufRygH34ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kKwcNqQi;
	arc=none smtp.remote-ip=209.85.221.175
Received: from mail-vk1-f175.google.com (mail-vk1-f175.google.com [209.85.221.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5022B606A32F
	for <linux-serial@vger.kernel.org>; Sat, 19 Dec 2026 21:52:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5022B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kKwcNqQi
Received: by mail-vk1-f175.google.com with SMTP id 71dfb90a1353d-5f038c6f3beso1122112e0c.0
        for <linux-serial@vger.kernel.org>; Sat, 19 Dec 2026 13:52:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797717119; x=1798321919; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rODFSdZNw5TfcXI0lcw7NrjD44u66n6TGMpf1BRF71I=;
        b=kKwcNqQihFF404BuVsMRx9Gszgw/g87sbn7NFfLDZozDKp0f8m+wJ+xBabw5qddoIo
         /8BWYi4vCh6lnfyW8quNp3S/9Ra63GSXM04A8HSDtFjH5YtS5I1RJM49wz6xT+ot6nCU
         My6qn5TrggHMZhGxb9PSs37L5uAbdRUmRdL1a+7OhcmNh06bW6+cRd4y6t3MDJiFXksN
         uj5TnZmaZlb8hZhyfrVKOYNcDMCUmjeleB+qVtYzdO4i5KzDf8yU4bIP50ps20vtYxyW
         Re4XYHxtt05v5MdfJgaPsE8NZ1QA/gsloNV0XvvlA2XBt2NlQtdWhhA7YMAeFU8U4EvZ
         MtYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797717119; x=1798321919;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rODFSdZNw5TfcXI0lcw7NrjD44u66n6TGMpf1BRF71I=;
        b=J2oU3agT26zjSx16TYdkvJY9iUNLNABXlxEdy01Tu897L1UKJ+hX65jNURFfdkYRqT
         HQl10QrkrP1CguzG2VZF8BkA9FfCkcaoqb/g1uLF1+v2CdRm39l+nDSMqQPsNmRr6NHm
         831Otaz5JvKal3V+PmJ7zW2PsoYqOmfeplx9sbcOY7Nwkr9Qm7zuXpIGLtqTYSAaPheS
         lh84BSwhKNhkJGqyLYoTGk6lH4L3vk80Ve3rEK+Xgc0SB7rPdl4eGKRq3IqiRnRGomoN
         G7TJN+oTS64z9Hv83JuaKo74VFU/rexNhBv6iIe6BxTfwMD0wY04jg6d+8nWedl73KL8
         oIOw==
X-Gm-Message-State: AB4q+uFLCkncMmkgBwtogfjbqndp0AeuuIn9ohllIhfyuBZnZHZVINtL
	RuCPnuE+FrJ/OdnHQxG+0/3iA3rjZRcBq2BTby3307no4Ba4AyoWB7Xi
X-Gm-Gg: AZFdTZdELCq4njePiCK5rb1XiomSRp39TdjQ2PyOr/3ldybNKBAMwO3eYfcrlQ6vThC
	8JeS8ji+QfmZIwpbLZSafVD6tcHUwE9ASiHOBke0Zw9gqFfKM9jCH7rloxL+OjPtQZT4a1dQgvN
	oTZuBh+EGybx+liZONqLGkgcm1u3ZsiOJ+yH8MS4wh50mzwEgcd40bfck/4R65O/1V0MR0ql37m
	b/L4rwRHyPxa9tMrcopbKooG7+rXNIcgdmzj1+EwoTkkyplPX5w0FlzqzL+fXLYoX5SiZ2R7jme
	F/xXrCkFU7D5VNN+JpGosx4Xk8Ar41NeeQkaX77AEpX6BJf5gZ8mQ3k6wGCT0GZQYRL+2cFvgIF
	6RrYZRTX7MPThd4VX/LNOu3jK+MS8hcyMEQc2Ylg9jxlDEKsNdJzJqDYX+nimZ7RG40tdV+Gag4
	+n6N2rnv+PoSK5tsyGC0ru49OOz3/5qFW8Yzx8towAeLhoxM/wzOAiiQsEF0VwKgro1nY5Q7nx+
	FVISnNarvymbSJkIkInqlo2+3MtgPJUpE81FOeP/oc8av9oeTU3fV6/mFu+zR2E4/MgPX7+Jjol
	P2xsaiVCWWR10XQBvbpiEJrv75fjt0q5GmZHHHQgwcoSlzWYrglxWPR+DUxpBPXsAli0m8QWffj
	1KA3gllTsq6b8pwTlw3n9JBJpcJ6hLUclrzGk12CTzQhS83HuHzKvF6QqO+2pXwFPu8A8PzA/yO
	l9Kg==
X-Received: by 2002:a05:6122:180a:b0:5f1:b9f1:44ed with SMTP id 71dfb90a1353d-5f1d9cb59c0mr644489e0c.11.1797717119186;
        Sat, 19 Dec 2026 13:51:59 -0800 (PST)
Received: from instance-20261219-201330.us-east1-c.c.kerneles-bugger.internal (12.7.24.34.bc.googleusercontent.com. [34.24.7.12])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d903cea6sm664897e0c.14.2026.12.19.13.51.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 13:51:58 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH v2] serial: pic32: avoid freeing unregistered IRQs on startup error
Date: Sat, 19 Dec 2026 21:51:46 +0000
Message-ID: <20261219215146.23577-1-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219213105.21991-1-davemadmaxxx@gmail.com>
References: <20261219213105.21991-1-davemadmaxxx@gmail.com>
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

In pic32_uart_startup(), if any of the three request_irq() calls fails,
the error path jumps to a label that calls free_irq() on the IRQ whose
registration just failed (e.g., request_irq(sport->irq_fault) failing
jumps to out_f and calls free_irq(sport->irq_fault, port)), triggering
a WARN for freeing an already-free IRQ.

Add separate labels for freeing the kasprintf()-allocated IRQ name
buffers so that request_irq() failures only free the name buffer and
previously registered IRQs, while kasprintf() failures still unwind
all previously registered IRQs.

Fixes: 157b9394709e ("serial: pic32_uart: Add PIC32 UART driver")
Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
Changes in v2:
- Add Fixes tag (suggested by Sashiko AI review).

Found by static analysis; compile-tested only.

 drivers/tty/serial/pic32_uart.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/drivers/tty/serial/pic32_uart.c b/drivers/tty/serial/pic32_uart.c
index a645b646..e3bf6bae 100644
--- a/drivers/tty/serial/pic32_uart.c
+++ b/drivers/tty/serial/pic32_uart.c
@@ -498,7 +498,7 @@ static int pic32_uart_startup(struct uart_port *port)
 		dev_err(port->dev, "%s: request irq(%d) err! ret:%d name:%s\n",
 			__func__, sport->irq_fault, ret,
 			pic32_uart_type(port));
-		goto out_f;
+		goto out_free_fault_name;
 	}
 
 	sport->irq_rx_name = kasprintf(GFP_KERNEL, "%s%d-rx",
@@ -516,7 +516,7 @@ static int pic32_uart_startup(struct uart_port *port)
 		dev_err(port->dev, "%s: request irq(%d) err! ret:%d name:%s\n",
 			__func__, sport->irq_rx, ret,
 			pic32_uart_type(port));
-		goto out_r;
+		goto out_free_rx_name;
 	}
 
 	sport->irq_tx_name = kasprintf(GFP_KERNEL, "%s%d-tx",
@@ -534,7 +534,7 @@ static int pic32_uart_startup(struct uart_port *port)
 		dev_err(port->dev, "%s: request irq(%d) err! ret:%d name:%s\n",
 			__func__, sport->irq_tx, ret,
 			pic32_uart_type(port));
-		goto out_t;
+		goto out_free_tx_name;
 	}
 
 	local_irq_save(flags);
@@ -556,14 +556,15 @@ static int pic32_uart_startup(struct uart_port *port)
 
 	return 0;
 
-out_t:
-	free_irq(sport->irq_tx, port);
+out_free_tx_name:
 	kfree(sport->irq_tx_name);
 out_r:
 	free_irq(sport->irq_rx, port);
+out_free_rx_name:
 	kfree(sport->irq_rx_name);
 out_f:
 	free_irq(sport->irq_fault, port);
+out_free_fault_name:
 	kfree(sport->irq_fault_name);
 out_disable_clk:
 	clk_disable_unprepare(sport->clk);
-- 
2.39.5
