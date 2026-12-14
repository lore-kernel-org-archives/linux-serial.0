Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.236
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797217598;
	b=CMdbG3RLFAuAvlPS8in+o6WawH3gKWo0fMdlB/v+CJbNEXZFeNxVI7E4R6gyJrhz609m
	 9VbjP59LbggyzOA2SrqqQvcVvmwtyPfHA6wHBdyAzwstbvizw3xENDmwTHDTRLoCKjtVt
	 5v2++OPBam6yXAUCa1j8AvTS84kBq4rLeGHU741DraiPj0Z4llbmiaCr886mWYkVCeKkk
	 nd+YepATghPSbeepFDF7bKFrAEeFNaa+JNTpN7mX1vBjN7FvR7RZgpAsRkwgDDyMC1dZd
	 IIDqniH2AcFzHYJMrUjmJYroDVox7gFyw10pDE7IQ/fUwNwcC/A2Ra74c7nUqNENm4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797217598;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=XE6LNhghM6T+BV8x3WjCnkykgaof4DPg/X7hgpUVTzo=;
	b=aNBnL1haPizAlk9zoU1NGUZ/e52bcg+HMjEz6D9gFsRJ70PPk+7PqhwBOxbRbdnuzdhw
	 nkcAEj6VNPO4G4QNFtaMu9PUJv0ffnES3SMNUtXUQScbj587xKFsgHEH5Qcc68CrZpeSd
	 SMKOtLMj0kGdqDPt+0fEBtABB8OZCeGiJDvQ3ltd2FYadg7mqNYcph9CI9axYomdq/GCw
	 +ZOq9JmcS0ZB0axnFtiwBIoZ/k3X/IdIg/KHf+TGlBhbBAkMSxahw4V9Sml0nF+K96pgW
	 5SmzLHqqW+Bg9LV6KLzoFrbMuGCbuGo39lIkNRKuEz1od+327ZzpiVqQs66pBT4/yGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=PgtAUn4U;
	arc=none smtp.remote-ip=203.205.221.236
Received: from out203-205-221-236.mail.qq.com (out203-205-221-236.mail.qq.com [203.205.221.236])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16F05606A31D;
	Mon, 14 Dec 2026 03:06:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16F05606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=PgtAUn4U
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797217591;
	bh=XE6LNhghM6T+BV8x3WjCnkykgaof4DPg/X7hgpUVTzo=;
	h=From:To:Cc:Subject:Date;
	b=PgtAUn4U0KglRt3fH0q2Q4c+2W5BrhPAHEeS72EPpfzbWAM182tQ9bRRwN7izb2iM
	 QOytRh+o53q2fc6YpahQ/qgF9GO2FCdGNBwWAZ6Mz9Kyyo1KlFcZS/nCNHAHOU0VFP
	 4eXPPIBqOk/7KsqynyWlP01+VSzu9J/bZivzwDHw=
Received: from inspur.tailcf5bc0.ts.net ([58.206.232.74])
	by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
	id 19C842DF; Mon, 14 Dec 2026 11:06:28 +0800
X-QQ-mid: xmsmtpt1797217588tdgr80rwd
Message-ID: <tencent_70081D455165EC179E8BB8BE9F2A48353007@qq.com>
X-QQ-XMAILINFO: OV65e10zTgieDCXFmFyGDa8EH78rWpiaqJ/iBF0qIt/7FwiiTjEED/idshmR9N
	 gTd05yCoqbA1DXUrBcR9Bq85nSUzbjdVwl0Y/rKcIe/FFzYfppCCp8ep6Fn4mLBISBsqTrV4NpCD
	 2hbzD9TjOjSnCzavHQ/3OLC15hlTQk1SgolAAD0jloRDzhawlPabTCMyXbJNO20X0WY7CE2ZZP44
	 Ghr0E2DjlBKIeyhYWBva0q6MIcEv4pcp8q+2y2GJfnp80lx6k1cvdZOkCrSBkfyzEJ8Sx0ABPdd9
	 Y0/p0plpbxh3gDnjHYZd25L5sPeRkwVa50ZzW7ezfmGLcmtIvnMtMoT+G/9jUZvTSTolKcmUbxLZ
	 tlkUWEZ0PmYybOwtTGpLmldsM4z66wKNerZSiZq1pSl5b5jBwITdRi13cb7g13zP/IpMB18OtzHQ
	 5woCuvPP2OT/DPs9VjJa5Lwl1inCemM3vBVifaHWDaIhSuaaCLZxMjhtoQ4FEA3atZGo2pvs4TDH
	 YtYzqGx3hnli0BfOwe7aKVBI+X4qbaklWkbEB199+rGglU9MDrxALimskpyKbuxS/z6UWyqCqu0N
	 gV+KlXshBC89yH3imNmpPY9dGMGvB+dtcQj0BxKdSKMbkgLn/dmdznfgW6eDOjxtkrWSPBARG4lV
	 ABRdpB1+pjTnYV0AXkeAk/D7Mo0BsUqXZ39xCjBqdBUHHHq3aA4KOWGKd4tXWP/yz8IXYiPo9LGh
	 YYC9035KsxLJDz3T1QAHlpr7SGhDHaeJZeDVCJzV/PPJD2yPstTujpD6MTusccqHrzUoWEb8emzY
	 a2UiuZdd4919eS0qgZe886Dlk6gBiTjHcRO2rgWkasJ92LnuDNwFAsu6QAjPtFErvLZJzMXw5Q4Z
	 abLrNaLswutvod9fAV8DgD1Z483lAeMQX3wBuMfEQ43VpLqsmLBCeDEXfUPoDWD/gtKDYYZOeVUF
	 GRYpfYUFW0eNnrJxWYw9AIvdbSusFSbwfGW3/QIESWQOVV7oEUricnYXcsEHeYcKMX7vl8Pgtjwp
	 uqFy3pXce0qDidvhCcEMjypsDek280cYWWbGiniYRFMPLFPtwTNfHm6uSJ1avCU9ilFL9zAw==
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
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
Subject: [PATCH] serial: 8250_bcm7271: release DMA IRQ before freeing buffers
Date: Mon, 14 Dec 2026 03:06:18 +0000
X-OQ-MSGID: <20261214030618.1275035-1-chenglingfei@foxmail.com>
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

Save the DMA IRQ number at probe time and call devm_free_irq() before
brcmuart_free_bufs(). This unregisters the handler and waits for any
in-flight invocation to finish.

Fixes: 41a469482de2 ("serial: 8250: Add new 8250-core based Broadcom STB driver")
Cc: stable@vger.kernel.org
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Lingfei Cheng <chenglingfei@foxmail.com>
---

Tested on Linux 7.4-rc6 (292ac9b693fa) with KASAN and a synthetic UART
in QEMU using separate port and DMA IRQs. A kretprobe extended the window
after dma_free_attrs() by 2000 ms during unbind. With an RX-ready DMA
IRQ injected via hard irq_work, KASAN reported a page-level use-after-free
in all three unpatched runs, without allocation or free stacks. Neither
the patched run with the same injection nor a forced probe failure test
produced a KASAN report.

A reproducer is available privately on request.

 drivers/tty/serial/8250/8250_bcm7271.c |    4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/tty/serial/8250/8250_bcm7271.c b/drivers/tty/serial/8250/8250_bcm7271.c
--- a/drivers/tty/serial/8250/8250_bcm7271.c
+++ b/drivers/tty/serial/8250/8250_bcm7271.c
@@ -209,8 +209,9 @@ struct brcmuart_priv {
 	unsigned long	default_mux_rate;
 	u32		real_rates[ARRAY_SIZE(brcmstb_rate_table)];
 	const u32	*rate_table;
 	ktime_t		char_wait;
 	struct uart_8250_port *uport;
+	int		dma_irq;
 	struct hrtimer	hrt;
 	bool		shutdown;
 	bool		dma_enabled;
@@ -1092,7 +1093,8 @@ static int brcmuart_probe(struct platform_device *pdev)
 		if (dma_irq < 0) {
 			ret = dev_err_probe(dev, dma_irq, "no IRQ resource info\n");
 			goto err1;
 		}
+		priv->dma_irq = dma_irq;
 		ret = devm_request_irq(dev, dma_irq, brcmuart_isr,
 				IRQF_SHARED, "uart DMA irq", &priv->uport->port);
 		if (ret)
@@ -1118,6 +1120,8 @@ static void brcmuart_remove(struct platform_device *pdev)
 
 	debugfs_remove_recursive(priv->debugfs_dir);
 	serial8250_unregister_port(priv->uport);
+	if (priv->dma_enabled)
+		devm_free_irq(&pdev->dev, priv->dma_irq, &priv->uport->port);
 	hrtimer_cancel(&priv->hrt);
 	brcmuart_free_bufs(&pdev->dev, priv);
 	if (priv->dma_enabled)

