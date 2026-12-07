Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796664412;
	b=o4qrkNFLy570UaNeBSrmeGT5ccFUTAWmHTrsm/VY6rBus30769x0/b/+gHrdiTLJrHU/
	 1fswF+qbwpW4XlOscTHqYZtn/5msctlV5o/GvuJI267pWDYZRqWvnKEj3gAe+3r9Vq3eM
	 cOcieaqkKRM/XGeru2tMrSum6kRAB5Yz1TomnfwQZqAqDFgEAIY8Z9fpvZUY7nE7FHTIe
	 pd1uehrGuH6SeJXRh4Kz0aRF1ZsPpEd8wPR9iisQNfOw0in2E6xvfyYWegoIpdwCF9fkH
	 hMzgZzoeKuup62XuCUpc7O5KELW38bmqW6gIJfVQAU9Q6yNm08xhEwBZiKzCJcBrf0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664412;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=q9GqAgbEniq8l6nAf12VtK7yTKh3JnRpUpLoPKBcbWQ=;
	b=kL5isQ4pqX59riErEKefNgeGMJMmy9om8SZeOMFv2vI8k3LePCZcFbI324FYIJcdPHZm
	 n1EOdVBT5bl9SGcaRR20OPY1Jp0yD4U6ZSJZQdxr1C+uCgD/G6Nq92zM3sDFFQvVUdy/N
	 SLU14s3+oa2NbjiBcTK9vGk+NVK6+7tsSAmLlTnwp7u8CcjmDmmMU4+sRiYIenhab2mm5
	 5PrTHUZdrHOI3q9kbHC3vhThAYuhMKl4pumXZo6tolwW9vqaWM1FTbKW86Z9pQHBgcF4g
	 ralAP1i7ofjVk9h5HHjhoEgLeCyrcdPQvotNduGUSnj16vhPoGtVr7rTdU80YG7LOAg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CQyxHfMd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 712F5606A330;
	Mon,  7 Dec 2026 17:26:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CQyxHfMd
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796664411;
	b=Nbuz0FRyjFhB/W03scFUwTxqvsbKWwAso6fIOThlX03fX+c5AUyLwVBsoPoPfABkE7uF
	 EVNyoWeCxeXtd77OINWoiTRHwHuefzSW1LWe7MoVPv88x65Wpu6bGwQa2MMLf2XRu1JVS
	 pJbF79A0WGhxlMjq6fd6H/cCo7HqmU8V2XeW6pbds3e57A8dVm8SX7rdY+EJf/i0C8pSS
	 05whRjk5ox50W+DGJBdSDj7eY0vE0iWodBQFKs6PttmnQ8pFjLewaDdl/OwXvZB1iZgBH
	 q/MyJPhq/e5R52To9ZNFN2kvHB8lOTMKYh62cwP6FW4aQGFYnfi2ZCuwTON1i4Cl9Eg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796664411;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=q9GqAgbEniq8l6nAf12VtK7yTKh3JnRpUpLoPKBcbWQ=;
	b=SbEbn1jncxQeDi8iMSASTKcYTDB9jViJHKKuqYu9kV7pabrZ5rpP/LiCj+/Ac9TvRY5y
	 tmucbqjq+VSC8/phc8cs52tB6nPO2al4SjLFnQOt8EaKTFD88fMDwjeNwicBViKWr0pCJ
	 qLO+eDZ7ChX3KNGX9MqS3ZDr1yiWom8PtMnEIZ/F6EsE55vqyDW3CSLJ3Tdvdo+U/pp6T
	 sVaFs47IA7FbnCQm6/9ci0IG83y9v9gY8WL+/1WRT78Q3zt9oeCnt/g+yGxl0i8EOtBts
	 7J8q6xIA1+kAkqg042vwkhsDn1SyLArEHsIus9U1wdwiOk8P0k8zZP8+O9by9rddMWw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0F4211F00A04;
	Mon,  7 Dec 2026 17:26:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796664411;
	bh=q9GqAgbEniq8l6nAf12VtK7yTKh3JnRpUpLoPKBcbWQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=CQyxHfMdGNG+1quEIxex1J0w/ziFBrv0EeEEasQxVNweIsof4D3UCZ9PX5DAGEnCz
	 FE6Pcn/u/xJNGP9gJdlGE0NUBmaPkDJsK+n1zNpi4cON+gGIMBjTAZR/086E51GC6m
	 1DpalDmcn8A0RwmakO1JfJW6r+WlvAQ3aymUgiXwpsfSG/MhgBnaHKWwOM70K8/Lwv
	 hXh49QjOfVH7cP2LLEYEIv16DXAd9gs6IbMwNZqAp11D9tvs0K6/ux5RLc8Nc/w/11
	 wnAUrzKzW7qQbpgZ4/vmgUECfdqPgOmmA25GiZvwTmziWTRMvHO9WWC1xeJsZTdslD
	 JQ7t4O7hmR/fQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9226950E58;
	Mon,  7 Dec 2026 17:26:50 +0000 (UTC)
From: Austin Schlegel via B4 Relay <devnull+schlegelas.outlook.com@kernel.org>
Date: Mon, 07 Dec 2026 12:25:42 -0500
Subject: [PATCH v4 2/3] serial: tegra: fix TX DMA descriptor use-after-free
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
Message-Id: <20261207-serial-tegra-dma-uaf-v4-2-4fdb99d96117@outlook.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796664409; l=3894;
 i=schlegelas@outlook.com; s=20261001; h=from:subject:message-id;
 bh=OJBp6aGRbDJfH5MVZi/p9rJ8ec8IQFzrjjhnt49Ap4Q=;
 b=w2dG9MjLOH+aowfGQXQioqtQhwmSH4+N3oQUuISTfwmvRimPEunbkFLxAqyok+CsMAHuAXW5I
 a11PivQqbeyBFteHKXss0VOUcuPDEcj7WEueI594xX+2mQ8h+VRS8vm
X-Developer-Key: i=schlegelas@outlook.com; a=ed25519;
 pk=ddgmH7VQaSWderjJFy4hDyq+P7hdHupPxQvwnGRBzCs=
X-Endpoint-Received: by B4 Relay for schlegelas@outlook.com/20261001 with
 auth_id=1098
X-Original-From: Austin Schlegel <schlegelas@outlook.com>
Reply-To: schlegelas@outlook.com
Content-Transfer-Encoding: 7bit

From: Austin Schlegel <schlegelas@outlook.com>

tegra_uart_stop_tx() calls dmaengine_terminate_all() and then
async_tx_ack(tup->tx_dma_desc) on the descriptor that was just
terminated. With the GPC DMA driver, dmaengine_terminate_all() frees
the active descriptor immediately, so the ack call that follows
touches freed memory.

This is the same use-after-free pattern fixed for the RX path in
tegra_uart_terminate_rx_dma() ("serial: tegra: fix RX DMA descriptor
use-after-free"). dmaengine clients must not touch a descriptor once
dmaengine_terminate_all() has returned.

Move the ack before dmaengine_terminate_all(), while the descriptor
is still valid.

tegra_uart_flush_buffer() reaches the same freed descriptor by another
route. It terminates the TX channel but leaves tx_in_progress set to
TEGRA_UART_TX_DMA, so a later tegra_uart_stop_tx() still sees a DMA
transfer in flight and acks the descriptor that
dmaengine_terminate_all() freed. Ack the descriptor before terminating
there too, and clear tx_in_progress so that nothing touches it
afterwards. Only clear it for a DMA transfer: a PIO transfer still has
the THRI interrupt enabled and is finished by the ISR.

Acking before terminating keeps descriptors reusable on APB DMA, which
only recycles a descriptor once it has been acked.

Found by code inspection while fixing the analogous RX bug and through
Sashiko automated review (see Link below); not reproduced on hardware,
since triggering it requires stopping or flushing an in-flight TX DMA
transfer at the right moment.

The ordering has been wrong since the driver was added; it became a
use-after-free once serial-tegra could use the GPC DMA driver,
which frees descriptors on terminate.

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
 - Also fix tegra_uart_flush_buffer(), which terminated the TX channel
   without clearing tx_in_progress, so a later tegra_uart_stop_tx()
   acked the freed descriptor (reported by Sashiko review of v2
   https://lore.kernel.org/all/sashiko-outbox-172211@kernel.org/).
 - The tegra_uart_tx_dma_complete() race reported in the same review
   is fixed separately in new patch 3/3.

v2:
 - Reworded commit: Removed inaccurate flush example
 - Switched to personal email (v1 sent from austin.schlegel@arthrex.com)

v1: https://lore.kernel.org/all/20261001-tty-linus-v1-2-ecb8576c802d@arthrex.com/
---
 drivers/tty/serial/serial-tegra.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/serial-tegra.c b/drivers/tty/serial/serial-tegra.c
index a23a92cebe0d..c179a09b8fe2 100644
--- a/drivers/tty/serial/serial-tegra.c
+++ b/drivers/tty/serial/serial-tegra.c
@@ -639,9 +639,9 @@ static void tegra_uart_stop_tx(struct uart_port *u)
 
 	dmaengine_pause(tup->tx_dma_chan);
 	dmaengine_tx_status(tup->tx_dma_chan, tup->tx_cookie, &state);
+	async_tx_ack(tup->tx_dma_desc);
 	dmaengine_terminate_all(tup->tx_dma_chan);
 	count = tup->tx_bytes_requested - state.residue;
-	async_tx_ack(tup->tx_dma_desc);
 	uart_xmit_advance(&tup->uport, count);
 	tup->tx_in_progress = 0;
 }
@@ -1275,8 +1275,14 @@ static void tegra_uart_flush_buffer(struct uart_port *u)
 	struct tegra_uart_port *tup = to_tegra_uport(u);
 
 	tup->tx_bytes = 0;
-	if (tup->tx_dma_chan)
+	if (tup->tx_dma_chan) {
+		if (tup->tx_in_progress == TEGRA_UART_TX_DMA) {
+			async_tx_ack(tup->tx_dma_desc);
+			tup->tx_in_progress = 0;
+		}
+
 		dmaengine_terminate_all(tup->tx_dma_chan);
+	}
 }
 
 static void tegra_uart_shutdown(struct uart_port *u)

-- 
2.53.0


