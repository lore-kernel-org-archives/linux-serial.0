Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796210208;
	b=t12TELbBUnThEg1Cer/8jUBQFeBPdO5BSjZerZQlIq88XCmKUZVsXK0xOuo8S7rqoc90
	 VvIiaFZxjM2aQVGVU4OTtJ/4THpxVhlsibxXTAKKsYSrg3EDGs7ECyVBof4lZY8WEvrX3
	 L9XPX8TEieVQR4pxLjilejr8hk725+4OyoPrmdkp6bxx6toU3/il3t4YPS9L2UEuaomb4
	 w5WgdSAbYt5xz5+IIzrDE0qqug9+OpvTmulgu9jb2BK7hKLj+WQWkhUkJlljKYK7kLKmM
	 3x1toAVoY8yoiD0Sn+Blph3dxI5SteGLVRV0tm1jzw1UR4l/jelk66ZJra25CYGqWnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796210208;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TmQWhIIOZKQ5bQDrmxfJ3YV5oix/4CWCoDL5uSQ1/Mc=;
	b=X3USluS/8upxlBHPh6tjAOx7/boqNQvnJeCf0Ee8QXOQa29xEkyGpKp0vheTN8JyV4FF
	 KdFMXKTZu808L6FryGMaJSwy7r4NGCufKjDMsReTgVI9NwdY01i88TMViMQBHf7k6yWBe
	 2aEWb1ZGe7IBSk/JyjVD+k3yOsPyBo6Pj7FyoEDeTJzDhbguldKBJbmFgul3yj/zpwO+m
	 kYILFJczM79DKIhWcJqKPRLT2BA74n59yTIvHjByj1uMJsMCGZtMta4PRveXO7aODaK7N
	 W+/eJ+vUgYcbscGA8KHAPQGdRVvwzmw46QaMbATF8TQs8XIvQxBNw86dS+JCN9tjoZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=clfO734B;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDBB9606A322
	for <linux-serial@vger.kernel.org>; Wed,  2 Dec 2026 11:16:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDBB9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=clfO734B
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-48e09aa5264so7479174f8f.2
        for <linux-serial@vger.kernel.org>; Wed, 02 Dec 2026 03:16:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796210206; x=1796815006; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TmQWhIIOZKQ5bQDrmxfJ3YV5oix/4CWCoDL5uSQ1/Mc=;
        b=clfO734BUyC34KaJ1vKyoL0kHOHK3RWGWeDhXRjLKB5aVJbQ1YwgHbiXQvCyzY2Pnu
         gAAaFUXeNTI3drieyLFJnRS8od2yhqCBgV02Yf2MfL8IAyFhqI/JExVte8/GLnrGQbha
         j6cTHiE1nrloBbYx2eZYsmFAyM+LXR+ubIZb0/QxvaIMZpZq8RhIdlWBS4tBclQMEoaY
         oOVS7bymayibg1me0MUz3/RaJ4n5wwqkBuvN7K8KTlspvsEHvGAmXnE5PhL4nyb3n2od
         ks9o7yHyXBIq4wWmklx4It812G8Ag9LgEAx/sSdTtp01vJ5/92psTXKHL2M/pR/XqaQh
         Gp7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796210206; x=1796815006;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TmQWhIIOZKQ5bQDrmxfJ3YV5oix/4CWCoDL5uSQ1/Mc=;
        b=cE88WRpZFNMBUF8jFG+f544GWfasLcVpMdm457YUbRvdvx5RsxWQE/wFitE2odG7AH
         JGdoENJ1pWfCzJk4ZBV9yuQooJGVEAasV3NE73o+yTfLgxKBE+1dj+R8nTxAKqRyA0Az
         6BqKwduj93QR8/MoW3u6iODrv99gUp4RXvdMu6G3T5tgmisQoB3JWa9RZoD3Rqp5f27c
         3xsCsZWrFwi5hOXaCLXhUs2nWVy1sARSGLDknLXwR8WBCS3BtOLJnkALFLeNmAEEXvU7
         LX61dWyf4g1ICnM8EKmyu0HpycWcmnbSGoT4S9DRjXQiVrrsmmIKktzg5/ZOUJOMDof4
         Aceg==
X-Gm-Message-State: APuU4Z9Fw4B+KidsDLkilBYW3D2Ky9ryFC5YCGEh8ZzD97ZxTgv3mxbV
	HxP15NVAkjVr3OMmwFp0HyXO5NcjmLVt1aRaM417TqqZBUu0vZ1VGpodzdZSFw==
X-Gm-Gg: AZFdTZfoS63OCAEMnmIOgJKpFOBC0PVZQy+k1FqFfveHrFLpFbQ30rSWC0uVCeLAg0r
	hYxLafq9vmAAQj3y0benMz/qsZNZawGQuDB8z209iJbp/Kaj/UXOMZVDqMjTIELFKPPgWt43XK8
	9pnb4IxcsIEWbGe/HIFLGaEUdV1VqjYwz0iqRop2CXAZkIyyfGQ3UPa05jt7EIkyIxILCZ8oO5y
	qJFsLUHadjiGua5BPs1MJ34ObKdyw8lfM2nxoronpgnV7KwcTra8ClNTtgQR3DMb+WEzqLMRFYz
	DoBZAitKY3ELbFl1yl5wXYs8D28iNzOaPN5J84Ufr6mpasANbrkiwPdkxTu0UGTzVwjtKuSbXrC
	hVPTIqPc/iV2VSERs5K7/ZGoU5kMpUqxE6mV4dAXY0Ud2pT80QB0Tq65LPNa102+0U7fatKwSbM
	ehAAqmvWsi42j9AcKPg/MSUPMYZ92RUVe7eeTeFt1DyKzaBzf31YVMji19Z44dQWw56aq8GBUrR
	ZZQ9fUbDq3ZuMq8z9pCdhnsRv0y/lTXraMmZ0MQI6HLLRqrxhww2jgVdt7NoBvYHgFzlZzC9psY
	wTpy0hIjJ5qEHLwrtLde4IxNtZm2FASuGPDxpVJy6NAQIVjFUDn7xqgAiSLzhtIAsv5IZt0KbS2
	xoH8bDimL
X-Received: by 2002:a05:6000:40e0:b0:4b8:5ccc:eed7 with SMTP id ffacd0b85a97d-4b85cccefccmr49699429f8f.51.1796210205861;
        Wed, 02 Dec 2026 03:16:45 -0800 (PST)
Received: from PC-2635.irisgmbh.local (i577B6E91.versanet.de. [87.123.110.145])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b110c50sm75205111f8f.37.2026.12.02.03.16.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 03:16:45 -0800 (PST)
From: Michael Glembotzki <m.glembo@gmail.com>
X-Google-Original-From: Michael Glembotzki <Michael.Glembotzki@iris-sensing.com>
To: linux-serial@vger.kernel.org
Cc: gregkh@linuxfoundation.org,
	jirislaby@kernel.org,
	s.hauer@pengutronix.de,
	Michael Glembotzki <Michael.Glembotzki@iris-sensing.com>,
	stable@vger.kernel.org
Subject: [PATCH] serial: imx: stop TX-ready interrupt storm on idle port
Date: Wed,  2 Dec 2026 12:15:27 +0100
Message-ID: <20261202111526.664966-2-Michael.Glembotzki@iris-sensing.com>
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

On i.MX8MP, watchdog diagnostics captured repeated UART TX-ready
interrupts with tx_state OFF, an empty transmit buffer and no pending
x_char. The normal transmit handler calls imx_uart_stop_tx(), but that
function returns early when the state is OFF without clearing
UCR1_TRDYEN. The still-asserted interrupt can starve the CPU and prevent
the watchdog from being serviced.

When this precise idle condition is observed in the interrupt handler,
clear TRDYEN and continue the normal handler. Keep UART and RX enabled;
subsequent transmission can enable TX-ready interrupts through the
regular TX path. Do not change behavior when characters are pending.

The origin of the inconsistent state is not yet known. This change
addresses the observed interrupt loop, not the initial state mismatch.

Cc: stable@vger.kernel.org
Signed-off-by: Michael Glembotzki <Michael.Glembotzki@iris-sensing.com>
---

Tested on i.MX8MP hardware with an NXP-based Linux 6.6.161 kernel.
The mainline adaptation was compile-tested for ARM64, including
console support, but has not been runtime-tested.
 
For a 6.6 backport, the transmit-buffer check needs to use
uart_circ_empty(&sport->port.state->xmit) instead of
kfifo_is_empty(&sport->port.state->port.xmit_fifo).

 drivers/tty/serial/imx.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/tty/serial/imx.c b/drivers/tty/serial/imx.c
index 0831bd5..258e03b 100644
--- a/drivers/tty/serial/imx.c
+++ b/drivers/tty/serial/imx.c
@@ -1038,6 +1038,14 @@ static irqreturn_t imx_uart_int(int irq, void *dev_id)
 	}
 
 	if ((usr1 & USR1_TRDY) || (usr2 & USR2_TXDC)) {
+		/* An idle transmitter must not keep firing a ready interrupt. */
+		if ((usr1 & USR1_TRDY) && sport->tx_state == OFF &&
+		    !sport->port.x_char &&
+		    kfifo_is_empty(&sport->port.state->port.xmit_fifo)) {
+			u32 current_ucr1 = imx_uart_readl(sport, UCR1);
+
+			imx_uart_writel(sport, current_ucr1 & ~UCR1_TRDYEN, UCR1);
+		}
 		imx_uart_transmit_buffer(sport);
 		ret = IRQ_HANDLED;
 	}
-- 
2.56.1
