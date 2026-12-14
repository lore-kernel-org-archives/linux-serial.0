Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237752;
	b=AZw6YNpZXXntZf8dbN1tE6Ah2wMq4Z7g8M+UqsMPKn1tY9Zyv/s3iAkXFzX+/TfIeLc4
	 lAxPep08yesRWse6nVcVVI+P3CutcNaTZpRyYYOY0Wa4dIwW1q4Cbp8hExDb/IG0Mqxjz
	 RfHaMgotfH/b1iO6mYKvkSHLfKZSwcjA7KZM8dM4yzoyOFkE0qKBIrGR9bjtEmkXSwQ8p
	 41VNTD+jQg/r+++91N+tFLPs9j7i+Ortjp5dFbOvaweiRITvY1/Oz4JxcAR7KfHmYGAWL
	 kxBSl20aBx72EekasjzGLXKpuvkLwM8N88uWPB4+AQqj27bXn3W6Bt7CqLe803qjQCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237752;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=+0w8CHjt+JEipzgs5QyPS4QthP6PJkW7iWvsi1O7Y70=;
	b=nRWPHru8htpGuhpCJjZZi93Q29aAAARaA/edSHzjvLVvMtY0NM8l8vACgey1W/OdlN4c
	 0+T1dx4r6hNZBcVH/gS76i0jnNc/r6qix/TU03RmoF3YVdeLTlqnXOqYSBCDbQiyH85BD
	 YzWYitaEdw/b+rkZyZRZPA0LmodPQcSlROVTzrXJRT0nKJ4vzhUczEsbWxqdsDDGLHMtv
	 oFeV1ywdRQl0yiiPHI7vI4Tdyxh4xSQumcx48mmYlV9ROKdIsxGuQQDADxH3Cs13Lqevy
	 gkPSRT6Llzwy7ZZyRDLdqNhiLhTg1B3j4PxXyyWtXJFQ95mSB4Qnd+NsplR9Bj2ulOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="hN/4+1Wb";
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB01A606A6BB
	for <linux-serial@vger.kernel.org>; Mon, 14 Dec 2026 08:42:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB01A606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hN/4+1Wb
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-86448194350so1728689a34.0
        for <linux-serial@vger.kernel.org>; Mon, 14 Dec 2026 00:42:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797237750; x=1797842550; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+0w8CHjt+JEipzgs5QyPS4QthP6PJkW7iWvsi1O7Y70=;
        b=hN/4+1Wb0jBsnG+oGU+5qXUzrhOD62ExE3TcBX7zmL6UF+X1OQrXNeOy4NHaSj1fct
         N0WT/9FtxlXvUA+T4n7tIBuDub0fwGwmPWNj6nwvGluPl4avXwB3wR912Ki2h4+3mwuM
         t0efueztrVEUsQYm7rmgsb4PWPk+zr04fhcXAQcFZAfC4ODTml+7VTGel7ZzdJbqfmDo
         Cr+WEg/idELQy49lypH3oPpZA0efeFHLI8oi8t6VxLlRyoXgj7zQ+79DVtCCktQu5dMG
         H+LGYNloW+bG+31ztBN5d3KTZnDvSL12yz8teM9gK/hB3ZRB+9ZSjgwkDvlx90eKA8a+
         mIdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237750; x=1797842550;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+0w8CHjt+JEipzgs5QyPS4QthP6PJkW7iWvsi1O7Y70=;
        b=hWu6pK8JNiFQgBZhzwSxoZcaq32p42Zv8DzyRFCzdcXZzEYjzZK5ARH3kogCg47Fu8
         R7M7uRXKsT6duAyBUx++3itPuD5N+w7zmnFTFH4GMIZ8BTP3FG5LuQOamkErVq1R+SBI
         iIcc61MAdwqvq2TyBV2XBDRAOHXgZ/j6cBi1T5lZHV2mhnFKHWrRcEtqDvvjped1yzr0
         uXuPJ6R0JwIduhA6zwLWC7hdU8qf8HlabwoJPBayA47cA6PoFnkj3EMsF+tbvI8yL/yd
         972A88cd/unu4jFF5Pm9k+1dsnd0x0iotfQ/mHzaNQVQR+E66NtcdnVB/Aip4KIYiIIP
         Sodw==
X-Forwarded-Encrypted: i=1; AL+hErGfSpwbR4rKjd3QuxSbulIWUfxTawzK9cVhviKOFnY5yxi21V8L4URrYJyspHMYsTPpY03v+UWHXIkObhs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+tAJweRZ8Yknh/x9IoCniSmOZLvHJq5iYbEYsJ/zbfrSxK8vge
	vBhafN6+yaHDVPUARZOGsBr3Gb3NUG7EEnPqwmMg78vakYmEFKRlax5d
X-Gm-Gg: AZFdTZdWFIhwkqIew37OQvvnhPfojf+2yi51ojgDXb0g43fbPAA2qon1bXfwOg2JTPf
	yhXiNBdobJRL2mABrqVrgocfiuDlRevb0PvJJfWnotZznkKOds13gUP/gY2j/kGK6RL7w9s802k
	lwX9RxDFI75eMlHtv36yqhAtDsagCLfJi0mK2ENdQm/Dyr1gqDDhcVdce3gz8y4hCsvEsF2l3ks
	mVlrzJ2bs+3mVNZvIulzSoyS9E92QddY2uI3hDIUh04FD/UoY5STGIK5dDRT9aljYPZNYoOIVjA
	C7DZiIKRaPV3YpHvaPsiiHa8rnmJv66BEYgBHWIa/WcA8fGonRNH0Jng7kAbOLeA9BMa1Fdw1VW
	fgdmFzKH0u+Gs4zjPtNEi5okVzaC+7OXmrOBFGynsok0NZvt9SkN9C3O/rIp/02eYjU5PvKvHJb
	14qAoQ995tJr6I+WG88QS30sBJcoLQfHsuneZD4EtF6fOfZOlGYKS2oQLyu8XiivcASG6lPErXR
	VLN5x50hsfTbNQj7kpfpA6Trx0JYLjM8I7OxWFNVIV+TE/simDQAKEXj3KZ4vGjaw/EpGvRUSOF
	lHNYb8AkpgMB5qmfAvy07W65DebejtgSz0Kk8v33EmkpRQScmU16ChPnI6GaliFIlyghJhztmvA
	Zs8y5EbSgjaVirUQSH/7s2jt7NyYQEqDtApL3Xwp+BIKNW+E2LYeVQdNkrgUzKaYTC8A23pqhWC
	HT2z/aGx8He1PQekJjEtXSGh6py2uqoRju4FcJglQB7QomJI67FCIR3wRVDUFeVKDF3Gb+NAoon
	Iuw
X-Received: by 2002:a05:6820:290f:b0:71b:817f:63cd with SMTP id 006d021491bc7-71c623f1cd9mr6125976eaf.56.1797237749953;
        Mon, 14 Dec 2026 00:42:29 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5dac5283sm6852446eaf.6.2026.12.14.00.42.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:42:29 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 14 Dec 2026 01:42:20 -0700
Subject: [PATCH v13 05/12] serial: 8250: share the RX trigger conversion
 helper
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261214-submit-h616-uart-fifo-v1-v13-5-e5ffcdff34d8@gmail.com>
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

Drivers can supply receive-trigger thresholds through the RX trigger
callbacks without adding a legacy port type to uart_config[]. Extract the
threshold search into serial8250_bytes_to_fcr() so those drivers can use
the same conversion as the generic 8250 implementation.

Keep the implementation in 8250_port.c and share it within 8250_base.
Include the unsupported-table check and preserve the existing nearest-lower
selection and highest-encoding fallback.

Suggested-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h      |  2 ++
 drivers/tty/serial/8250/8250_port.c | 15 ++++++++++-----
 2 files changed, 12 insertions(+), 5 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 1f4f66321d41..c3fef712d42a 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -73,6 +73,8 @@ struct serial8250_config {
 	unsigned int	flags;
 };
 
+int serial8250_bytes_to_fcr(const u16 *rxtrig_bytes, u16 bytes);
+
 enum uart_port_type {
 	/* Internal 8250 only */
 	UART_PORT_AIROHA		= 124,
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 39e86b3d6eb2..9aefdd227251 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -2984,17 +2984,15 @@ static int fcr_get_rxtrig_bytes(struct uart_8250_port *up)
 	return bytes ? bytes : -EOPNOTSUPP;
 }
 
-static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, u16 bytes)
+int serial8250_bytes_to_fcr(const u16 *rxtrig_bytes, u16 bytes)
 {
-	const struct serial8250_config *conf_type = &uart_config[up->port.type];
 	int i;
 
-	if (!conf_type->rxtrig_bytes[UART_FCR_R_TRIG_BITS(UART_FCR_R_TRIG_00)])
+	if (!rxtrig_bytes[UART_FCR_R_TRIG_BITS(UART_FCR_R_TRIG_00)])
 		return -EOPNOTSUPP;
 
 	for (i = 1; i < UART_FCR_R_TRIG_MAX_STATE; i++) {
-		if (!conf_type->rxtrig_bytes[i] ||
-		    bytes < conf_type->rxtrig_bytes[i])
+		if (!rxtrig_bytes[i] || bytes < rxtrig_bytes[i])
 			/* Use the nearest lower value */
 			return (--i) << UART_FCR_R_TRIG_SHIFT;
 	}
@@ -3002,6 +3000,13 @@ static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, u16 bytes)
 	return UART_FCR_R_TRIG_11;
 }
 
+static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, u16 bytes)
+{
+	const struct serial8250_config *conf_type = &uart_config[up->port.type];
+
+	return serial8250_bytes_to_fcr(conf_type->rxtrig_bytes, bytes);
+}
+
 static int do_get_rxtrig(struct tty_port *port)
 {
 	struct uart_state *state = container_of(port, struct uart_state, port);

-- 
2.53.0

