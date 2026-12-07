Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662808;
	b=hy28QPPUNStZ3pdiwbSVOlYMBKPfHj4twVS/l4FulqcCPvc3JUV8Hs+nyBhAdUqArrrw
	 j+ByDhlI8aRinhU9mcOgMETnFlXXzxRMEuYEEW22wCgIw2Uzp3NGGehjf5cbIJJo+o8q2
	 T7WVZ9X62vBl/zCeByv531+13BpXF5Oj6b+PD+bmw+PXC1nJOfE7pxNogFz1gwWVYbcYd
	 EGXKRFQU2tKhmfz3q9wGw0XnnQ3XaBQIgRwyHH5MCG7BP+UFbLDOQJT08QgahGQ6XrF/y
	 q30OWlCle0XP5ng0S6XCrgeveq/VY8RCdWsVv/J/7HiJ35aqeBafBNVOkhdqbx4X1FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662808;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=0EDJPI0MGtoE6vBTxs+7BSfxG5vSp6ZP5T0kXirzPqA=;
	b=S1SH4YDhU26co7bz0k5x3/JNdJzeacv9oVgxsmRvvdFTaPEHG1guuDLEF8t0e2vsXeJU
	 NWifgzWKv3ajnC5FDIsw12uMDhJrvchDFe7okI/Bh1Tanp033bGw5PlQiMe2SOcJ/O8WY
	 xQoFwvn2hoa6/FuZGn6D/AmTPWYCkxS5V9u7k5ftM3hwDQfaYSGZoo6pt0WGr2Ojwoxep
	 QeI/vxrqWoEaWrvtnfR7DxFmBg7SNo2C2IFBi/sS57Jt7KqIH2R0hiihGqQede1BM9vNa
	 3tkrc3rMeb9GmzwAyCZ1U5eBsO8E1jiolRrc22Y1TCOUvoIt1WLdunr4Mda2AeFtKWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cWOfFJFL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3690E606A324;
	Mon,  7 Dec 2026 17:00:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cWOfFJFL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A15C41F00A07;
	Mon,  7 Dec 2026 17:00:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796662807;
	bh=0EDJPI0MGtoE6vBTxs+7BSfxG5vSp6ZP5T0kXirzPqA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cWOfFJFLOQuT/+gCtQNVw1kz4CqGD/wHEst23dwA7Yol1YgTch4nlri3wqt2Nfx2k
	 gcmwNYZO37rOq77qFlfUzCRVzpr9p7eUZYWrIPewW0fiorkB9SdZrMyfs6ULimdmS7
	 nH1rkH3oXJGEmSROH800CIkHog8v0SbA4O27mwUnTMgMWwuEL1kvhZt/2UTy2NSod/
	 uTHD4RAZ8gx0n7GHmXZFg4sfcAbjAmnJLI7jSqurRB9NczdFpLvF5laAnwgOSYrQgL
	 TdxxR61GnPyr3Y6O3iFxUIWQ3KhZGtglqENKuweIUQfF7AVwt6+MXd/n29TRGvSKIG
	 4ZLGDg6FgU0Ug==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Michael Walle <michael@walle.cc>,
	linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH 07/10] serial: fsl_lpuart: Clear DMA channel pointers in lpuart_dma_shutdown()
Date: Mon,  7 Dec 2026 16:58:24 +0000
Message-ID: <20261207165913.619240-8-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261207165913.619240-1-lee@kernel.org>
References: <20261207165913.619240-1-lee@kernel.org>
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

lpuart_dma_shutdown() releases sport->dma_tx_chan and
sport->dma_rx_chan via dma_release_channel() without clearing the
pointers.  A subsequent lpuart_remove() or second shutdown sees non-NULL
pointers and calls dma_release_channel() a second time on already
released channels.

Set sport->dma_tx_chan and sport->dma_rx_chan to NULL after releasing
them.

Fixes: 159381df1442 ("tty: serial: fsl_lpuart: fix DMA operation when using IOMMU")
Closes: https://sashiko.dev/#/bug/linux-4b237987-ed3a-4504-92ea-6f92bae6e727
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/tty/serial/fsl_lpuart.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/fsl_lpuart.c b/drivers/tty/serial/fsl_lpuart.c
index cd2575a3aef7..cc02ec507386 100644
--- a/drivers/tty/serial/fsl_lpuart.c
+++ b/drivers/tty/serial/fsl_lpuart.c
@@ -1934,10 +1934,14 @@ static void lpuart_dma_shutdown(struct lpuart_port *sport)
 		sport->lpuart_dma_tx_use = false;
 	}
 
-	if (sport->dma_tx_chan)
+	if (sport->dma_tx_chan) {
 		dma_release_channel(sport->dma_tx_chan);
-	if (sport->dma_rx_chan)
+		sport->dma_tx_chan = NULL;
+	}
+	if (sport->dma_rx_chan) {
 		dma_release_channel(sport->dma_rx_chan);
+		sport->dma_rx_chan = NULL;
+	}
 }
 
 static void lpuart_shutdown(struct uart_port *port)
-- 
2.56.1.915.g69d5ec7298-goog

