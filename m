Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796378185;
	b=Rj4qN5QG1KzSTCSBJQ+/RWqrsapZhpHn1cX9aZ3RckK3l2Rb/j2DcEISyTn5mRtCuk43
	 jfWTtfvm1w/gdDQZN5J1os1Tkf/jLnGcjEuoa4eepcj9JJVYk3hhK/lytXr4DVXZ5vy3j
	 677lXq8fCa4nClfBn1PavJueN6HK/bS9zPMvmTUW+jxnEK7CuSlQz47QpAe1l0dOQkjWu
	 LoGzm4Affo0SsC7R6khyXYRY4YnKEb2mwnkLa8/tp0v/ZmtPSMTrx5sOiyLhDwwVkVQ6R
	 iPxvxZ6662FgfQcDpWWJOFAOqPFlVxrhA8Pb4arzhNZ6l3v/DzuNle5+FCbHfbYaZdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378185;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=9ltdYlgaEeEfOX1dhjAogJsO4B9YFtMQniiEcCoKGN4=;
	b=VYAsy1nAV9y0s26qAyPaGXla7GNCnDPURJi++ALScXVg8GT0KShBJ/u/9INHe1MhLiqy
	 GU8L4fA+ywD9kn3FW7VM+dBdQU6dGjGhnYmBlRuflO2+fwTz5zzWGwlitd84vqun4Ta2k
	 s3pmiJ2HnsRRbHLv8JzmaxzM8uIWFmwi/bScmRuVvtJ9vPhE6V/Ch8FRWjNbq13JyHs+0
	 RqBcDZASDioDapnm+h5OBBQ5z8CQ3FJlV2/efttQUvIeMED1qYKs7BTQ2caMU+VVy65XZ
	 PHXt9TExvAx4GAliCNUpfECE9f+QrGCm9cC6d5eevGRi5r0gM1GNk/ezx/Jm05ie9bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bcyzIHlD;
	arc=none smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7809606A32D
	for <linux-serial@vger.kernel.org>; Fri,  4 Dec 2026 09:56:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7809606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bcyzIHlD
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-70b875f6f1fso413424eaf.2
        for <linux-serial@vger.kernel.org>; Fri, 04 Dec 2026 01:56:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796378184; x=1796982984; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9ltdYlgaEeEfOX1dhjAogJsO4B9YFtMQniiEcCoKGN4=;
        b=bcyzIHlDWFaJKeKNlDxWtMslaX+/J5yG/Q1sVlrriOKUevvAXKNsimRD09pn+tBCHv
         fteSaKJA/CAucC1bBnJG+hLqz4TgB/8QCdcwEjjEiXT4zN4eRmmvfP20TfberTCZ6bRd
         mKXhYP5vQW8IGUG4vtiAik8iIR8lAANISosgkCcGqiGb4N6s8+ZUCbUrH/Ct0K2hZ57e
         svi6aWES4MYsLXZdeVfA2ElFn3tSuydj0odk1y2QNxauKo5o0F0K7uC04ECle9YonW+m
         FIWrF7f8qY3yKfLY1YZeDUfAb7zAQZM93P7y7z7eUxXoGqxuUDULL3jxBqOgTjNai+sb
         IUcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796378184; x=1796982984;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=9ltdYlgaEeEfOX1dhjAogJsO4B9YFtMQniiEcCoKGN4=;
        b=ZnXR75L4HkoESTw+vQtsdJTjuLMjzIhEHMZ2Jd0j2h/ZIKjU5N3D/s48fUjMXRdcQY
         V2NyHkoElNXUHDPGNh8aNuxXjOjeNja18eHUc1QspttHoD68UHizBY9X7N7XydzKmSbx
         beiVNT3g4OR9KEm6bDMXvcxhPTH/Gx3GmBS8fNEpLWxtpVgP+eoM7bgZ4jOkzAAvH4rK
         TeSLLoSyjaXk60mLgLp31qnASxRO5fMwtbVs4cFtXGaBHp5VPzYnP52vu2/lahWsBJx0
         1I6/FnGf5OSD7sWcOItE8zMTjxIkjiOnsunVvRgtZrsULjC5qPrbFO8Qwm5MoII8HOUo
         gI9g==
X-Forwarded-Encrypted: i=1; AL+hErElVZdaJNndW+P0RWhPFpObehpbPq/9ebLT2QyD9cqCAiTTG8VOEpF8/lzpxgIphHDRDPGDV1UwJY2byRE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/QXviesVjoPHS+fyDd/ghu5Wc3Q2p0EtqWK8OlNjIXTcjbxKKt
	xt+jwkq1+2j8T8OagNTic9OscH/Iv5j0lQlg1pqLfoVAAJWrAgNbSNmW
X-Gm-Gg: AZFdTZdoaKkCpxeMJjXDqxsiwxfNS7n/xBPukq0T5wzWN+Mb04vXGGNesE+V87npGII
	9Vl8szJGOmsLS6JofcZWRhh+5UtaHN56yvL6uexZjujAR/7nUhNn9lNpwkQG105pO6FijRLWrDy
	rrP2FwHxcKtZXreBdxWKO5YyFkMkp8Pi3TYHEACvuPbya1Q+oJvhrmCq8QrBZhtxcrMCNvCgIpa
	m3Y43eQD/BU4QRg32nWMI/QTI8ZKdUXBFjANjEsQ6PJ0MDWUCWQqqXfyJbCfmGF607jmSgrPITv
	mS5cxAgPCenvqAgULBfbdja3zF5AuwVmcPwWxAqsoz7ek5z1kBQQVl0g02eh143ExLGtDHJ9n7b
	IwE1C4O8uYSUzK7aXNH28YXtvmGoY74lYAxt+bH9KTjctSGa1GjUJpSg8vF64YyCgfWFjiZnJRr
	jRk1rmwTUovTshPVVVlOefAQHRYYBbUlI7RMXn/uRy1c91UnzKiEIk9RwGtlBwS8TRW2A3bPKok
	ubDl5pZEwOjsRx2I4lqALDapYRSM4n0vobStVi8F+i/xGlAp91t2dbCyer3AKUn4qJx4WHQRtJp
	CV0fDMcaDL+zSiOnHviaTw7nHy3Rylhre+wDBGkJI+HL4A4srP2Vqq0TyQ229uDJw/cLoErMWcb
	w+1cQRRpixw+DP5IXNFAHSTT0QTHEsOPkVjJdtPtmNCfIodf5jCyfTIJfGByVl5lAwyQ3SlCldQ
	3UNQCYNaAgFAdMttE8N5BNJpJZIECDxVqhlidVKpQRNTJWP5482sXXtpKc
X-Received: by 2002:a05:6820:2226:b0:71a:f794:49af with SMTP id 006d021491bc7-71bf2076260mr1226022eaf.56.1796378183489;
        Fri, 04 Dec 2026 01:56:23 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71bef1291d3sm2351358eaf.10.2026.12.04.01.56.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 01:56:22 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 02:56:16 -0700
Subject: [PATCH v3] serial: 8250: calculate TX length before preparing DMA
 flow control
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
Message-Id: <20261204-submit-serial-8250-dma-tx-length-v1-v3-1-7a6250992bd6@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5WQwY6DIBCGX8VwXkSxa9XTvsemB8QR2CpaGI1N4
 7sXarLpcTfA4WeGj/+fB/HgDHjSJA/iYDXeTDaI4iMhUgurgJouaMIzXuYZ59Qv7WiQxmdioBX
 /zGg3CoobHcAq1HTNaduX/MzPVc5rQQJpdtCb7fXL9+XQAfMDEiM6drTCA22dsFLHK8Q7C4da2
 DCWtfE4ufvL5ZpHzP8MhR1WJUHKqhZZXX+pUZghldNIoqGVvzOLvzF5YMoiz0roTx3v+nfmfqR
 0cFvCSPGIfqREB9AkGnH2DWPKYHoFZ2FIJ6fYvLTMy5ENxi4bOwqxhykH6qrjUNIgk9/hXPb9C
 cZSoejEAQAA
X-Change-ID: 20261022-submit-serial-8250-dma-tx-length-v1-bf627278129a
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Raul E Rangel <rrangel@chromium.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 stable@vger.kernel.org, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

The Renesas RZ/N1 preparation hook programs the UART DMA block size from
dma->tx_size. The generic TX path calls that hook before calculating the
length of the new transfer, so it programs zero on the first transfer and
the previous length on subsequent transfers.

Calculate the scatterlist length before calling the preparation hook so
the UART flow controller and DMA descriptor use the same transfer size.

Fixes: 1788cf6a91d9 ("tty: serial: switch from circ_buf to kfifo")
Cc: stable@vger.kernel.org
Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v3:
- Rebase on current tty-next for resubmission.
- Add Miquel's Reviewed-by.
- Link to v2: https://patch.msgid.link/20261023-submit-serial-8250-dma-tx-length-v1-v2-1-c3106ef4d2df@gmail.com

Changes in v2:
- Correct the Fixes tag to the kfifo conversion, as pointed out by
  Miquel Raynal.
- Add Cc: stable@vger.kernel.org.
- Link to v1: https://patch.msgid.link/20261022-submit-serial-8250-dma-tx-length-v1-v1-1-18cecc89a099@gmail.com
---
 drivers/tty/serial/8250/8250_dma.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_dma.c b/drivers/tty/serial/8250/8250_dma.c
index 1da605cc8601..2dc47adafec0 100644
--- a/drivers/tty/serial/8250/8250_dma.c
+++ b/drivers/tty/serial/8250/8250_dma.c
@@ -110,8 +110,6 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 		return 0;
 	}
 
-	serial8250_do_prepare_tx_dma(p);
-
 	sg_init_table(sgl, ARRAY_SIZE(sgl));
 
 	ret = kfifo_dma_out_prepare_mapped(&tport->xmit_fifo, sgl, ARRAY_SIZE(sgl),
@@ -122,6 +120,8 @@ int serial8250_tx_dma(struct uart_8250_port *p)
 	for_each_sg(sgl, sg, ret, i)
 		dma->tx_size += sg_dma_len(sg);
 
+	serial8250_do_prepare_tx_dma(p);
+
 	desc = dmaengine_prep_slave_sg(dma->txchan, sgl, ret,
 				       DMA_MEM_TO_DEV,
 				       DMA_PREP_INTERRUPT | DMA_CTRL_ACK);

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
base-tree: https://git.kernel.org/pub/scm/linux/kernel/git/gregkh/tty.git tty-next
change-id: 20261022-submit-serial-8250-dma-tx-length-v1-bf627278129a

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

