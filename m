Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796664412;
	b=g+uWm4+abKbHyfHEyTCG6T9ONit4+3vuAeGPUbDf/RzWbukd5sQJ6QJJUVYpM6G56dmo
	 /ppT3T2KsdQ7cktQ5GU/PFjehVdauwu65xK0jnbb+u4gJEwpzctbsCUb+/X2sdqvgjZKd
	 yBRIJtTFPm8qG6Ac8NvCWXk5wr5sb5GBiYKPVryEtm+DQRJoInLQhNWpxD1WmOy9rpSlt
	 HfhITVU7sdI6h3asOlt8a9dKe4zTPqrRi/zCr05DfckphmEMeW5Xq4yrBDfMC9cHi6FfQ
	 1ddGJxm1dbW2UrTjhfgay78uadnrgwpncdZuxUvKhSAJO119J63XjN7c6K/VJ3xNtJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664412;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YzhbIoyoVZC8TpRnz+JTh3C2g+pu4XMWdTQQcyR4Og4=;
	b=hRQY5igj9gPdgDk5MO/nfnCayMr5fV4+Od/sH6/fWS+2pjsunopKlk9s6EjWfH5BttJB
	 TwLrvvNGtwiRdIEZ0nemFO+vkZ5Hdx8w72tHt9/4tWmzaCgSAuY56a4iHzwWqgRpryF8s
	 hA1dSd2/ivBGWyzlImjex4hGELTy88DqApMPV9HHWBJxoFIsO9WjABh/l3d94PKmgj2TL
	 94oHWRva8Kz5fuwjuYjCGTDfC5TuQXS35//hY6UTAq0gCpy/CcmEVxe07BzxHK/364Qg9
	 SnDx3Q21W629vmE73CzFnrnx9yBcHVlngdjn2gWUycRgtRx7XfHJueVVkHTwhwuKyhw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oFOthnlj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71396606A332;
	Mon,  7 Dec 2026 17:26:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oFOthnlj
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796664412;
	b=ePSZ1TQDLgzvek07QGeMHV3ynEf5cTERXXMTqrDN+KKy8y8PlVBLGcK+wfNbvgAc3OPp
	 SQgI8EERazDNCgbDX8IFFK8B6pM2w1NVBGbZly4V6Ja1nmAlbR82Axl73CIRrvC/E6Y7g
	 SwnXrU196V1DYQkXzahzRGjd8AxatDBVZPIdVbLfTltdKRvGImp2Tl5va5vl7xN/5yOnw
	 9XLvjwVoBBS7Cw9J1hDI+f02n9XT3ESVj6PSuFLYvZ4K1S6sa6Ml/3mAQWAI7MJGicn5F
	 m9JBV351CaDFl9KykyOI9xeswI+UFc2yYoFSK/fod63nRvBevGH8wRWTjFA1iRZ/0zA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796664412;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YzhbIoyoVZC8TpRnz+JTh3C2g+pu4XMWdTQQcyR4Og4=;
	b=wLSJ88594RHxCFfTfqoVnuOTJDGQWCzX632u8WB9BilGCUNE/FNsLNeWvgTS1agSevPS
	 NhB4xeC8QbIevj2VakPo1wBC99haR0WPjp1X++F2V5JIn0bchHFcq7a1fUsoW96wo5+0x
	 +MynmzHOC+3nYYF/zFEF8h7Jf/SSEE/m6AG7/PBK8nBEbLXoFdNg01w4T7T74DIlXr6mt
	 pJIJ2jaG7nck/VR4vG4hfFDxEoU9TWtOdRzbTWimJr7JnwfBaQfQ/wSBh1ydz8vkZvh9L
	 9SkJibO1GJ3O+/5I0rN0QHVrhe7suH2yaxONKks1xvWx7yG0V2hBD4ASoik0GV+q66A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3FE481F00A06;
	Mon,  7 Dec 2026 17:26:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796664412;
	bh=YzhbIoyoVZC8TpRnz+JTh3C2g+pu4XMWdTQQcyR4Og4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=oFOthnljMR83+t9Qdbr2Pg/xX12e++X7E50sfAd4YiyBLXyUDEAXnJp8eWkUMlL7a
	 iWiU21QUTeX+xneSxTLYeW06xvZgy0IroeK2w4gdTw5TIhO454yUBN9HsUtpoz7EaX
	 07u0DjhszDPvdlIOQht2dksqTrjtbMazJgnrshEGg5j6ipzLotwMGAflJEWCgagXht
	 fNarWUx0q9p/u6wK/03jNKVXxkxOCRUVGHaj7Yn9AjEdtShzMZAavzIDEV44YF2JjE
	 FPYjVpU97bKIa5OsH5BjKQIFtH85rxMAqoNhKB4R8hm2KtX9sbuv8XI4bJpAoTQGpI
	 DG3HEJgicCuwg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BE76C50E5C;
	Mon,  7 Dec 2026 17:26:50 +0000 (UTC)
From: Austin Schlegel via B4 Relay <devnull+schlegelas.outlook.com@kernel.org>
Date: Mon, 07 Dec 2026 12:25:43 -0500
Subject: [PATCH v4 3/3] serial: tegra: ignore stale DMA completion
 callbacks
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
Message-Id: <20261207-serial-tegra-dma-uaf-v4-3-4fdb99d96117@outlook.com>
References: <20261207-serial-tegra-dma-uaf-v4-0-4fdb99d96117@outlook.com>
In-Reply-To: <20261207-serial-tegra-dma-uaf-v4-0-4fdb99d96117@outlook.com>
To: Laxman Dewangan <ldewangan@nvidia.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 Thierry Reding <thierry.reding@kernel.org>, 
 Jonathan Hunter <jonathanh@nvidia.com>, Alan Cox <alan@linux.intel.com>, 
 Stephen Warren <swarren@nvidia.com>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-tegra@vger.kernel.org, Austin Schlegel <austin.schlegel@arthrex.com>, 
 Austin Schlegel <schlegelas@outlook.com>, stable@vger.kernel.org, 
 Karl Mehltretter <kmehltretter@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796664409; l=5517;
 i=schlegelas@outlook.com; s=20261001; h=from:subject:message-id;
 bh=nldNVWeNggwk/Q7EKaHT1tnzrdRg0AUHkIXPr0Zk4Go=;
 b=RcoA/BQGGKgBDRWPk4tVSx2LvdMR7gFvWhC5oNTlT5Ls0nAyDPXDuV9LZxshiDFrPGDljdpXh
 DPFYPwLtrFPAEZToxkJyYqlgr5xF0R4Jyiladp1FCCGkXArATE438Tz
X-Developer-Key: i=schlegelas@outlook.com; a=ed25519;
 pk=ddgmH7VQaSWderjJFy4hDyq+P7hdHupPxQvwnGRBzCs=
X-Endpoint-Received: by B4 Relay for schlegelas@outlook.com/20261001 with
 auth_id=1098
X-Original-From: Austin Schlegel <schlegelas@outlook.com>
Reply-To: schlegelas@outlook.com
Content-Transfer-Encoding: 7bit

From: Austin Schlegel <schlegelas@outlook.com>

The TX and RX DMA completion callbacks run from the DMA engine's
tasklet. tegra_uart_stop_tx(), tegra_uart_flush_buffer() and
tegra_uart_terminate_rx_dma() can stop the same transfer under the port
lock, and dmaengine_terminate_all() does not wait for a callback that
is already running. A callback can therefore be waiting on the port
lock for a transfer that the driver has already stopped and accounted
for.

tegra_uart_tx_dma_complete() reads the DMA status and acks the
descriptor before it takes the port lock, then advances the xmit FIFO
by the whole transfer and starts the next one unconditionally. If
tegra_uart_stop_tx() got there first, the bytes it already accounted
for are advanced a second time, skipping data that was never sent.
After tegra_uart_flush_buffer() the FIFO is empty and the advance runs
past it. If a new transfer was started in between, the stale callback
reads the new transfer's cookie, acks its descriptor and clears
tx_in_progress while that transfer is still running.

tegra_uart_rx_dma_complete() has the same problem: after
tegra_uart_terminate_rx_dma() has pushed the received data and cleared
rx_dma_active, the callback pushes the whole buffer again and restarts
RX DMA, even if RX has been stopped.

Take the port lock before looking at the transfer in the TX callback,
and in both callbacks return early unless the transfer is still the
driver's current one: tx_in_progress is still TEGRA_UART_TX_DMA and the
cookie is complete for TX, rx_dma_active is still set for RX. The stop
paths clear these flags under the port lock, and a transfer started
after them is normally still in progress, so the existing
DMA_IN_PROGRESS check in the RX callback and the new DMA_COMPLETE check
in the TX callback skip it. If it has already completed, the stale
callback handles it, and its own callback then finds it is no longer
current.

Found by Sashiko automated review (see Link below). Not reproduced on
hardware. Tested together with the rest of the series on Tegra234
(Jetson AGX Orin) with a UART loopback test that also stops and flushes
TX while DMA is running: no KFENCE reports and no data mismatches in a
10-minute run with kfence.sample_interval=1.

Fixes: e9ea096dd225 ("serial: tegra: add serial driver")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/all/sashiko-outbox-172211@kernel.org/
Assisted-by: LLM
Tested-by: Karl Mehltretter <kmehltretter@gmail.com>
Signed-off-by: Austin Schlegel <schlegelas@outlook.com>
---
v4:
 - No code changes.
 - Added Tested-by from Karl Mehltretter (Tegra210, APB DMA).

v3:
 - New patch, addressing the Sashiko review of v2:
   https://sashiko.dev/#/patchset/20261014-serial-tegra-dma-uaf-v2-0-b142b31b67e3@outlook.com?part=1
---
 drivers/tty/serial/serial-tegra.c | 43 +++++++++++++++++++++++++++++++++++++--
 1 file changed, 41 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/serial-tegra.c b/drivers/tty/serial/serial-tegra.c
index c179a09b8fe2..6e1a67d83e0e 100644
--- a/drivers/tty/serial/serial-tegra.c
+++ b/drivers/tty/serial/serial-tegra.c
@@ -532,16 +532,39 @@ static void tegra_uart_tx_dma_complete(void *args)
 	struct dma_tx_state state;
 	unsigned long flags;
 	unsigned int count;
+	enum dma_status status;
+
+	uart_port_lock_irqsave(&tup->uport, &flags);
+
+	/*
+	 * dmaengine_terminate_all() does not wait for a callback that is
+	 * already running. If tegra_uart_stop_tx() or
+	 * tegra_uart_flush_buffer() stopped this transfer while we were
+	 * waiting for the port lock, they have already handled it and
+	 * cleared tx_in_progress, so there is nothing left to do.
+	 */
+	if (tup->tx_in_progress != TEGRA_UART_TX_DMA)
+		goto out;
+
+	/*
+	 * A new transfer may have been started after this one was stopped.
+	 * Its cookie is normally still in progress, so leave it to its own
+	 * callback. If it has already completed, handling it here is fine:
+	 * its own callback will then find it is no longer current.
+	 */
+	status = dmaengine_tx_status(tup->tx_dma_chan, tup->tx_cookie, &state);
+	if (status != DMA_COMPLETE)
+		goto out;
 
-	dmaengine_tx_status(tup->tx_dma_chan, tup->tx_cookie, &state);
 	count = tup->tx_bytes_requested - state.residue;
 	async_tx_ack(tup->tx_dma_desc);
-	uart_port_lock_irqsave(&tup->uport, &flags);
 	uart_xmit_advance(&tup->uport, count);
 	tup->tx_in_progress = 0;
 	if (kfifo_len(&tport->xmit_fifo) < WAKEUP_CHARS)
 		uart_write_wakeup(&tup->uport);
 	tegra_uart_start_next_tx(tup);
+
+out:
 	uart_port_unlock_irqrestore(&tup->uport, flags);
 }
 
@@ -748,6 +771,22 @@ static void tegra_uart_rx_dma_complete(void *args)
 
 	uart_port_lock_irqsave(u, &flags);
 
+	/*
+	 * dmaengine_terminate_all() does not wait for a callback that is
+	 * already running. If tegra_uart_terminate_rx_dma() stopped this
+	 * transfer while we were waiting for the port lock, it has already
+	 * pushed the received data and cleared rx_dma_active, so there is
+	 * nothing left to do.
+	 */
+	if (!tup->rx_dma_active)
+		goto done;
+
+	/*
+	 * A new transfer may have been started after this one was stopped.
+	 * Its cookie is normally still in progress, so leave it to its own
+	 * callback. If it has already completed, handling it here is fine:
+	 * its own callback will then find it is no longer current.
+	 */
 	status = dmaengine_tx_status(tup->rx_dma_chan, tup->rx_cookie, &state);
 
 	if (status == DMA_IN_PROGRESS) {

-- 
2.53.0


