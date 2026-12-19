Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797715873;
	b=2yJbW69+61DtkDCbSMBPgXuhQnCXkJWb4L6FAYv3L7uEWRRuAPx94o8xaNeepZ2K/odQ
	 BaRHiumWXVPDKM9TtLpLXB0MYpALVs2Z17WnMqMFz3CmrCGv90Mce6yOtlz/VtZuLqvNu
	 nUdMYFw1pR6t8OuKtGir8F5qtQTD1bGKzRKdKkdOVptCbJe2zfV4kLhWa7A8H0PjqOoC5
	 4myC5Czu9f/hXdLXLhJEkM3Pop4S+zfFOKPoWTPB75VmHddeiF9CSLpUBf6HmMKTXgzRe
	 LIYdsIviUZoYP6o2E5darDZCvxqYeGIkCP5GZxyayU8/pHAxBcLcIGMuXjzRG3gt23A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797715873;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=AuTmp1w9yzmNCjTZMV6sSdFT9lvWxcruGDesB1df4WU=;
	b=bUOWvYlGmpO5kAeretFfljORnzhMvmgrw+EkovlS5rmW/jxo6d2vH/tNKARCBhuL2FBm
	 0UK5v2wPF2/fh3bBpgegZVQaDsGu03DCV2khpiDMmFoEEB6DZbJVLYgDoZNtuMKbvPcm5
	 9FgWv3wxfAwJrnSUPhX6QyX5WHNwGU2h9HuRdMWiCYKngjr5d3BE2/ELgaT4HHG69qFyp
	 gzI19PeyZ9Vo+xLokKshIijnL/9ICwY/0zAkkFlkA3SKf+ajnYi8KNOZIqbymPMZqcN0d
	 VeTT47043i2noTAqGEdHcwKgkhz7UjOUgXFnX7qoGQytX2Et/PrVmtlSrrh1zXC8FTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gMihpD8D;
	arc=none smtp.remote-ip=209.85.217.42
Received: from mail-vs1-f42.google.com (mail-vs1-f42.google.com [209.85.217.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FE4C606A337
	for <linux-serial@vger.kernel.org>; Sat, 19 Dec 2026 21:31:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FE4C606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gMihpD8D
Received: by mail-vs1-f42.google.com with SMTP id ada2fe7eead31-7dd7535c137so737727137.1
        for <linux-serial@vger.kernel.org>; Sat, 19 Dec 2026 13:31:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797715872; x=1798320672; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AuTmp1w9yzmNCjTZMV6sSdFT9lvWxcruGDesB1df4WU=;
        b=gMihpD8DzBDC08ZK3k2Al5YIx3ERxqQjfpK0VSh0wktKRPSuPw6mE/VdBGUlDBNe7s
         IBWpGGyPi76+MHAK+/joJVGNbZ/XUKRsESY7Mpczpm5RQbFn+VZLm8Qa0WA+m+E0/QTa
         JVwKZhtD86Xh1U6VNCKVlg8mCd2qof6e7IvN+omQyulYCNDvkN+lB3gtQMk/ZBopoalu
         jOaO0/FVayew0G467Wbjw3xZK40rt5pLPnr6kGbJ360s2wX4nRKPQHwezrSNTz/KiOzf
         kNcNYInGN6YX84uIkk9QyUi9qop8Qkgl6MFYPB2giOuBvuwzkrBo6Ah4MzRjukkTAd2R
         2b3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797715872; x=1798320672;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AuTmp1w9yzmNCjTZMV6sSdFT9lvWxcruGDesB1df4WU=;
        b=psI4B8TX93a6QFhwL2SUy8bymTRoGly8YjKC75Qw4L+zfsrtqkd9jBfsspBoizaRWk
         02pUVmC1UjQisprByXHtccQy2vbXsWHCfAqpw/0hGqONK/khJNZm1QxIIJHPC/bOlDPc
         KwWd1JatCvpnJurvllZBz9fC2OOqt1AqcDYm/CtWphO66fn7HMhc6VEc/twZmY+JCC3o
         VCqrLpitVxmWVzie0SYI9AOjgXNOZo+uhiInyPifxSpJW7x06dSU/FtwoA5VFxoUp1IJ
         dwK+hOHvUn7X29tPTbEoW7tnODmWH0AenTJW2piEEB24i+nmIr+RGNn5Z3Dr0I96KHrO
         nLdQ==
X-Gm-Message-State: AB4q+uGg+TgGGeH1RoAqz54ZZDBOPMg3oitQK83GpnCTwEIB8xUNEOIw
	S9OeUQtJPn874PI8JgUHdKOedWpU7tUC0wLLauUGEDxFb7JknqghjiEh
X-Gm-Gg: AZFdTZdpMQvC9ORQbOzeVMvqmPhvIrDfNM2hzdkuaprW50DpqzkHJA3qXjdBDXytHAm
	Mr20DmS2GsX4J92HoDq7tqJka9YpvFw97Yhlhuy4mlXq30b+C/uUZYvuwBNTIaPwSVwuUB6D3QD
	WqMioCMxMcrkl9Fv91xdXtV0HHAKWspnBHQDamXpzff61iyDnPuder5LhwENGr0ynJ7icXA79Ws
	8anLVxtkOVl+VRs1Wda+4WK+Axo3ZzIoEUm8ZLvYyLJFzFNeFSBW+9aH7n6QCdSJ1EPCTYAPwpQ
	+Yi+MstRdGkmNa2WL5V39T9GZdLMiFwt9m1dnRn79nK7Ov5EDF3TYBs7L2iT6R5TF1+PoNElcHA
	k/Ayl2F5GPKmdJaRec9sqF1AAYBXnxCG6dyQtDXhVDi0uIjYqrrUV3cRiPsw5PXobn/hIcfwzKx
	pXijFmX0K559gWkYR+/NG602OYA1LW065eDZknPMMVW/fZJOn/i50UEe898FRvwAsumz2UKgBQK
	Frj0uon75mUk9cWSYYtJKEpa/R3hix6vKMS5mSRE9zdHurIow7/lODo6DRmw8vXw9bkRQVPzDZw
	ZQAVhWIMlYySrs3JnJxzeBj5dqFdKiEBXGRDUKoeADA3kIiYtV1rN6ueiBCfi7eZ6zx1ESHQCS3
	Z8K/ssnVXsD0XjP1xvztRYUaDItxlegn9xSvmtuPxlbGUCptEcg3bvcMEvZfAhrwFOwPdLDAmRk
	kojx04PgfPwZNs1krY3rhYDT8=
X-Received: by 2002:a05:6102:1499:b0:7dd:76d0:3a9b with SMTP id ada2fe7eead31-7dd909517c0mr664587137.29.1797715872513;
        Sat, 19 Dec 2026 13:31:12 -0800 (PST)
Received: from instance-20261219-201330.us-east1-c.c.kerneles-bugger.internal (12.7.24.34.bc.googleusercontent.com. [34.24.7.12])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dd9037a2c1sm762237137.2.2026.12.19.13.31.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 13:31:12 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH] serial: pic32: avoid freeing unregistered IRQs on startup error
Date: Sat, 19 Dec 2026 21:31:05 +0000
Message-ID: <20261219213105.21991-1-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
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
