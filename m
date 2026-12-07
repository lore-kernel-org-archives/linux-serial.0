Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796664411;
	b=YOcPz8EOZEA6D/THaotTcXsrX+2jWbaoTn71uozBhBkW0RsnPRB3fOleaDRrjTy5EIWQ
	 uptfaihg3xFnXFQiSDt3c1dMgjcv1f/Yql/DXAvZNtemFZOCedzbfP5q35sGIXuM6F9+A
	 ry+WLIhycvYE/O8r2cVWvmdg+O971hwgybyJQMh5YLEANCMY2c4yCJDJRKw8RtKb0kYUm
	 x4Yf7QbE4m1GSjzzq4NjH2fLloNiGTCqazHki+CTXDoN3bbDYkT+gvZ3LPGis6jZMrFOt
	 x+L90kMhMr4H2S0AdqC5Jt1PgMAKZ36L4e0LGnL41h5tH6bPTgTf1x2y+KR8MFHKliQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664411;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=g8T7v8HRfPXhJv/WfZPvaNcrsqAxzZAaxEjWZVEX6AQ=;
	b=tqvmrA5M3dTJppjEG1IDG2WdaQ5/C5I6bHhG2XVZ/EexCbwhpCpuOADWoLYh6MpCtJpm
	 2xaKXgnlE2jExrTYd9ws8/+c/l6jU592O/M1UU0fvy8yKckDZ4rcJicQVFna9qV/zND1G
	 XjXcMQEc5YuVflbjvrngLqnMLdaxTHDmhqxOQ88w8XHi9o2S8Xsshzkpi2CrsMraXo8ho
	 dwE7FI9sgPONhPFd4FdBS8KImDnXLKT7epPLB3YO75b7oQWoVeI6vSk/qpx1t+rPfdIzV
	 JuJctwQRl9LfiXG9zOOqgAEKfx6n+huLu0J/4VL1RJ7UitptreX5b5c2ktWCnYVjCgQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="H/hz0x0A";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A14EC606A31D;
	Mon,  7 Dec 2026 17:26:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H/hz0x0A
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796664411;
	b=rknZ5h3uGyDHIys69WHSCy2JIhGczONoo5GeCnd/YGomOUzvCvS9c/DowHwt/T9y1fuG
	 C9pqfYp8Kvo6TPXC3De/v3WxVTurDyN2D8xYmjulq28SRI4GHNOfKmhu59g+BCFYGiT2K
	 EJoyfRIzQn0qhg3SEto6rgs8HAD6ZeY+uv/lzaLa9I9X9DeDWIUwVO9lGFMAy2SP+gtoS
	 nCSvqjUWofmcV1/w70HIkCGcC62xS9tqJf/mO3DCMHF6Q5ADLmEd24knbA/3ISjk1+YaM
	 qve9LdAHim7JT2o9OYWOzgGJslTRThUfXMrNprx7TW0tM2U/nHMu7+iUtoxEu5ewpLA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796664411;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=g8T7v8HRfPXhJv/WfZPvaNcrsqAxzZAaxEjWZVEX6AQ=;
	b=1WF4UwkoyIXUOYTJHnx2KS9nfn7FuNXrF7wR0pjXY4ZYhV9m0OIP25Rsvfiz0RoCzG1D
	 NqMBbzSzP5hZVUkuc3KCezdSb355H0ONN3xioBXtgGqL7PNF+foB9Ku7lkq0p5YD0bWYG
	 AtTQWQhgBFeNnH0lZeUm/R7MJXvegSiLyS998w8b67Z4MdAzX3CrO1XaQPevYuFouhh97
	 K1kNBzeYmhyLFPtDJDaIIofuBg+gq1qxMxtfAB9aQFJ3mj0v7G+DM3pHpqsX8xY5I7gTa
	 G3NlTYU5LPp70a+LkQ7TTXjQ+Sk+lbmnBmLPYx4MtobjzR1p8YJKkGPT2Gv2tWoILUA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D6E8F1F0093B;
	Mon,  7 Dec 2026 17:26:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796664411;
	bh=g8T7v8HRfPXhJv/WfZPvaNcrsqAxzZAaxEjWZVEX6AQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=H/hz0x0A6PB3NVRyg/24Ct2Pnl2xvfHIwbF/u/bQY4yh0ThaleLkuF1O2cdGU07aq
	 J6QWX+qn6WYVVo6MX1iBL/Tx70voJHlKvHNVHfIauzDBGJYJZ+kJcLzg7HCB5vh2g7
	 HY6gT7ClAXIEcEfVc3WeqXkfk7CYY3TXnoMuz4JhkawMFXPOAcmcTeMGKJFExwacda
	 xBQYQ1gepDwPX7tu6gjTvhNKDxYSDvNaF0qs+OJGNw7Gy2qifuCJfq3rFf44QDq49i
	 alJ9NSokRdEETazz6Rp/6ZjgGTkdoRZQxr3vHRm66z3y5IT8Xg4uv2zF9oegtxGNd3
	 Fo7ux7MqTWYvQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 65CAD50E50;
	Mon,  7 Dec 2026 17:26:50 +0000 (UTC)
From: Austin Schlegel via B4 Relay <devnull+schlegelas.outlook.com@kernel.org>
Date: Mon, 07 Dec 2026 12:25:41 -0500
Subject: [PATCH v4 1/3] serial: tegra: fix RX DMA descriptor use-after-free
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
Message-Id: <20261207-serial-tegra-dma-uaf-v4-1-4fdb99d96117@outlook.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796664409; l=4083;
 i=schlegelas@outlook.com; s=20261001; h=from:subject:message-id;
 bh=uhqZxiyHhoasV0kmpW00rQikaNCgy2jfxKN4LB/7/xI=;
 b=/1bNOKwPmaomXJnG2wheUm6Q8eb2S2/Qr5sXu5o0pD/7yPi59NBuhm28mKOM7w7cjL8ou7FU3
 f7X4OOHrWLkAzLhjW0oJ9GKVAj/IKDyRg5HSbSzcptjTs1nGdc3hhP+
X-Developer-Key: i=schlegelas@outlook.com; a=ed25519;
 pk=ddgmH7VQaSWderjJFy4hDyq+P7hdHupPxQvwnGRBzCs=
X-Endpoint-Received: by B4 Relay for schlegelas@outlook.com/20261001 with
 auth_id=1098
X-Original-From: Austin Schlegel <schlegelas@outlook.com>
Reply-To: schlegelas@outlook.com
Content-Transfer-Encoding: 7bit

From: Austin Schlegel <schlegelas@outlook.com>

tegra_uart_terminate_rx_dma() calls dmaengine_terminate_all() and then
tegra_uart_rx_buffer_push(), which calls async_tx_ack(tup->rx_dma_desc)
on the just-terminated descriptor. With the GPC DMA driver,
dmaengine_terminate_all() frees the active descriptor immediately, so
the subsequent async_tx_ack() touches freed memory. dmaengine clients
are not allowed to touch a descriptor once it has been terminated.

Move the ack into the two call sites that still own a live descriptor:
tegra_uart_rx_dma_complete() (before the completion callback hands the
descriptor back) and tegra_uart_terminate_rx_dma() (before terminating),
and drop it from tegra_uart_rx_buffer_push() itself, since that function
no longer has a descriptor it's safe to ack.

The ack was originally added in commit b31245b94207 ("serial: tegra:
ack the rx dma desc after transfer terminated") to avoid a descriptor
leak with the Tegra20 APB DMA driver. Keep that fix intact: the ack
still happens for every terminated RX transfer, just before the
descriptor is freed instead of after.

KFENCE reports the use-after-free on a Jetson AGX Orin (Tegra234) under
UART loopback traffic:

BUG: KFENCE: use-after-free read in tegra_uart_rx_buffer_push+0x38/0x168
 tegra_uart_rx_buffer_push+0x38/0x168
 tegra_uart_terminate_rx_dma+0x88/0xf8
 tegra_uart_isr+0x380/0x470

allocated by task 0 on cpu 0 (~9 ms earlier):
 tegra_dma_prep_slave_sg+0x134/0x3c0
 tegra_uart_start_rx_dma.isra.0+0xc4/0x138
 tegra_uart_isr+0x340/0x470

freed by task 0 on cpu 0:
 tegra_dma_desc_free+0x1c/0x30
 vchan_dma_desc_free_list+0x10c/0x160
 tegra_dma_terminate_all+0x21c/0x290
 tegra_uart_terminate_rx_dma+0x7c/0xf8

Soak tested on Tegra234 (Jetson AGX Orin) for 24+ hours with
kfence.sample_interval=1 and continuous UART loopback traffic: zero
KFENCE reports, tx/rx byte counts in /proc/tty/driver/tegra_hsuart
remained equal throughout with no framing or break errors.

Fixes: b31245b94207 ("serial: tegra: ack the rx dma desc after transfer terminated")
Cc: stable@vger.kernel.org
Assisted-by: LLM
Tested-by: Karl Mehltretter <kmehltretter@gmail.com>
Signed-off-by: Austin Schlegel <schlegelas@outlook.com>
---
v4:
 - No code changes.
 - Added Tested-by from Karl Mehltretter (Tegra210, APB DMA).

v3:
 - No code changes.
 - Re-tested the series: in the same 10-minute UART loopback test with
   KFENCE sampling every 1 ms, the unfixed kernel gave 1635 KFENCE
   use-after-free error reports, and none with the series applied.

v2:
 - Reworded commit: Removed inaccurate statement claiming the freed-descriptor
   is accessed in tegra_uart_rx_dma_complete().
 - Reworded commit: Soak test ran for 24+ hours, so updated from 13 to 24.
 - Switched to personal email (v1 sent from austin.schlegel@arthrex.com)

v1: https://lore.kernel.org/all/20261001-tty-linus-v1-1-ecb8576c802d@arthrex.com/
---
 drivers/tty/serial/serial-tegra.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/serial-tegra.c b/drivers/tty/serial/serial-tegra.c
index b0fc4ae3686f..a23a92cebe0d 100644
--- a/drivers/tty/serial/serial-tegra.c
+++ b/drivers/tty/serial/serial-tegra.c
@@ -730,7 +730,6 @@ static void tegra_uart_rx_buffer_push(struct tegra_uart_port *tup,
 	struct tty_port *port = &tup->uport.state->port;
 	unsigned int count;
 
-	async_tx_ack(tup->rx_dma_desc);
 	count = tup->rx_bytes_requested - residue;
 
 	/* If we are here, DMA is stopped */
@@ -761,6 +760,7 @@ static void tegra_uart_rx_dma_complete(void *args)
 		set_rts(tup, false);
 
 	tup->rx_dma_active = false;
+	async_tx_ack(tup->rx_dma_desc);
 	tegra_uart_rx_buffer_push(tup, 0);
 	tegra_uart_start_rx_dma(tup);
 
@@ -783,6 +783,7 @@ static void tegra_uart_terminate_rx_dma(struct tegra_uart_port *tup)
 
 	dmaengine_pause(tup->rx_dma_chan);
 	dmaengine_tx_status(tup->rx_dma_chan, tup->rx_cookie, &state);
+	async_tx_ack(tup->rx_dma_desc);
 	dmaengine_terminate_all(tup->rx_dma_chan);
 
 	tegra_uart_rx_buffer_push(tup, state.residue);

-- 
2.53.0


