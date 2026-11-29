Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795969819;
	b=sSOY0YEM5hjyB3mEqNiP5lrHfiNzdcDiKi2zwwi3505H3R8syMlPaDGR+nbxCkeLRnBm
	 It5bejXbsyad6co8WJszN8H528Yt8Pb63kvc49u/YZTPOnEtYAnBmH0JrjegQ92umDELa
	 AYQQkzqlY5j5CGOcMEZwLmFz+x23aU6VlsgqdBv6rtvPn9a5nG396lovzBPbEtozFM3cp
	 rKhKpNbO9sJwlbDDJMs379Kypat8csvM0oBmxbh3RcwJoD05FZ8ZMEtpCz/khC3h+g6V+
	 hQQvG7rtPbUB2FiNiJ0LsGQHkgvQ8WyoH8/9/Hkkwzo43jPifp0hfWTfI672VRU+6Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795969819;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0q9vDkxEHY8CONR1pDZQCcNk7DrV4Umr5le0hH6/xKI=;
	b=FB5igo+OI/SmO8/SfxWA6WeUCh5q6xjrC75x0OutvLb+gXpc6TiB5SohUzcpvsTRTK48
	 MC9DyGbEDzwG94CGOfZ9OQODDsnr/btWbLhwEaHblN9ABW3XRXR/gXaU2vYAr0lwzOWvB
	 QpqD6ROJxocQzQeViX0ztvlpzYKCB13T6Ht22XQ4dKouclfYIMUsg/4L2vU/wWoAhad9Z
	 hPwrEOdns95snbv+nB5aV1ny61Gm3cAT1uhTd8mbDhtRdeuocRW5aI4UBRZSFGTwoU88r
	 Hp9GTAFj5EmqVn26GZXt3SpCebcrg518LT6SFpmzVkfBXh4m+lbeDacFLqRD6jtJD8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gK02QIW9;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE025606A327
	for <linux-serial@vger.kernel.org>; Sun, 29 Nov 2026 16:30:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE025606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gK02QIW9
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so274693a91.0
        for <linux-serial@vger.kernel.org>; Sun, 29 Nov 2026 08:30:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795969818; x=1796574618; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0q9vDkxEHY8CONR1pDZQCcNk7DrV4Umr5le0hH6/xKI=;
        b=gK02QIW9uRq1vMcmcU/5M3R3M7JcSTiMAYtPvxfhLAtyRC5ZY+GaAkaLyVEry6P91J
         NeQ5dbM5ZvRM1clFb2GSf+bdT29E1TPFKt+dqvGFd0aecekedy91uL9uy9ilMlIMG5zf
         eiLuyvPP3TXnhbK+vnLJ7wwQTi4X+wc7LWdjR4EVBQgxpmQxN/J56zne+ZVNRYdZld0J
         xMEPcST92vKpXeT1QzchRY3wTek0xYYzD8MOZkHhfwXeRMaMInELGGscSBYJ5d7oALIz
         nxemE2nuuZmUX/eMU1ZZKwG975ISe4s8SRrw3x3KGUVAnGaEaY3lqWUD+2jyLC8jWZms
         7KRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795969818; x=1796574618;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0q9vDkxEHY8CONR1pDZQCcNk7DrV4Umr5le0hH6/xKI=;
        b=lszJ5zZqUKleqLhWJB8uAXEmB8xjsn8sJz38tbyWsebT1rhb8pvo/i007cepCgnRl/
         CVwCcgOG1dW8bI27S7uV86kphFLvs2B7+IkpT3WQdRw6a+NNXNScZ5bImUqI5ZETDeD/
         rVSDqg4Vm0MCuDQpbYnOoziSLB0GJ2N7rlnRHmx5HB35m1mPj8Lex2z5/KNN9BERYDgE
         lNUMF9uQ5xm85Rl7pK6ldJxyYRe/LGCg23P0P01zdo89/BT6NNqxSUkgdN/JVnE6j/Ic
         vO670V8oE2M/N1ktyDuPgMBieFnmikhHfwUTJUme5Wr5UMaKBWJEPCixNRAcgs+FL5fK
         k4wQ==
X-Forwarded-Encrypted: i=1; AL+hErFLmhY8Fc0uXnMnWPxAAE/mJBbXAzsCAJYoR3Y2sVB/pIFWzJl5NFpHQ3+Nr62vhWC86PCP3FNi7OdI4No=@vger.kernel.org
X-Gm-Message-State: APuU4Z8M1FzVkkZteZjNEUPUh5HlTFi2x7KfH2Njbk4mAprZGtyMIIgq
	G3ZBKQzRqj0jvoteXjHoYEYSAk2s6aEkK5BU9wr2tHQyRcPRekiFwz1DRAfY
X-Gm-Gg: AZFdTZdb7EL7gzpOtUl+Ld/UmAhq1p4cwuYrRjWYWkCVi0eNvz78JOOe/ZSAAQY5Vep
	HpPD3P0mrxbsMrQYbGG8wHNc5WoTSMpmKakx1DoYRhvjUUZwejl6eG2VgOD6ajKwn/IrtgDw3xX
	819YLMDdi59yr9fti8eooZnran9H0nEl6h2Fn4t5ckWr/X+MdP2WgRa6eeWlhnpl7s4jkpql+MM
	tFN9ff+pyT6Q2ehdsUeXHN7FMg6tPC4lPNjKUprAskiJG01gup8tA1iwwxLhswMumVvT18N41gr
	BqfUeh6SAY1RZK4CVjGsXYC/+rMSw6d4nfSVFZd4YWmcfbqOMq1lkUKWfGIPOB1kGufVfjAtj6T
	RhipPVrq81hUZuAyOX7lakVmX+l60l5mAUIHNyF/kjhR4C/ORCD4VzC+3BIRh1dflHscBW4N4kC
	Ms/5ytJ2a6XGdHybozd7YeEnSoc4CsLZkhPpKnyxD+oL3ZJlV43S099KdfzeknEoMnp0ScalTxQ
	ngNMSzgcjdbxmXIzEggL+ziADDuszo27CjwbHFFIzwAz2V2xXpxnjKmuLRx2LBtlh0zXIkl3iFE
	PLg6ZzJATz9+gNWT5KBX09ovdveVEtPmbseun0iZkeg7k/vHIlKx+y+QKyMRuk4qLTdP
X-Received: by 2002:a17:90a:d885:b0:3b4:6094:2f9e with SMTP id 98e67ed59e1d1-3b4609433d7mr25094281a91.46.1795969818160;
        Sun, 29 Nov 2026 08:30:18 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:4156:3a44:25f4:90fb])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d97356sm50140378a91.13.2026.11.29.08.30.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 08:30:17 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Michael Walle <michael@walle.cc>,
	stable@vger.kernel.org
Subject: [PATCH] tty: serial: fsl_lpuart: avoid releasing DMA channels twice
Date: Mon, 30 Nov 2026 00:30:09 +0800
Message-ID: <20261127011317.4d10af6e584b.fsl-lpuart@gmail.com>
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

lpuart_dma_shutdown() releases the TX and RX DMA channels but leaves
their pointers set. If the device is removed after port shutdown,
lpuart_remove() passes the same channels to dma_release_channel()
again. This can trigger a DMAengine channel reference count warning.

Clear each channel pointer after releasing it so that lpuart_remove()
only releases channels the driver still owns.

A tool-assisted lifetime review found the extra release. Codex helped
draft the fix and this commit message.

Fixes: 159381df1442 ("tty: serial: fsl_lpuart: fix DMA operation when using IOMMU")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Compile-tested on arm64 defconfig with GCC 14.2 and W=1.

 drivers/tty/serial/fsl_lpuart.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/fsl_lpuart.c b/drivers/tty/serial/fsl_lpuart.c
index e54b4c44db42..17a67805b208 100644
--- a/drivers/tty/serial/fsl_lpuart.c
+++ b/drivers/tty/serial/fsl_lpuart.c
@@ -1934,10 +1934,15 @@ static void lpuart_dma_shutdown(struct lpuart_port *sport)
 		sport->lpuart_dma_tx_use = false;
 	}
 
-	if (sport->dma_tx_chan)
+	if (sport->dma_tx_chan) {
 		dma_release_channel(sport->dma_tx_chan);
-	if (sport->dma_rx_chan)
+		sport->dma_tx_chan = NULL;
+	}
+
+	if (sport->dma_rx_chan) {
 		dma_release_channel(sport->dma_rx_chan);
+		sport->dma_rx_chan = NULL;
+	}
 }
 
 static void lpuart_shutdown(struct uart_port *port)

base-commit: eedf2cf3505c1562a2fb24f8b997056f023d242b
