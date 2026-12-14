Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237760;
	b=3DBDUeH/zOl5/FxOg4uLaunPYkWyn7aKq6b5LVUs1NWVKGUKc9TWEwpnpZlqvMoi/C7x
	 ideixncNsuNHmflmRVitvrdOXyIywGI+NSMSm8HTwWHUaXHanUVyl6bxw8GUg+XJAHBW7
	 Q6UzcBrRQFXen14bqT0S3FTRtJsiI5II5ZqeKgRSNKJlNH/2IubrUzs4niViY7OV/ghXX
	 CCStfonBqPSz4TjMB2D4EggbRAgHEHVBeHh9gN62rp3Rx5ypiJP5o78ttjfRb3a1yeeKY
	 0nUuGFzCJJuJSjO8yp6vVMNMOyL3Qm2+sWZDCQksfgr+F/TkM6dwnhc3BrQa0v79QPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237760;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=yxai/9fe/MqKas366O2X7q13J+ej6sl5CPG1CLyv7wE=;
	b=JcmVkULyOyXEpDIAMKzlN3z+zC3QCqeZmh6n3mM/NbTPtka3WTTQprsWTy9npPUTmT80
	 6JMekdlpBIp0JNivXgonVpRrEuHG1i/V9XES3JKvnLkEW5VcU1j24CeV7S627kF/0x0FY
	 jE2OjSIxWx2Jw9kxH8S6Up0Jv/513gYx1j4Omov3YhiHA40N8K2z8P61mDsIoFvP7Ck+9
	 x7FO6FzyfQC1FNxcKWgCU57KR5F99L90PsaGiC2B9d6GE/lnn9u1L25gayhexEjq6kxx4
	 rQtQeMGtb1/enk8Vni4N2ja2zX7fpFB9LWWCyB3LNyfe7cJXTywiQLVAKDJiJ8bYTkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y+V6Uma7;
	arc=none smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A21B606A6A1
	for <linux-serial@vger.kernel.org>; Mon, 14 Dec 2026 08:42:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A21B606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y+V6Uma7
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-717080a2d50so4053757eaf.0
        for <linux-serial@vger.kernel.org>; Mon, 14 Dec 2026 00:42:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797237759; x=1797842559; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yxai/9fe/MqKas366O2X7q13J+ej6sl5CPG1CLyv7wE=;
        b=Y+V6Uma7yFrq5mwaEqm1rIdJwOvb6QMJRxrBFLib//IIh8P9XP/PWyBqZcQ0eMasrE
         XTQ6NRIlzTt0FjPNGBWTci0YVYy9JphRmo1nyLUxqLOA/EufS8RhZaLBSsXOdKWmBFJw
         NwXPmTSNSecfwDFu7AGGnUIRPOz+YubJNsHJrDiIbw2rKvpX5upFwwRAVU+6/gBEvrA8
         8MFe7cxeqaP1miNQKVvTLdj2YkJtaL63Pn1cXuZA43/XUKZsCRYKG8HNJVZeG1nBqQcu
         Q3N+4sWsY8bXozgaSle6npGmaAuLfUpx11cYlqoI8TEI5aSn9nEfRjDDGeIy1ll4olhX
         gbNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237759; x=1797842559;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yxai/9fe/MqKas366O2X7q13J+ej6sl5CPG1CLyv7wE=;
        b=lYBJQp5xmgA6Y6qvQllQD/AjPATrYSro1nFejVybHkpWWy/d7FAX0MHlhvt7MCe4y1
         w3PkJ7Rs6LwlmK4NNlqdnDwlas6U1wdPfe1SXlZsSXq0H2UNHqfvGQZ5+89lmwPJuxhM
         gAaATKyoO421Za2yhO00zE10FyD0RDp/65QSM16OkW47zAqHMvutw1eD1bI9yqA/Mfla
         RqY+TbTkXUqw2AsmvrJL7MhfoKsxgLpK7ebUhmGh8u7sRR57Ga4cITYH53Jiw8OQ7wJt
         2VyxFUtowIb9aLSLoTE9E44OjjJAZTUy0p5Jqf1aM6HCb/mDyuz4UWczqnijh95+8zk7
         rq1w==
X-Forwarded-Encrypted: i=1; AL+hErF+29Rr20uaE3nIyVabzA/hEl7bFzplTIPgntAM37hYAb7GjO666ZyDuNsZssqqvKIUeDSMWR22lSM7SEw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/5yDLMxs6soqbTWuUht6BbNnkRhKzW+1UnHV4EnUnP9dqCeoRD
	kaavvOeHcbPIOBC0oMzpRn/n2PZdqXJDVLImUwP8HcwdkdsVDNskFieo
X-Gm-Gg: AZFdTZfNDbuUbbflsf4S9hmksexwMYJTYWYcygUbaZxM2ZSF+SolnRYgAKwHGOhuUdI
	F2v8aJRM2iRxgVyEc4A4fagoy6UZXNs590We0dfO9GaSgP9u6EsBCv6WYtc//KisMyMmXKMiTOV
	iMtM5cCFb8xuwsqCWybRJ8RyxENEGoIAdo/0BpkKTRQYWXyJAp8zgQZQMDYAMsQEmEDgcy5gIpF
	p2KdQvLrUUixs14UvLWvei9nDiJDw4dXgS+5ZALUid8UdfWpEsafGAoo7iyI38IJATZ3oW6F3Py
	9rdaXXncFnC/NSkZcQxh0ESi5qV1nc8Ljy022KlTF7yTE+Vh712NS8WtOO63o0BC5N2VHP8CXbt
	rqFZcrLeMqAeEW45jRsLxuKzc/KQhPdmcuSxzx3zo4OgWYFB3TSPStloY7mM1LazHbyA0AaXhMA
	SqEALL8NB3dWV1Ew3yny+s1mgSh/2D3IBAKk7bjv7oxh/9xydzVjtfxGlL+HcDbwMbtNyE06Ikd
	QukrxpplLUpnPakGWkDcu17ojMwf99fkcXmPbX0bScX8s/DMH6HmkC3cgSfDrTEFMa9XZ9RRqNQ
	L2rP573mNhmROhAoMRWkUOBjyexXh0+UyUvwQpY1uUbMeBM+XKJPjO8+wmvrGk1DjVO/0pgJkQa
	Br2NUmdq2lxdHKaut9pK2ZeO6wvonvCH6a2c1AMP42xwK7EqK7orI093dZdFEhTnuz1qp3Cl67C
	crPOav9mGBrPRGcIkrGzpejXBJI7HmQrrO63BoxQgqAii0pImvcF+etHo0CuI1XEouWAB2EfDk4
	0mt
X-Received: by 2002:a05:6820:290f:b0:71b:8238:4e19 with SMTP id 006d021491bc7-71c621f19fdmr5813679eaf.5.1797237759580;
        Mon, 14 Dec 2026 00:42:39 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5dac5283sm6852446eaf.6.2026.12.14.00.42.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:42:38 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 14 Dec 2026 01:42:27 -0700
Subject: [PATCH v13 12/12] serial: 8250_dw: configure RX trigger thresholds
 for Octeon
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
Message-Id: <20261214-submit-h616-uart-fifo-v1-v13-12-e5ffcdff34d8@gmail.com>
References: <20261214-submit-h616-uart-fifo-v1-v13-0-e5ffcdff34d8@gmail.com>
In-Reply-To: <20261214-submit-h616-uart-fifo-v1-v13-0-e5ffcdff34d8@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 Benjamin Larsson <benjamin.larsson@genexis.eu>, 
 Christian Marangi <ansuelsmth@gmail.com>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Octeon uses the DesignWare receive-trigger mapping with a 64-byte FIFO,
giving thresholds of 1, 16, 32 and 62 bytes. Its setup bypasses
dw8250_setup_port(), so it does not install the common trigger callbacks.
PORT_OCTEON also has no static trigger table, so rx_trig_bytes is not
exposed.

Supply the fixed depth from platform data when firmware has not provided
one and initialize the common trigger table before port registration.
This makes rx_trig_bytes available while preserving the Octeon port type
and register accessors.

Firmware can supply a depth for which a trigger would be zero or too
large for the table. Keep accepting such ports as before and skip the
optional trigger controls rather than failing UART registration.

Select DMA before filling in the default depth, as before when the 8250
core supplied that default during registration. Thus the new trigger
setup preserves which ports attach DMA and their existing burst sizes.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 25 ++++++++++++++++++++++++-
 1 file changed, 24 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index 4cbcb58cda43..88812607ce0d 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -668,6 +668,28 @@ static int dw8250_setup(struct uart_port *p)
 	return dw8250_setup_dma(p);
 }
 
+static int dw8250_octeon_setup(struct uart_port *p)
+{
+	struct dw8250_data *data = to_dw8250_data(p->private_data);
+	int ret;
+
+	/* Preserve DMA selection before supplying the fixed FIFO depth */
+	ret = dw8250_setup_dma(p);
+	if (ret)
+		return ret;
+
+	p->fifosize = p->fifosize ?: data->pdata->fifo_size;
+
+	/* Keep the port usable even if its firmware depth precludes rx_trig_bytes. */
+	ret = dw8250_setup_rxtrig(p);
+	if (ret == -EINVAL) {
+		dev_warn(p->dev, "Skipping RX triggers for FIFO size %u\n", p->fifosize);
+		return 0;
+	}
+
+	return ret;
+}
+
 static int dw8250_sunxi_setup(struct uart_port *p)
 {
 	struct dw8250_data *data = to_dw8250_data(p->private_data);
@@ -948,8 +970,9 @@ static const struct dw8250_platform_data dw8250_a523_data = {
 
 static const struct dw8250_platform_data dw8250_octeon_3860_data = {
 	.usr_reg = OCTEON_UART_USR,
+	.fifo_size = 64,
 	.quirks = DW_UART_QUIRK_OCTEON,
-	.setup = dw8250_setup_dma,
+	.setup = dw8250_octeon_setup,
 };
 
 static const struct dw8250_platform_data dw8250_armada_38x_data = {

-- 
2.53.0

