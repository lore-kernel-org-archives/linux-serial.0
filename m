Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796855121;
	b=LUQUAaQTUXY9Wz23IdjTd1cP3dwU0BNSyFtX9A2wKrKfo6vneVAussMAHNns/RhF0G/M
	 yQdvWLyUpPRmrlCfCTV30PpmOTmQetqynZ84rYSEwJGK2kL89j6BcN5+lY4jf2n8JtaZ4
	 iFJzg1d85ZjuYZbM+QbXzNe8opeHhXGlY8BMVFIqNyzNxHIw7mZlzkz66X9tdfXdI1boB
	 CIKXDRZj4mO06OgxO6YWufNfcefL9iCrakYDRzrpSeXvi9OKIFMkr2MDtFK5nHA1TkUwM
	 MK119dd3LCRqM3zGwVmicfEq7GojrGFor5Qp/tg0DVCXErgoanMryTXfabt7UUgBE8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796855121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=O/H8BzLCy+SiBTu1LmIUsUIqSeOXeRYAPRUFY9s2S34=;
	b=JOIW4xKCtN2TDaex8O5RWMZVXz6qA4VHzeY9IRMOD5McDpW8Z3ztYV8Fqx5I4+/wt0XK
	 IjzxQT1DhnbfuHId6OxssD11Far76P3PW9NpZdXudQY4AaN1OEuCoONg8psj0gJ+1qUKp
	 1/hNS8RpGAGW9sij8L9pbtJtZqIWRC6Z5hDp6rYCltJNrl8cexKgPVs1oIw3uVE2Gi55v
	 PSeN6VLx3jbJGm9hANzuHbsclwVryRCFcJkc5B7yZ9Unef/+WhTypZAXKDNtli3yimJBd
	 L1WaNjcRRn5+hMUAlS2u7+0O0CMucddO5ra3qDXvbsw2EgyLIh17pGfM2YqYWcQ/ILQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AfrPJZnl;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0180F606A31D
	for <linux-serial@vger.kernel.org>; Wed,  9 Dec 2026 22:25:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0180F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AfrPJZnl
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-387486ad5abso2915306eec.0
        for <linux-serial@vger.kernel.org>; Wed, 09 Dec 2026 14:25:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796855120; x=1797459920; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=O/H8BzLCy+SiBTu1LmIUsUIqSeOXeRYAPRUFY9s2S34=;
        b=AfrPJZnlpQe4rVkKY4uT1ZSENdfImma907I4mNXmPC9RI9r9kl2718GXxBnAi6g+Bg
         cdoJSPvrkAKMwsWSL877Ixcp1tvF3X7H4+lZCbSd5BDbgPbpjW9HQV87hUr/gsq9DDqm
         7r3ECs4lq0rb1CWHbJq1faAxoUw+dwLg92rcb3Jsc5F6foGWHCjlpokU8Wy4Y2pHVGF7
         jSn87FPx46hL0fGEXsaM3041d+sasJ13E4tJyBd6cXZXHGpBlPpZNqCNWYLdpnDg6yvs
         Tqj+qdQbC9LjOoA0c86y+leOIdG03Q7QOHr38dA/THuAJ+4ZFWT90jANeGZygr6LPmkp
         l+Kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855120; x=1797459920;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O/H8BzLCy+SiBTu1LmIUsUIqSeOXeRYAPRUFY9s2S34=;
        b=FqNgPiVO1WGLX/6AuUj3ImvNjzC6dH19nm833iX8cMESrT/z5FsdeknjRxJigpnn8v
         cA5HO4LZ2rwyxMxL1irBDMRb3mJpeL+0xEVRWnXHQhk2hQ6JIiXxgWQM6Xktr1je98WH
         +TKPufaSb9Kmd4CsN3RrYa6fKKvMrxYD36x/095g2/t7Ok0RqXeQS/T8dQ0LS6841Zs1
         m0LWXGhUtaW4tmACYQI8nPgD/Sy9q9q0kThWJwt6Tlx7/J0fSokoFa7ZAZT+mtSyJm2V
         GHZGLr7xy+7TBXW4CaS+LtcBlqg8xOFCLkwtA5zX/5qjA+VFtgWz3dLYhomKePjfp9aH
         sClg==
X-Gm-Message-State: AB4q+uH9TFUr/EuRFwopuvLRCIxKkWod3LMtPcVJOm7lMb5mmvlODWj3
	+ObcXfXGjXijWPwSsQqf/W0c2w9gxk2qsXi01clfg7HpyU/ZRHiorqKb29rYrg==
X-Gm-Gg: AZFdTZc9dF3bMnijcgSaJkEF9V8LRU7IUgBMNT1vRqMMJPEBV+EYyuh4ITi0Odz/mgP
	6nPlRaJdRIyoXl7lWR89JxtUCEpf0GUCIEvtNrUrgrK6N5RgZS2Oi/68iU/XLYUE6VfBXpY15RX
	gnXk+bpuqJnh3Zp5u84UJWTnFLdXPkDkN9L90u02+oq9880MIzTfF3xm1TgHPC52P2jFk63Z9uJ
	IobZq8C9AoPe2kUtgDGbT5RwPP/UYhUjnQoZXbu5UTGwf1U3ifYS1+B0A91+gGuSat6EkA2c9Pv
	PmMNsfmwzfym+08Vwmyar25KEVU7yH3x1ISqgAYE7czj2Cm1g8yNvbr53qcH8dmNrR22YUr9GL5
	xFMMk7nSMs+bo9R3cCgcUxA7/Vf1hAwQfs7FidVG0oNeIcz4uubuUHsfdhKQmWaNWieUASRBeFt
	iI+6SvDboGyOIBIToJ4YM5jRCWOTITJjvYdrT6xWYBSYdBHpw706Zqjgm0s+BPQiFLsmX/fcRak
	qpO1qSdms+oTuyFchuB8Nb36FgKS2YKvIsEWFKXSURfFG3aVTXu/QTxka2ZEiBOs1W/9Pim+YLb
	YU0hx+d80ddtGkYk2RhcdHhDZCuhnDm5Fx3VNeU3rfRY6Gl1/1KyAMf0v2j/1ulVvKNWOtpnkRk
	UA6jvph5AWPWSLy1aI3s3KBh5jOvrdavKeycQMog1SeeYWYwsJJJ1rRW+6Ffec2FN0ThVc24chJ
	UaMA==
X-Received: by 2002:a05:7300:f585:b0:386:e571:4bb4 with SMTP id 5a478bee46e88-389bc565bafmr3679938eec.13.1796855119778;
        Wed, 09 Dec 2026 14:25:19 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef98e94sm10702460eec.20.2026.12.09.14.25.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:25:19 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: linux-serial@vger.kernel.org
Cc: Vineet Gupta <vgupta@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	linux-snps-arc@lists.infradead.org (open list:SYNOPSYS ARC ARCHITECTURE),
	linux-kernel@vger.kernel.org (open list:TTY LAYER AND SERIAL DRIVERS)
Subject: [PATCH v2] serial: arc_uart: Use platform IRQ helper
Date: Wed,  9 Dec 2026 14:25:17 -0800
Message-ID: <20261209222517.14081-1-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Avoid calling irq_dispose_mapping() by letting the platform_device
machinery handle it. Also enable possibility of handling -EPROBE_DEFER
and other errors. Handle as early as possible to avoid doing unnecessary
work.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 v2: rebase
 drivers/tty/serial/arc_uart.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/tty/serial/arc_uart.c b/drivers/tty/serial/arc_uart.c
index 55526de22e4a..b25039c0267c 100644
--- a/drivers/tty/serial/arc_uart.c
+++ b/drivers/tty/serial/arc_uart.c
@@ -30,7 +30,6 @@
 #include <linux/tty_flip.h>
 #include <linux/serial_core.h>
 #include <linux/io.h>
-#include <linux/of_irq.h>
 #include <linux/of_address.h>
 
 /*************************************
@@ -571,13 +570,17 @@ static int arc_serial_probe(struct platform_device *pdev)
 	struct arc_uart_port *uart;
 	struct uart_port *port;
 	void __iomem *membase;
-	int dev_id, ret;
+	int dev_id, irq, ret;
 	u32 val;
 
 	/* no device tree device */
 	if (!np)
 		return -ENODEV;
 
+	irq = platform_get_irq(pdev, 0);
+	if (irq < 0)
+		return irq;
+
 	dev_id = of_alias_get_id(np, "serial");
 	if (dev_id < 0)
 		dev_id = 0;
@@ -609,7 +612,7 @@ static int arc_serial_probe(struct platform_device *pdev)
 	}
 	port->membase = membase;
 
-	port->irq = irq_of_parse_and_map(np, 0);
+	port->irq = irq;
 
 	port->dev = &pdev->dev;
 	port->iotype = UPIO_MEM;
-- 
2.56.1

