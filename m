Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321654;
	b=GLmwRYLgl05i/rK0dSupIU01mnU7hazNTfsRAV4AeBEywt4wj2grK6r0593ouOC5p7xp
	 GmYht7BM68fMBxcv6r/2//AzSIlr51ZIS2mF2p/eUuFtqvZbtux51hs0odSMyReRnRl/Q
	 LijwkAU9FmL9yeGZzDxso8NqOmDqXeCKstFn3BpDiyUD9lVEj+BaPyZmpAvxKy7i1+4RH
	 NjUtYBJxRaYoTyPiJ7E/UYjX17SPeWzsbfBf3XoaCSiCzSuzptptHB2LtdTkiMfLPXVjG
	 fHO4jrffiAY9B07VXCGkCgLpetnD5iAe97cO8vmaPNyN9s0Ue4FlUqBCgblxDU4bzRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=ATEgsdNHUCBJguuS4LQpzLgatOaZ1KEW/J1PbwSCMfk=;
	b=PrpDpX8AnHY/ooIpnGZwBipDbxtpP1zxn7gbkMwc8XXavNKyJ5qCdbDLMMlxA4+GMQvK
	 ClMSYaH40Csgi7Gt2Y8klmiBjYtn1za1aov5ae2UPtUlAo8Roxw9YfaUlZOLILxe2KIrk
	 SjlNT2swLCv2QaHl1tMu8Gf+SE59b9disBgGrgayM16rQxeZoAp9jCYgosP1oaT8OpHW5
	 siW8rCjMqyPkpl8cZ5mxldrtBrfwdEetrqLBrrUDlRfdc35K8cDDyMSgtKEGV1r2cK8r8
	 Wf4mHO0bKxI12SpH8Tjunjbt5hLTDUnc+5/Nkzkd6o/zjl17lV+dI1lP+sZu4RJMzMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wnWr4vMy;
	arc=none smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3531606A322
	for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 08:00:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3531606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wnWr4vMy
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-71d6627acb3so298831eaf.0
        for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 00:00:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797321652; x=1797926452; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ATEgsdNHUCBJguuS4LQpzLgatOaZ1KEW/J1PbwSCMfk=;
        b=wnWr4vMyD0yCb1lgrNkZwmJbP4NSvzCHbNf8L+e1DYF4Pn6gdoXo3vu6o4Wmzr1GyD
         vvOmXdsD3zF2wJee/JQDoFRDKGEh/MR5UxOcngqdTfh+J/S76nIsxXwX7e63ShMbnU7k
         peCk375juZhGmZ7uBWH7tJdXy+DgRYcayVUDcRWN0iXgEAeTBRa/0X0H3FyRU8aPdjNn
         f8fAuT8yB+MwlXSJKG8Zjw5tD2ThHNSbOi75fUtI6hAw9UxMpPt5pBdPuiFCEZFv7Z96
         kaGzDmQFzad0+BLwphIj+g8iY0o/BzNRIUL0dyd4yfk4s6RVrvy2k5Eaq7VvmRFahUFB
         d/TQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797321652; x=1797926452;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ATEgsdNHUCBJguuS4LQpzLgatOaZ1KEW/J1PbwSCMfk=;
        b=pVecmJ8Z+3UkwSwHpu9SKAV1NL4mnIh9gN5PBJlt4nl1JFU5Ak6pll2RlXvaXS+qEW
         a8eqUJEViUbgVvp3+EzFWhFQqWfwdJXhgygMulyRO+kRz+hNjoHRav39L5lxrzplghHK
         s/aH2S4DHdssrHx6v6CYZpI5rCJ+5HGMy0ucFf8HpfPXZ4IjNUmiyB62DGK98FBheeRF
         waeCKYC+5JTCx0xr/TPOpRu07AgD+runP71geOVD/EscxYGYacI3KnXwE48PopHr2zBR
         SY0S5SBku+8QFCQeROnHnZyZrqj0mazw0A6TwpZmMlE6D8AzAjtUpAO7HnAkPoqeWBbY
         kzYw==
X-Gm-Message-State: APuU4Z/K7VO7QL6Jsq2c5fLGs9yZKbjKvkZJsaEx5pxhmv5goqi7+rgp
	rY5S6V+/hynLPLuLZmBLP2cJQa5J0ulyMmIOtubWHJiQBpcB4m3nayIT
X-Gm-Gg: AZFdTZdBSGWy7XcRZWf2fe+8lo7Qr3Bf+U4+8SGqUC7kxdeJu5L+CRKSKk4F6c160O5
	+5n8Vj8QnoJHuIVtuyA2Riana1RY5fL+G0SloHDQNVrUi7w0j+3UJUCE4thDoxeT/w1t7GY5tBf
	ccgiE9cX3+6+AtqTvuHIlw7MY3JSokjipPaElWrnwSMXa3sJmpMUflrxwh66UvZtNFytY/FPkKF
	GNBlv8yLdp1gKw6z+RGbsHpGr23+qF1uOBdEn26bmyNKOUHb3PktMbUb/v74TDePm3R4zMvQG1k
	2qxHw7Rx2SFqiA+KtqYm0FAn+CPqu6t15VXidLkqz0LW/RKXVBfj37qf8AUJ55ABT0KwNfJUseU
	0B4FtgcDDIQ1exocK98veLt0HNBhCJHww5wb1pcigjTAzyUZUVvUYYkHRrE3Y5Ej14QrYwWVamN
	UxViruGrtrPcCxiI5zsIMTZGBjI6CviFP5SU330cEZxkisA/Z5Q8lOnSY5Y7vuB3gzL+5QX65nc
	oqRh+zXgY0jfbY0mc5SvJmRy4uL3Yd4Kbl9VfYlTPWf02zRd0dlqffe5PSSIDd+SnSbFp73SRsi
	uqeqElZdHCcvEQUSM/BEcK8t3J83D0MdDh1/IOspv0juYrBAHGYQ80gT+GBpgIULgwp+izoI7BG
	26XXQ8zU2cfwq3eu9SBleP/zaxyv1OPtpZ0NbBYmgNSvZCGdb6fYpMUmaY6qxv65SVm4TRpe9V5
	Zkr0S/qei99Kjc7xzozf8P112uSuazXeSp4YrLtOEZQ70maeHqJ8ZTBdzgljSL3yYfa5ij/3gtF
	ndx
X-Received: by 2002:a05:6820:3307:b0:71a:ef8b:4765 with SMTP id 006d021491bc7-71dfa1d0adamr819405eaf.47.1797321652472;
        Tue, 15 Dec 2026 00:00:52 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71dfa2d0271sm1076671eaf.9.2026.12.15.00.00.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:00:51 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 01:00:33 -0700
Subject: [PATCH 08/16] serial: 8250: check DMA channel configuration errors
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
Message-Id: <20261215-submit-serial-8250-fixes-v1-v1-8-3bdc9adf25a1@gmail.com>
References: <20261215-submit-serial-8250-fixes-v1-v1-0-3bdc9adf25a1@gmail.com>
In-Reply-To: <20261215-submit-serial-8250-fixes-v1-v1-0-3bdc9adf25a1@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>
X-Mailer: b4 0.17-dev

serial8250_request_dma() checks channel capabilities but ignores the
result of configuring either channel. Those checks do not establish
that the provider accepted the requested slave configuration. If it
rejects the configuration, startup still selects DMA and later attempts
transfers on a channel that was not configured successfully.

Return the configuration error after releasing the channels acquired so
far. Both the common and OMAP startup paths already fall back to PIO when
requesting DMA fails. Check configuration before allocating the receive
buffer or mapping the transmit buffer, using the existing unwind paths.

Fixes: 9ee4b83e51f7 ("serial: 8250: Add support for dmaengine")
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dma.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index aadae19f6c1a..711d5e4c0ec8 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -263,7 +263,9 @@ int serial8250_request_dma(struct uart_8250_port *p)
 		goto release_rx;
 	}
 
-	dmaengine_slave_config(dma->rxchan, &dma->rxconf);
+	ret = dmaengine_slave_config(dma->rxchan, &dma->rxconf);
+	if (ret)
+		goto release_rx;
 
 	/* Get a channel for TX */
 	dma->txchan = dma_request_slave_channel_compat(mask,
@@ -283,7 +285,9 @@ int serial8250_request_dma(struct uart_8250_port *p)
 		goto err;
 	}
 
-	dmaengine_slave_config(dma->txchan, &dma->txconf);
+	ret = dmaengine_slave_config(dma->txchan, &dma->txconf);
+	if (ret)
+		goto err;
 
 	rx_dev = dmaengine_get_dma_device(dma->rxchan);
 	tx_dev = dmaengine_get_dma_device(dma->txchan);

-- 
2.53.0

