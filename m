Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996755;
	b=NBgXMxD0wzZ8l0QGCkSLHLLExQ0FhZRKKJOrEEUS94MN1k0QQJEZZ3tVzCLFwAkqMdwN
	 +T2jigTLxhq/I+WvhBT10rS2UT1JXGvk813UDxUoNV2nrpi0nXmLuUoBfxpfU/8weXrT2
	 etO0c5wQpqCffcl8IHw1NacOVdKD0hMvM9w1yjDSjbD8Ypih1V7+J1Gwo2ylOVHcJmqcC
	 Wne4KVMxfQTh5sXNVYZU9XnSUqsqvIaIPzF+v8P6lRp3hfnwE0Xa6SRU+LcL4OAIl82x5
	 nV3e/COKaGO5HQ4/u+ISINSHnmv2ijuQWbj86czSbvwb4JR4RA9e5P85G2+8a97ffrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996755;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=KqMEpiX6AgkWdva+CW8Tazw72tU72BsDI4tM1nDLCNE=;
	b=VJwrrcwgzpzKTdIL0vMJiHU1zPmgf97UZXPelixpHyRxA0hUtNbnuCCk8mn8MNTR/nB6
	 NbdASzhjsKNvca0sapFufW3v8dnEq2bAp/uPw6gQmTPG2yA5W17jp1XlTl7jjg+0c4P4F
	 P+h4EdUX4WbhjKO9O5MtG0nPZF0w0VLDoRSw+iG1g0nXzEE7hcbGIiaWU4wKDbltfwBHd
	 /Nw9NrnbYaDMD8bxlRxP5ViYcG7yjptfHLpLnSiPIOYLhVGpJLieGGExHEbklOagyqPMQ
	 qdn/MROS/GfDIQyPWoljCExZU6W6K1aEcc0AqWqdvueMkN0ULIyMcni4wtYGw2IfFYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BCGQHkT4;
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE40C606B930
	for <linux-serial@vger.kernel.org>; Wed, 23 Dec 2026 03:32:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE40C606B930
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BCGQHkT4
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-8668ee26fc7so479550a34.3
        for <linux-serial@vger.kernel.org>; Tue, 22 Dec 2026 19:32:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797996754; x=1798601554; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KqMEpiX6AgkWdva+CW8Tazw72tU72BsDI4tM1nDLCNE=;
        b=BCGQHkT4KI9Fta0hz85b4M0Y4pE/aLsf0qCARWWcb5E6j5DNsZ6bimGaaRH34EFTxM
         wboCBcT869moiXuyK2Ipc+Zp8kPT5DUvW/3WGqzV1zZIYwSZdXtsq8+CZOvEGo4ZQW5D
         P9OPvfqKK690mRLC4X6mfs4OzAbJz+9chJ4Zv+MGs66pcdNgC5TTpvesPwK+3UnZqUMf
         4DerTcACZgxOvViX5/1aVnShIbIvbAtMNm79YmXI3aHb40b3gLKu29rrArwEmwgfJIG/
         5PybwIWPo3fO2LqpAcILC3pgSvdyqMo8rgD1ZAKK4fc0VO6Ezn+XM6qyx1OsWUrZHezb
         FrSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797996754; x=1798601554;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KqMEpiX6AgkWdva+CW8Tazw72tU72BsDI4tM1nDLCNE=;
        b=v5Rt+/n8UQ0g3W0JwufdP0a4UgKyTIc+NwUPlPYoYXbShviUnZSG5RQFVbsML7dAs4
         8F2N3hkDNAWcFF6FUVxIFpHExsCxubC1LroekH9p5nrKMubzEMe33MihRwt5qw0Seqbr
         Ok6qcYRhL9qntPmGVTyl+3foC8GmQDw/81I47xSwGC7IwkgPqjVx71dRw4Nd8IaK1Vhm
         YhRc6jK1C8pURcM5sEyr0xWi7t+1CfDA9btGSsTC45pFf6n57Ero6Cv9k1EQKLff4WYH
         +chToieV++kSvHWr/uZdJZxd+ynEYGoXYPOx6Ayx06/teZ1Wuf0JsfdDwDEOfq0Tk/9d
         EChg==
X-Gm-Message-State: AB4q+uHZ+DkQ73ZZllQqA5HfcWXdbH+LWoPN6taa0Qz7IOPXJ/pa7Iqy
	j9hbLTY9M0M6AiHXisL/aiwLSkR2JqaKGn8K3CBEPe23sE2tixD6d99C
X-Gm-Gg: AZFdTZfAH+TspXwR0JWBX1pChyQKk9sJu6HWpZTCq7mNJCRRnxgJpNbYRAesOzedLSG
	8PNW1kZvl6Anb9mihWr27i1UVLcCHH6SYrQhzZUFji+H8bZFJ1lPXv2ug8fHweX9SeiPYw/lgK2
	5i95QCvS30P6s298mdsGQL8TyiXDLJNLPrhzt+L3EzeIMQqeqoR50vrI90pu+Dfkuu2PPv7WHXb
	uLz1tUWCWimvjDAQSIv3gl+8SISjHKNAJj6dYcwcGdIHjX46TvdY0Clqjk4jKNFlQY4NHspTgg3
	2WG7oueHqDmlGrfi+N7Te/6l0l14RAI3S0CujiUwumKJsEJr295qrVYC8i15EsodCmlZ3DaysVW
	rn1iCYIA1/4xthqbAZHxCXWGvaJ1n29m/cu6Hxec5CMfmE0KRsnWnRBcjrokW4dMcwPP+6nPjZt
	X+gbFDhRxoBGHvQA460QtywSntMh+68TdyIL41QAbFNsZyB0aqGX2a0XFW/DxeMfDFkpU/V9iFh
	/A0JfIR8ydtqcFnCig42lNKz4jma9PaOJK/e1lvybiVOym3R3EktFUXMT3mgYPNxEaZLQedawdQ
	q479YnBGCS1vz060YJ7TM4v8g/JdAbzk7kJTQGqYg37aKiezeH4WChCgN4/exONlRhJvGLn8/jq
	TAFIhj0w7wgUysTxm+AITtHA1NYYOlPIcStgsu6xYNh9cKbqRCE/zHjfe67NG9Yv/pH0GIsHq4T
	9sWvOJhAUikmuOJkR8g7A42gav2j2+f8YLNUdXNxwQQxSHVFvfxrG5GpMrwaNTuvb3nLxmGoUVr
	yKo
X-Received: by 2002:a05:6830:a213:10b0:866:70d1:b937 with SMTP id 46e09a7af769-8668407a074mr2424827a34.31.1797996753868;
        Tue, 22 Dec 2026 19:32:33 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1ab624sm12978470a34.4.2026.12.22.19.32.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:32:33 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 22 Dec 2026 20:32:05 -0700
Subject: [PATCH v19 23/26] serial: 8250_mtk: compact retained TX FIFO bytes
 on startup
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-submit-serial-8250-dma-cancel-v1-v19-23-40097e38d7bc@gmail.com>
References: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
In-Reply-To: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
X-Mailer: b4 0.17-dev

mtk8250_startup() resets xmit_fifo unconditionally so APDMA sees
offset zero as the first TX address. On resume or in-place restart
that silently discards unsent bytes retained in xmit_fifo and races
with concurrent writers if done without port.lock.

Take port.lock in mtk8250_startup() and compact any retained TX bytes
to offset zero in place (using memmove() when contiguous or three
reversals when wrapped) via public kfifo helpers while resetting empty
FIFOs to offset zero.

Fixes: 85b5c1dd0456 ("serial: 8250-mtk: add uart DMA support")
Cc: Matthias Brugger <matthias.bgg@gmail.com>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-mediatek@lists.infradead.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_mtk.c | 39 ++++++++++++++++++++++++++++++++++----
 1 file changed, 35 insertions(+), 4 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_mtk.c b/drivers/tty/serial/8250/8250_mtk.c
index 83dc1db1b602..3997af4eecfd 100644
--- a/drivers/tty/serial/8250/8250_mtk.c
+++ b/drivers/tty/serial/8250/8250_mtk.c
@@ -295,6 +295,12 @@ static void mtk8250_dma_enable(struct uart_8250_port *up)
 	data->retry_armed = false;
 	data->retry_ms = 0;
 }
+
+static void mtk8250_reverse(u8 *buf, unsigned int start, unsigned int end)
+{
+	for (; start < end; start++, end--)
+		swap(buf[start], buf[end]);
+}
 #endif
 
 static int mtk8250_startup(struct uart_port *port)
@@ -308,10 +314,35 @@ static int mtk8250_startup(struct uart_port *port)
 		up->dma = NULL;
 
 	if (up->dma) {
-		up->dma->rx_ring = false;
-		up->dma->rx_ier_mask = 0;
-		data->rx_status = DMA_RX_START;
-		kfifo_reset(&port->state->port.xmit_fifo);
+		struct tty_port *tport = &port->state->port;
+
+		scoped_guard(uart_port_lock_irqsave, port) {
+			unsigned int count = kfifo_len(&tport->xmit_fifo);
+			unsigned int off = 0;
+			unsigned int linear = count ?
+				kfifo_out_linear(&tport->xmit_fifo, &off, count) : 0;
+
+			up->dma->rx_ring = false;
+			up->dma->rx_ier_mask = 0;
+			data->rx_status = DMA_RX_START;
+			/* APDMA anchors VFF_ADDR at the first TX address; start at offset 0. */
+			if (!count) {
+				kfifo_reset(&tport->xmit_fifo);
+			} else if (off) {
+				unsigned int size = kfifo_size(&tport->xmit_fifo);
+				u8 *buf = tport->xmit_buf;
+
+				if (linear == count) {
+					memmove(buf, buf + off, count);
+				} else {
+					mtk8250_reverse(buf, 0, off - 1);
+					mtk8250_reverse(buf, off, size - 1);
+					mtk8250_reverse(buf, 0, size - 1);
+				}
+				kfifo_reset(&tport->xmit_fifo);
+				kfifo_dma_in_finish(&tport->xmit_fifo, count);
+			}
+		}
 	}
 #endif
 	memset(&port->icount, 0, sizeof(port->icount));

-- 
2.53.0

