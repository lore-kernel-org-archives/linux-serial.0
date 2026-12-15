Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797313719;
	b=w6nhMMf2qD0cTggsOfTM0XlnHByox9C5RZlYV+hUVGuv1c0VLF1qgT+A5Ul7p/66kL6i
	 q1PbjjgM1gKYlDDHjoxiJxIQ+H/y1JfWSlnLIGJ/38fLigYWIm0wqgLtV0Yig9foDpY12
	 /pg5rA1FvUWNPPTXQTHltX1wgr0oliIi2Kkymds/SR1oaT66BGyFlbrNTi4Dgycx4PKoh
	 TDyebyqVt+DsrASAfCAE1lQ1nuukrcQ4YMzxRJTxjFCgTOvnGFQASoeUNgRv9gejC1YPy
	 EhXuv1ca6bKPxJ0wSD9cJdRYrSL66Coj9jVFn7AUjCJWNw6/lc0m9d+pfTagDSQDv/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797313719;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gRqwH/b3DJ/PuxWGo0UN36z63tBfAq5TTbigbPhKf0c=;
	b=W7mB2wb7PoD/MqADRY1iNDxF1jQnWvVWRTiof+AcDXJG5LIGBzyzSUAFiT1tIdvj7Bwa
	 Pbg3aRLXR7ylAmpdfKMJmnuP10iYlbFbXfryKN5FZ1Vqd+vuGBJNee4daggR3JM666fEd
	 ZahBAhdJYhfCySqt/8vIVcEtZ+X10qIf34exk3PrlREImiHaDeWT5gwGa1dLB19UzRNvl
	 CmL9rYr7i5ilmyp0oE68TIQ20p1TXnCRShEgqeSU3lyCrwVB9iH9THAAUGbbcRZZOwmmQ
	 lJBU0wZWioKyfjLOERr600SsiPPGi2SyVP1PDC7nlzndQ747hfpPaeAbQpU37yLQsOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=YMeM01G0;
	arc=none smtp.remote-ip=43.163.128.52
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.52])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4BB3606A31D;
	Tue, 15 Dec 2026 05:48:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4BB3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=YMeM01G0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797313708;
	bh=gRqwH/b3DJ/PuxWGo0UN36z63tBfAq5TTbigbPhKf0c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YMeM01G0EBkaJrbyAMeRkk7reuGzjT5/1cuVwo6MqwA7/dwb4Nzn4/WOegWPzIDd5
	 Vz5vaB36jmV3fBWNPfp5gmwFPm1/ca3HnkvzOmMJZq6joe8oQSsgO2KGoSU1Of0Ff4
	 HMijwQX3Af54Smwba55qs7tT97bCUJjVLal5ubxg=
Received: from inspur.tailcf5bc0.ts.net ([58.206.232.74])
	by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
	id C19822D5; Tue, 15 Dec 2026 13:48:25 +0800
X-QQ-mid: xmsmtpt1797313705t7ofz3eni
Message-ID: <tencent_7BDF3FCF906E60EB3A78A24BD84A3C877108@qq.com>
X-QQ-XMAILINFO: NbgegmlEc3Juq7nKapzW0mzeXko0l2U+EqOrmd9q/bDCiQe2wrDtR45/xCXvx0
	 YAB2DjsST3YHMi3jYxNf2aTHfw5IZZ9C3QIcrle1lPTr1rdPmLOuAVNmaV67Ic9A2X61iRcJIZCZ
	 BxwnD+OBbuHGWNmaKSheM24YPrqaFzyTXbGAMNX30f4+z/KpJw76CJi6LAA3BX489sfdBn8jyaoX
	 qAgLYanIMdASicL3J3sLEyt6R0mQqIFJgJoOzdWmbBpnCv3B9/BwhzZCDVa7fu5p4NiyhRLib+Xm
	 TWVz9cGj+aAbYLnnpHK1/MtV8eZ19pPezsHP+2aiDMo4WOd+oNjl5CHujexQaE/b6pmCDxDXDUKq
	 SV1GI0jyMZsYoRavLes0ab2OJVDtxNpkC7D00jLrlrcs93/tSOaouIIkufs97QNvGz8xO2zH3KF6
	 mpoOMwiEqtVK/aIbJeS5nNeWMEn83o0dfSDfxLsUVNveLo/QVRG4COl+evziT6bwkZeU+cijpZkg
	 thOVb12o7blU7jZwcHILAkvHCquYsjU1CuZlfeDR8YB1TjnEcSCe/JTBC9BTnN5O6HgdfCekbu8w
	 tqIPuLFoKtOBpDwexCzvSYKFkGmSAlD+F8qouHBC2J89Tw2ZzEeGXG9ZRStzGr1q7ztN+sdY2BRB
	 uZR31pyL3pZccnZ++962N6MKlH8ANtza4h2GluoQorZzFPUgzb5pHQThjBfPace5m73uKL4Ej2KO
	 lrE2loCV4Zco8cfnqbCGI/8XPMikfUMhsHoi6KBk45Yo0aUcijZl8nx5Fhmxgb6+LajjQ6Q3hw9s
	 5k1M2lCwaXtR4omcUFJWyAh918GiTayqnfLV6Ztkku/N2l1K////AsHHY4QSBVF8clF05wMpzJ2p
	 orG7wbxCUjf8kXiAPu4jV4kYTGewXh1Zys/1VJN4j9A5FwB+33251PNbO1DCgn/1Ef6+bCgsfZbx
	 +PHvfA6IvIBJ/YCsFB+qz+HdM+D29jnt9S4EZFLeyPKDCvp0cESZBeOLnMjBiuzXalrcg5q9ee7P
	 1sEiiigvpxjQYDVA7IkJPmiXCKn/AQRUVJ0uRobXHAJ6nwP2jSRy4kj+QCaNHQITBAlbcOiMU9bT
	 jZjA8SKoESQWesjxYW4t/S6ri8z29M9T0qOs7S0ClQMzJZnCs=
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
From: Lingfei Cheng <chenglingfei@foxmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Al Cooper <alcooperx@gmail.com>
Cc: Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Lingfei Cheng <chenglingfei@foxmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] serial: 8250_bcm7271: release DMA IRQ before freeing buffers
Date: Tue, 15 Dec 2026 05:48:22 +0000
X-OQ-MSGID: <20261215054822.2352638-1-chenglingfei@foxmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-267728@kernel.org>
References: <sashiko-outbox-267728@kernel.org>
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

brcmuart_remove() frees the RX and TX DMA buffers while the DMA IRQ
handler is still registered. serial8250_unregister_port() releases the
port IRQ, but the driver requests the separate DMA IRQ with
devm_request_irq(), so devres releases it only after brcmuart_remove()
returns.

Port shutdown masks DMA interrupts, but brcmuart_isr() does not check
priv->shutdown. If it handles an RX completion after the buffers have
been freed, brcmuart_rx_buf_done_isr() can copy data from the freed RX
buffer into the tty flip buffer.

KASAN reported this use-after-free with a synthetic device.

  BUG: KASAN: use-after-free in __tty_insert_flip_string_flags+0x104/0x280
  Read of size 1792
  Call Trace:
   __tty_insert_flip_string_flags+0x104/0x280
   brcmuart_rx_buf_done_isr+0x1d5/0x440 [8250_bcm7271]
   brcmuart_isr+0x3d5/0x8c0 [8250_bcm7271]

The DMA IRQ handler can also run while serial8250_unregister_port()
tears down the port and reinitializes its lock. Its out-of-sequence RX
path can restart DMA after shutdown, leaving RX DMA active when
brcmuart_free_bufs() frees the buffers.

Use request_irq() for the named DMA IRQ, quiesce the DMA engine, and
release the IRQ with free_irq() before serial8250_unregister_port().
Make brcmuart_isr() ignore events after priv->shutdown. free_irq() waits
for any running handler to complete before port teardown and buffer
release.

Fixes: 41a469482de2 ("serial: 8250: Add new 8250-core based Broadcom STB driver")
Cc: stable@vger.kernel.org
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Lingfei Cheng <chenglingfei@foxmail.com>
---

Tested on Linux 7.4-rc6 (292ac9b693fa) with KASAN and a synthetic UART
in QEMU using separate port and DMA IRQs. A kretprobe extended the window
after dma_free_attrs() by 2000 ms during unbind. With an RX-ready DMA
IRQ injected via hard irq_work, the unmodified driver hit a page-level
use-after-free in all three runs.

A reproducer is available privately on request.

 drivers/tty/serial/8250/8250_bcm7271.c | 30 ++++++++++++++++++++++++++++--
 1 file changed, 28 insertions(+), 2 deletions(-)

Changes in v2:
- Quiesce DMA and free the DMA IRQ before serial8250_unregister_port(),
  as suggested by Sashiko.
- Replace devm_request_irq() with request_irq() and free_irq().
- Ignore DMA events after shutdown.

Link: https://lore.kernel.org/r/tencent_70081D455165EC179E8BB8BE9F2A48353007@qq.com

diff --git a/drivers/tty/serial/8250/8250_bcm7271.c b/drivers/tty/serial/8250/8250_bcm7271.c
index 65df87a..267ad60 100644
--- a/drivers/tty/serial/8250/8250_bcm7271.c
+++ b/drivers/tty/serial/8250/8250_bcm7271.c
@@ -211,6 +211,7 @@ struct brcmuart_priv {
 	const u32	*rate_table;
 	ktime_t		char_wait;
 	struct uart_8250_port *uport;
+	int		dma_irq;
 	struct hrtimer	hrt;
 	bool		shutdown;
 	bool		dma_enabled;
@@ -569,6 +570,11 @@ static irqreturn_t brcmuart_isr(int irq, void *dev_id)
 	/* Clear all interrupts */
 	udma_writel(priv, REGS_DMA_ISR, UDMA_INTR_CLEAR, interrupts);
 
+	if (priv->shutdown) {
+		uart_port_unlock_irqrestore(up, flags);
+		return IRQ_HANDLED;
+	}
+
 	rval = UDMA_IS_RX_INTERRUPT(interrupts);
 	if (rval)
 		brcmuart_rx_isr(up, rval);
@@ -949,6 +955,21 @@ static void brcmuart_init_debugfs(struct brcmuart_priv *priv,
 }
 
 
+static void brcmuart_quiesce_dma(struct brcmuart_priv *priv)
+{
+	struct uart_8250_port *up = priv->uport;
+	unsigned long flags;
+
+	uart_port_lock_irqsave(&up->port, &flags);
+	priv->shutdown = true;
+	stop_rx_dma(up);
+	stop_tx_dma(up);
+	udma_writel(priv, REGS_DMA_ISR, UDMA_INTR_MASK_SET,
+		    UDMA_RX_INTERRUPTS | UDMA_TX_INTERRUPTS);
+	udma_writel(priv, REGS_DMA_ISR, UDMA_INTR_CLEAR, 0xffffffff);
+	uart_port_unlock_irqrestore(&up->port, flags);
+}
+
 static int brcmuart_probe(struct platform_device *pdev)
 {
 	struct resource *regs;
@@ -1093,8 +1114,9 @@ static int brcmuart_probe(struct platform_device *pdev)
 			ret = dev_err_probe(dev, dma_irq, "no IRQ resource info\n");
 			goto err1;
 		}
-		ret = devm_request_irq(dev, dma_irq, brcmuart_isr,
-				IRQF_SHARED, "uart DMA irq", &priv->uport->port);
+		priv->dma_irq = dma_irq;
+		ret = request_irq(dma_irq, brcmuart_isr, IRQF_SHARED,
+				  "uart DMA irq", &priv->uport->port);
 		if (ret)
 			goto err1;
 	}
@@ -1117,6 +1139,10 @@ static void brcmuart_remove(struct platform_device *pdev)
 	struct brcmuart_priv *priv = platform_get_drvdata(pdev);
 
 	debugfs_remove_recursive(priv->debugfs_dir);
+	if (priv->dma_enabled) {
+		brcmuart_quiesce_dma(priv);
+		free_irq(priv->dma_irq, &priv->uport->port);
+	}
 	serial8250_unregister_port(priv->uport);
 	hrtimer_cancel(&priv->hrt);
 	brcmuart_free_bufs(&pdev->dev, priv);

