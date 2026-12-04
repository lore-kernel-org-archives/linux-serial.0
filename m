Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796351682;
	b=aBNm64s7HR1xYChmqdtEIFEH4J0u2BVoX1HuS89ZPOLz5q0auaKlbRrpGB+tD7zHvPju
	 XJ8QXtGVhXKKHbYk0J+cZbOzfhqZ+UzCHDzRxE9S71JkHy1IvhCbz4dgkaOjLYe/KoARF
	 JPwHXVU3AqR6Ckg+BumAlL9BtI/DCTwQ2iwKoqieMps3czFjDSSRLvtDDfLGxqzeg3pTy
	 ZUl9CJNFivwY1N5aHM2VGi1qs1CDiJU3cNOSq9i3ficx+tk6hclxG7NDcQ+Yyfa+TeoBZ
	 oSofoETE41eO9fac9lwnZ1UeqlOvElJInpZXUneyy83B01R3G3hI4ofowFXcocTSQhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796351682;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=8MYADYXZe4MTAUUD/+ealXOHfRWfHY+liSMTa8NdSKY=;
	b=Efm22NErLOR4pTeLcgrfG8GXxAw8OcyBi2DLPK3++H9KsPjFdh3JhdgLuikjSLPbDuhM
	 14qyAv9xCSshweIUWBIBZn6je3bHqxcARjKlIjDd1UBthcSf2N5HSLRcPEdvLWYZqdfj4
	 M4UO4hqeBFaihjN+LvpbTKfCHdwwO08cUsz+gJdeT3nR1Ldk9CT7b1Vqt/OmSY7Yo8XAr
	 +zqAzw1fn4lsMBlYXQhzTY7OeYYeifaqVHy+5xSuoYe6+93E4bniPLIwwplxN32eOYbOW
	 TX4phfabnept/P7NzSfuFguxbAKW8U1P+DSUcxBKjMmvzsE/E7EoNzSTEpIY3XXD92A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=EAd9WH0j;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 710E8606A322;
	Fri,  4 Dec 2026 02:34:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 710E8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=EAd9WH0j
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=8M
	YADYXZe4MTAUUD/+ealXOHfRWfHY+liSMTa8NdSKY=; b=EAd9WH0jrbRYiWP6yV
	uVqSi93prjQ6Lo26TbyOv2+aIjp9TXvAmE03A2zJIt1YEZ89+Na+9gQu95ZFxlDx
	xc7X2R8uswZ65otO3tUVHyut7ECI9Om19+c+B6/w+T+PYI5xi4eCQPFWcSWqC2hp
	hKFsdUlaZ8s+K6joIKh1GtR/Y=
Received: from localhost.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgCHZqWrJhJrIH8BJw--.39172S2;
	Fri, 04 Dec 2026 10:34:20 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org,
	Pengpeng Hou <hppiscas@163.com>,
	Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>,
	dmaengine@vger.kernel.org
Subject: [PATCH] serial: pch_uart: allow DMA channel lookup with modular PCH DMA
Date: Fri,  4 Dec 2026 10:34:17 +0800
Message-ID: <179635165732.74470.15556338453226119146@163.com>
X-Mailer: git-send-email 2.50.1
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
X-CM-TRANSID:QCgvCgCHZqWrJhJrIH8BJw--.39172S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7CFWUZF13Cr48tFW8GF4xXrb_yoW8XF13pa
	93t3yqyr1DJFyftan2yFn8XFWrC3Z8Wa42grW8K3Wj9rWFvrnxKr1rK3yYyF9Y9r4xJr4F
	vrZYy3y3ZF40yaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pE1CJgUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7QwU3GsSJqwHNQAA3o

When PCH DMA is built as a module, pch_uart_verify_port() returns
-EOPNOTSUPP before attempting to acquire a DMA channel.

Test IS_ENABLED instead. This lets the driver look for channels when the
DMA provider is modular. DMA mode is still enabled only after channel
acquisition and RX buffer allocation succeed.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 3c6a483275f4 ("Serial: EG20T: add PCH_UART driver")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
The original patch was prepared with Gemini. Codex assisted with this
review and revision (Assisted-by: gpt 5).
Built pch_uart.o on x86-64 with GCC 11.4 and W=1
(CONFIG_SERIAL_PCH_UART=m, CONFIG_PCH_DMA=m). No runtime or hardware
test was performed.

 drivers/tty/serial/pch_uart.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/tty/serial/pch_uart.c b/drivers/tty/serial/pch_uart.c
index 9505d255f09c522ce30d95021f549907eb025284..b37d4bfc60f6f47ae571c23a02f48879e3742083 100644
--- a/drivers/tty/serial/pch_uart.c
+++ b/drivers/tty/serial/pch_uart.c
@@ -1418,7 +1418,7 @@ static int pch_uart_verify_port(struct uart_port *port,
 		priv->use_dma = 0;
 		serinfo->flags &= ~UPF_LOW_LATENCY;
 	} else {
-#ifndef CONFIG_PCH_DMA
+#if !IS_ENABLED(CONFIG_PCH_DMA)
 		dev_err(priv->port.dev, "%s : PCH DMA is not Loaded.\n",
 			__func__);
 		return -EOPNOTSUPP;

base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106

