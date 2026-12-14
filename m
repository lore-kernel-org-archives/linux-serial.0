Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237746;
	b=IUhLagCv7DfNuBftu/hAaNTABmHnhKkIKlwDJMQiFVV0vJ72fKLA++Lg6/w5gc//KKj9
	 m6JNmjW7aAkWJZi3mcXK+rcZJUAYBepm4/WvdkJ/+ND5k3FNXJeY5fohTHNaE8xUsHc6A
	 770p0DTk/b8U4a0eD1eq4rHqyI3Bh3l+/Qtwti/Yh+FS/V6AR8mYuWPrxGA9U4mrJ2EIV
	 227GNA1mkwso7hUY2dsQnD4PlrL7whzgYjWJ7aYBOS/PLeXvXxv5NH2g0sH9G0ydRlc+Y
	 qoEVHUkjBBpCR0estvdPSnWnClNc9Zb8iYksjsGtLPYg3lJ3s6SnHqphFvo+1hrj5Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237746;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=cd7v0qpF6tzafvJoffaEcuBfB9V7eEc1aMmoGEIb4qY=;
	b=QvtQhaxjY6lAmA5A986fAUxVCpnGj8wI/rsQaRBweRL5OHIgBeJkN+aaJlC1lpp/m1rJ
	 U+9MixLCHxTOJD7pvj019hN6ia8pr0Npg54Qhvg200phtN18EzZhTTn4YC2ctK1axrLrU
	 lEqR4LkSPRRXdotLIr0azybPHEY8lu+4rDhdHXDqJrmIofcz8x/n4EBF60c4B6zdGd2zP
	 Ij7teu5WwMjjpbsubpEcccGDSet5jGh8up9no1mK3u+vmp6KkDBGcrXdZiqeI6pIQQB9u
	 1Hk90Q1wGTthugL08CcUQp4fs4fQLq0H00dAFMs60P1Kn5C55CFMVn4P8TQzzaJE6SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=odmyD4Vz;
	arc=none smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3721F606A334
	for <linux-serial@vger.kernel.org>; Mon, 14 Dec 2026 08:42:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3721F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=odmyD4Vz
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-71af0656bedso1832861eaf.0
        for <linux-serial@vger.kernel.org>; Mon, 14 Dec 2026 00:42:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797237745; x=1797842545; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cd7v0qpF6tzafvJoffaEcuBfB9V7eEc1aMmoGEIb4qY=;
        b=odmyD4VzFL1N1lCxtlNYdqyVzStVdP+N7JuqZ13lB9sy6xg4meY2AMH6NMaxPo+UFu
         pj1npUuJgbRwR6dNPzoh44eM8vkGf6KakNxFL77eLKTzBSXun+uxkLUyqi+dufd8ZuWN
         ko682OLIlidB49QTJtRl9qEDGp7fxvFeH1tZpmxI+CFbVsciFuu6k98YTuO59UoG8j7t
         nyCHTKUiv0QgS9zpk2k1zpT4niWM9X838xegRJseAsXkG1YycZFG/cEt4quW5d9If+AJ
         eSYNiC0gpz2X8nzRESe97Au8Ex0e/l6ZEHMHT6P9Hevg00eui+ux3YYMopfHz7KSXWCK
         Dk+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237745; x=1797842545;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cd7v0qpF6tzafvJoffaEcuBfB9V7eEc1aMmoGEIb4qY=;
        b=mP6XGm2immSmQkSWUJOnyeUUiSJS2uzKp6clC58d+qZZew0vZAgjxxeKo6AfdczNXa
         xxVlMvPYSg4wlBItd/u7cRa1yVnVI+nDk9LM6WGNwjDSjepyUEB95KrcbKILtARUZqqC
         ZObDOHPLC3LDyW43M/NuBC2MSOT+z2jmE7AkB7b/7NofrbLwyul0rJWPJBE+msucpB5S
         JS6azZyjRn4lqAZZcpMA7t7Q/BoHCDlDC5m+pTvL15WEEaDwZkBF4zHYYOO5kCNOekcv
         8hRP6rZ6d0kZmqLVBekptW6DBxpj57JhXmit2wp+mqGKYRIQLjxx6UWed2cGXrmMPj9G
         QhBw==
X-Forwarded-Encrypted: i=1; AL+hErEROF25JQ7BQnTp08tzO4PkFcwMhkg+1oGyVH92QEq/joEk2cYDgtX8FqOaB0ktJeb3z0BWzYUhibv6IQo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9X6nm91hbIVYDr+hajhqbd31WRMDxCj+Ww0zQBmCV8wXDqOlcw
	1cB4fnUXT7muoVcADitNfJDNjbWYoyIOkh/JTfSdi0oVjnSYl9dxmRi/
X-Gm-Gg: AZFdTZdYEJcbnP6eQp9Bc+BEuo368vnBjvR/Y+XadTIri4EkVyAVuum5FcYHwMX/350
	LOofenm79imXt57+yfVSFscxd/CO+UlWQrg4QjBaB5jLYn7jtPDS8TVrZytdyDk76Nhbx3EimMs
	Q5YFR55ndFO3ZaWufKAv2zdT5U9pmy6DZdndf6+4WzfByOkUsall1j9KGJKTcg6ltC1BGh5a5Py
	Ui0iMzwNS9rI/o6mbbCvwTxElxtcHu/jf7DHdAkyrYHEDyOIwu7kMAQTPXznaz8CNYeRoX03HbI
	LsY2xnUMOiLVImEYXASbgZoUJyKVV02EbNEpWCU5O4AKGLY78qP7BZqp2gVF/8OeWZN41rsU19u
	44iAaTuwTDqy6vDXE39/qNACz06te+FmthF4YuI4Ml57YiiWlQwo7fItQAIfRUb5ci87DLuifYj
	W8SKlpqqJ24Qp/mCMqHTLRriC2NlpPCbwtbEWXLG2WUVuz4sgUPvyRg6NiCt+g22T30154+TnLv
	RmK8lZK0htejkr4JUntKe+Hb9w+4T5qrGUQI87f5qwD6ud1w4DOjG+zOpkxba7WgZToUWKAF7bt
	2Y7+jeg6rC/zGnUlSKMDrseAVzAVpGymYc1/uvIW79RPcfFVHlGRjjqaN7ikArV9OY1KVnFU9WY
	wPko1/e3dG363nM7xY1jrNiQIxI7Tweanqd0r7i9R2T0nzYufH86Qp1USDZ9DxX+Kl6EbuzS6TD
	F3msbshwJFsA8GaFVapIwuruddNfNOrraksliEHhj2/FEnIhKRFAPkRzXqUodtoQqzMcFSnMnaG
	pPZ
X-Received: by 2002:a05:6820:1ca9:b0:71b:cfa4:c1c8 with SMTP id 006d021491bc7-71c5fb845c4mr6911301eaf.38.1797237745151;
        Mon, 14 Dec 2026 00:42:25 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5dac5283sm6852446eaf.6.2026.12.14.00.42.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:42:24 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 14 Dec 2026 01:42:16 -0700
Subject: [PATCH v13 01/12] serial: 8250: stop at the first unused RX
 trigger entry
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
Message-Id: <20261214-submit-h616-uart-fifo-v1-v13-1-e5ffcdff34d8@gmail.com>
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

Writing 4 or more to rx_trig_bytes on an Airoha AN7581 HSUART
succeeds, but reading the value back returns -EOPNOTSUPP.

The HSUART table defines only the 1-byte and 4-byte thresholds. The
search skips over the two trailing zero entries and falls back to
UART_FCR_R_TRIG_11. The getter rejects this encoding because its
table entry is zero.

Stop the search at the first zero entry so requests for 4 bytes or
more select UART_FCR_R_TRIG_01, the 4-byte trigger.

Fixes: 92a8133c44de ("serial: 8250: Add Airoha SoC UART and HSUART support")
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_port.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 462441237a90..0d7ffdedf339 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -2993,7 +2993,8 @@ static int bytes_to_fcr_rxtrig(struct uart_8250_port *up, unsigned char bytes)
 		return -EOPNOTSUPP;
 
 	for (i = 1; i < UART_FCR_R_TRIG_MAX_STATE; i++) {
-		if (bytes < conf_type->rxtrig_bytes[i])
+		if (!conf_type->rxtrig_bytes[i] ||
+		    bytes < conf_type->rxtrig_bytes[i])
 			/* Use the nearest lower value */
 			return (--i) << UART_FCR_R_TRIG_SHIFT;
 	}

-- 
2.53.0

