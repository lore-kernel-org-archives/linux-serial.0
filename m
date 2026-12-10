Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894645;
	b=DE3ZpNSCA+Gkugr5oeequ9mBZiQAY7KFShKqNzQKN+5WIxO/vITnm1seHobMD4yy2Y5x
	 17IqH8Mu/eQ467YeqJtB4pyKZgBDEBR9ghfD8rryXnJHn7N/cYNjX5+Z0xfirJAtZ1oUg
	 DfWCSLHx9S9xnI2fi/sa4PV3CH2k2TA0Xi90vsHEJaDxWAYPwBrLrO8HKrFrK15jKtun7
	 UHbtKghoTDEUvlxCYrzMBrl42Hym5pzAC4yfPwMDQTrhPvaIjwXJXnb9aKdmW8TWAzDiq
	 ztZ3Y8U5zPRu73ccjdYXAtPYmXgZaN7AgQEoZsH8NuqImd/hXb5BafYJhADkPlO4nLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894645;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=A1bZOCjcto4VnaxnhVEZ8z2/rdDDqGqQWUC5xnzkqLg=;
	b=DuCTJSDDDAB6L7zs7ArkTP1maIShRNEq+2X8G7ynPf8WkwNr6mIHkAhMRLWtvyA2++xt
	 iri0Y4tRYMHd4mkOs6b0GhoEcXF3Wq/7rs7G/tMdy5X+Vjdwmas/1tRk9UhhxKKZwnVFs
	 7AGWZ/QFdr+5ZGzeogsXUhWT6DUdh9Ke0dVp8uApzqz27Q8BjlWkAJVzy5zGlhvOsLv2M
	 o7YDqEzq4z9OiT7QkCloUKxRpIv/Si8U+5NPuLiImVll3yU8LHsi3zVpIHVV+qJM99Ikx
	 B/vtthQw2QlwUcB8ubx5Ney2o21BLhAW9il/AIl5LEcH7OzdEhld3RQanLdlz/8IenA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XyRMpRMJ;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 436AB60A262B
	for <linux-serial@vger.kernel.org>; Thu, 10 Dec 2026 09:24:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 436AB60A262B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XyRMpRMJ
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-8629c7cc36eso1177884a34.3
        for <linux-serial@vger.kernel.org>; Thu, 10 Dec 2026 01:24:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894644; x=1797499444; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A1bZOCjcto4VnaxnhVEZ8z2/rdDDqGqQWUC5xnzkqLg=;
        b=XyRMpRMJD1mhyZ5XujfXa+doYpKqNZgkBGMl7PDpUaqDdRGHzNTYmsukBUDbtEuBT8
         w+ZLSnQujSR0EzEOPiJIOjCjefY6xYG451P+l/MkcZrkZTox6TiZBA0ZXHxmhiX5lL/k
         ut7QT1MruFgLBA0Zn07u+fKroCo31pS6O6BU7T98oY4Ovj+U/Kue20wboG+mh/M6Vs1e
         YX4fgzIHAvporC3YEn/u9k1UGeuNTpSE3inugqpGxpu3PtK1X2fNOw9ke1MaGh+HWza8
         2oZHOW63vH0ZIRzrfR9qYLppt831tQm1RWHyS69GLpfFkAZSpM1+2/au4+J/qCf+iTbt
         z22g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894644; x=1797499444;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A1bZOCjcto4VnaxnhVEZ8z2/rdDDqGqQWUC5xnzkqLg=;
        b=0FIrbShryu6NOtlQKMlxawd9BAaUB8q+7Eqmx6xDZiwYTl5gs0VqmU938+SI3BJp+6
         RvgVFlWqlU6MiyJ0xXvsttNUwriKSn50S9jbC8m8oOVC3IrLJxk+TsVafipTuotk2U3U
         U6z1IMY+q4fnW3lWdSMcef42zenIUS+mRgzWvSlGOg2M7JXCaJa1ME2te2VqLEvrTmVE
         6jqL21KvkJYGZOy3QqJ7n3VeaZOHsohjmPV2yQrS2rIjq1xggdDnN6Rs3/EJ8BJgMNga
         chT0Wr44BfJNu5Bmb69uTEXGsVcOwFrGTVxbSDfe98zPJd+xH8OfQoLFDugNCAxymenN
         ii4Q==
X-Forwarded-Encrypted: i=1; AL+hErHgj3eYYaermulmdLs/C6WwtdHPHFhPi7Ki1ASu7k+dg3ebqNNq9qPXEwtuU+38yhJy4dgDW3f7zU7rchQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+yrrbKcbXfc6qWapgBrdTOUHqC6Y5pybZX/EbdkCkzX7Bhuqm2
	YC/exZ9KxTDHiDyUE7ZwcyltxiM5QdgcPmzcrCrAO8qMpd1flb4tQvSi
X-Gm-Gg: AZFdTZcr3ol9nGtHJOCTSXVOfa6VzqWIq2IKXb8YHiCpWu+P9Up8UDBFu1ICeh0Dl59
	2SVPd/smNgbb+lu1U31b+FSRVmRpOw3cX29WgLkiKCblnUJlk0q+pl687uOu8d2g1EOIwWbEc6O
	HRsoPNgU6wdBo+G2OFyoAUKXIUlLDytskjROJ3jbWUN8vJlRtpCnaRv30p25rUSN64Z44kJV3Y3
	w1RzpZrFjFX24uGqpT1B9Ao7yOBzby8FqBrYdYops+YK+3j3T0rNyUTl8TeZAazIPseaaFPo1ty
	AvWJEIZE3OOnMxkurEExwbzUS4Ij6wzMo+nTI4UhC38ZWa9H8kW+h3zozQTLycsmCq4TrFzZ4vA
	P4P6/UyawyRTSoxOiHw+9Fq3eJP98kdfyYTPTRED6OfEYUa/qA69b34F6Ql6kUR+Hgeogndezl6
	3QS20H4IAdz0YCysio40PPOVmk/NaFj7u2/Y/VqY6Mss/CmKC0knW916JVDKv8jpx0W4gq4y048
	BBIr7CK4ePn6Kvf5X0Q8h2S5+L17gS1JMjrw9Gp5rs8LE/HyayASHe51Bwo4Fox7wZ3+7rOes+K
	F627oersB16IHG2OuIM03OvFTVmwKUU0XVCMQuycx8Rx9swrG2G8C+O2+tSwJ3HonevZQJO5GLf
	8gPTcfsCcl+IgZ5sh/tnmBPCMRAhhwSilng070Aql4ltSFBPBCWrKiUoR1AyDstopTIByA35zj2
	4fEYhGIEOK1dGl/whXBzxB5tGbw5VkuHT0eIXMsisEWa0OdmYrLuzQXF01quXSi5z+KTzHfhy0q
	kw=
X-Received: by 2002:a05:6830:4492:b0:85c:4897:f2ff with SMTP id 46e09a7af769-8643c3bd64dmr4566989a34.25.1796894644220;
        Thu, 10 Dec 2026 01:24:04 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d55c418sm4588915a34.3.2026.12.10.01.24.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:24:03 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 02:23:10 -0700
Subject: [PATCH v11 11/11] serial: 8250_dw: configure RX trigger thresholds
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
Message-Id: <20261210-submit-h616-uart-fifo-v1-v11-11-fe3dc3b3570c@gmail.com>
References: <20261210-submit-h616-uart-fifo-v1-v11-0-fe3dc3b3570c@gmail.com>
In-Reply-To: <20261210-submit-h616-uart-fifo-v1-v11-0-fe3dc3b3570c@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>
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

Select DMA before filling in the default depth, as before when the 8250
core supplied that default during registration. Thus the new trigger
setup preserves which ports attach DMA and their existing burst sizes.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index cbaf712afab8..ed1471da648a 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -663,6 +663,21 @@ static int dw8250_setup(struct uart_port *p)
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
+	return dw8250_setup_rxtrig(p);
+}
+
 static int dw8250_sunxi_setup(struct uart_port *p)
 {
 	struct dw8250_data *data = to_dw8250_data(p->private_data);
@@ -936,8 +951,9 @@ static const struct dw8250_platform_data dw8250_a523_data = {
 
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

