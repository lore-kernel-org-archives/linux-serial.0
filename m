Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380162;
	b=xMcyybJXPh03EYJxR7KJDSs9ePblT9U5YUDkHTbzlwLtZxiWP+njwUv2lTqEqKK/zTRi
	 l8iA/2Fbuzf13rnVNwsAGe6OdQtBJrz+HkzQvOz2Fa73V2b0em4rdNG33aKC4BUPln3Ex
	 Su73ucNl/r+e6xh5e+XXTrZDDunMo0VWSvVlUqCBX2yGurWkmMY6vmVA7XBuMKxxEkj56
	 C7g0aafF+AhUqHjWMjXlCq4ikYycGjNORfApuxIvGNYHPXV2XnduJR0x1ThQ3LMtDWH1b
	 Ff0S/pgYLvwwlF8CqFfELswoUi8glK0/pQ6KqFz32oAJmlRfVFDkewoNcfnA2l2xkkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=b9iM+6Y+Mu0g+e6w972qhOI7cq5MptWMdd6r3zlJgoQ=;
	b=VZ7b0m/WODJ2Z5nfmIkVV9fwhhfti72hRVmWEzusgfcMVU8OaOfNOjDxt6Xu2UxFS10r
	 KyI8hpEH+tBx7rk06eopa8ddsAR/UdOAvNP388A1lUNOgE15bhR/oipqaxqefjNjhyI5W
	 NE7nU1xexjPjitAk7Dj86fOCK0AN0wvU1AH3rDEu7SnLGie0DKfqN7naiWculfF+x6WQv
	 S42uhJ5oV85byq6ATyWk9fNvCPnV3ImBX9rPf9IY/P/Zjc84KxtkDYqmBw5eBwHEcDGCb
	 XUPJ4ADQ6i0RGlsMLHRMwIJoyKhT6/7H96TRY3pB+dDN9XsSH66UADDUjJZOwrpBWrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QyCu6aXH;
	arc=none smtp.remote-ip=209.85.210.45
Received: from mail-ot1-f45.google.com (mail-ot1-f45.google.com [209.85.210.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6983D60A263C
	for <linux-serial@vger.kernel.org>; Fri,  4 Dec 2026 10:29:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6983D60A263C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QyCu6aXH
Received: by mail-ot1-f45.google.com with SMTP id 46e09a7af769-843b6f8e2c7so1159726a34.1
        for <linux-serial@vger.kernel.org>; Fri, 04 Dec 2026 02:29:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796380161; x=1796984961; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b9iM+6Y+Mu0g+e6w972qhOI7cq5MptWMdd6r3zlJgoQ=;
        b=QyCu6aXHclPWh0cNaI5dktER8EsaSLam4RjwDWEw2H5LmCk0tIZPFjlUhMVhRX9Oi/
         e3//VvBASKSGBRdXoi+at13ru8e2c7w2YK7v5rWaVNxuN9g3OB5Iei12w9xa/nmsuXbo
         wPrHYRUUkgbYKjIMHWh5a7aCOqt0sJY0XgzxOFavKM4aK7/uwyEd9TNieIRwixLtFi/+
         KGGBQwwQwKaavRfLI+koi0y2anyRp4qP08CtcEuMWdNPSYRkHWDGt1GFgAuO7fXm/g9Y
         wcXmhM1UZQYxpDWiP/hTwIZMpGKMBuCFJSQlP/jnvXVvXhya08DCcmPyImLuyM3EsSul
         Y6WQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380161; x=1796984961;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b9iM+6Y+Mu0g+e6w972qhOI7cq5MptWMdd6r3zlJgoQ=;
        b=0vU7qHfNTDgNfHxw2PmEzdEJShtxnsYAbfPeunCSOHh7mSY8O5DyIf0R02hVVth1bu
         vvAXvhps6z1i/TE5Iu7y2cKVWYRxvlUhs8JGHVfWOXOxsYS3bkcKFOW5mnypnX+sb5ML
         JUqcbYOOKOel41ewHATdh4UTNiyDbMV7FMvQPCw/RUebMbsmAxr+j+p30qzT7+JWJZa7
         /HrGOrVs/gGmAV8bRiq4CqRpRnLx8VF+X2gXx3h10Jll9QDQkBk3XZZrZn+waVwapK+F
         p6YdzyOf11SpkggrgQJMOJQDPLURff11MtRNjcX9L0KFVHMxOmbFf6tM8QdnZsa+3o3/
         mw1w==
X-Forwarded-Encrypted: i=1; AL+hErEg7VCsR/gexEuY4417hwJ0u2lFH3LJflIUB1quyZ+MgREajnFsrjVZB/3/8boevB0ARZBV3mXstcU9XKA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/2ieNmiIwvSd9qSMXi05XDe6gUsp3nfYnMFurN07HUiuvsgZLH
	8t/vES603sw7ll0/t1hHrbOX/B8noT0o8aPsi42PAuY74lBWlCBI7GLk
X-Gm-Gg: AZFdTZcnyxzaHyLLTyXbOsR+pJEnMV9jsUzqUzVYHxwtD3Q9pRdy6L87vKE50T/MNDJ
	8i88aP/uUmHtVA3g2uusbplf8ZdE6RkrJL3BQbfsNwoB26MXMW+agvjGzkwcwxy/EhLW8dCQMHu
	1izmIczgxkE7u+gbDSyR2MkIXpPD0TFZofVXJ2tNA0AuMpry0iihXLS9wtSc5FRkit6+uKuJZBG
	rc9Gq474zdKKX/zMKB+j/XkCB+YRkEy14ivfhbPloao4k/dVUnEZVJQBT1+93yVjeV7lkEIklmn
	U+7JbHbDrYWAnQaC11m1vC01xKGL8+xbyDfrK5ISFX5W/JgL2ASiYOSRwPLMLW+ubUbWKSmA09n
	wQGnNlYUth9E69onE6wLIM8k+kKwirgWuT2A4CE+oOf/fU3iTCoRh0hEb7FcJWnAqU5Gm1OSF0u
	HGHggZ/fhYD13DADfnig5GOC+UiN8wJWtcvQbXjuigcPktfUuZ36DNEE1h70mdCc+gYtPY1xBYr
	zIptVa74NLO7uNM5evrShahut9JHsvJmJSGZnHm35XxmOe+DiY7RFtgZetGSoJ1sInaILTQkvVm
	aGx5pWIdVbQPKs0QFWYt/VK2lbEWOL2A2/FTdb+qPnRV63njCtNNkGEo0VBguShFU0wKrlad+G0
	iVUDMBBxtuPS6O7lvCWPUuOJvILqvp1xaV0FcB4MdYQqAs0yf7ovX7axW6SuqP5hSoEUkLAJ0gu
	Zcu2xaeKvhCq/IMY495l8kD7NNctSmnkgsfEewh7+vTwCh58h5NseMyg==
X-Received: by 2002:a05:6820:c608:10b0:71a:fcbf:2472 with SMTP id 006d021491bc7-71bf1ad714dmr894890eaf.13.1796380161514;
        Fri, 04 Dec 2026 02:29:21 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fad14sm1747533a34.9.2026.12.04.02.29.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:29:21 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 03:28:56 -0700
Subject: [PATCH v10 11/11] serial: 8250_dw: configure RX trigger thresholds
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
Message-Id: <20261204-submit-h616-uart-fifo-v1-v10-11-1a9fb4f79635@gmail.com>
References: <20261204-submit-h616-uart-fifo-v1-v10-0-1a9fb4f79635@gmail.com>
In-Reply-To: <20261204-submit-h616-uart-fifo-v1-v10-0-1a9fb4f79635@gmail.com>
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
index 466fafa0bddb..3ca5567a707b 100644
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
@@ -934,8 +949,9 @@ static const struct dw8250_platform_data dw8250_a523_data = {
 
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

