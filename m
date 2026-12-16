Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391749;
	b=FNZHxido/3bifjd9DxBzUzjorL3EU2nVGSGMbBXnr+QEeEfjVIy9eMy8VFRAPsrJtfql
	 Dad+FE9OTtKpuFvACgMHyB9AcUKm9QjHxGDNRHda/jd8MBtFE/0nF/e4uDLpY7MTBSvqW
	 Ybp9ObqgcWVuBP1nfMS6lqQ7BJFN+atiFW6AqOC5WKIN7p39kNBqVtDzAtqDRjoxqUnwt
	 qZUH+XCIGSsxn5pJZHfrOWsaSury+4rjz+ZtOH7xSd9aGglPZYrKYsTzB0UHbrBRRcV2+
	 XlWytCGEthPLZxKntqbVzeJZrhfStisEwK+dmALnRUT3/vVEc+CnMG76zpVCn1/RRnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391749;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=cd7v0qpF6tzafvJoffaEcuBfB9V7eEc1aMmoGEIb4qY=;
	b=dKrdoR1DeThGjYJNymoQISNpVcmtgdRKJkglM9wzCJSslXPxbGxtirt4fFLwv45lRWV8
	 ECzqrdAN8LZsah1qRBic39Jo2WIZLm/gN+W4XSVjm37mClrQPA/i4iGJ4kIWDOmc0YJ4U
	 tpVkhUf1EeMzerPipaXQ5BEnDsJtcse5l/1KNqnZDKSw9GznKoN5iGTqHC7ND+WRozLuV
	 pRJZXh8u/rrFmv9gkFa8BfvX5IlOYtquY2M5sYl3aD0bgImF8smegJ1Eme7SgWhAkBvB9
	 9RvV4ZJTu87aWhYbU+koec0rhUDEV76XjJKpoAkiW3kUwDxDb0USDrP9nZ/O8LY2ilw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=edLVVV4D;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3FE0606A327
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 03:29:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3FE0606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=edLVVV4D
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-843cf077f10so1286146a34.1
        for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 19:29:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391748; x=1797996548; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cd7v0qpF6tzafvJoffaEcuBfB9V7eEc1aMmoGEIb4qY=;
        b=edLVVV4DSw/uiqBsT/iQhzuOewNUmgwh3tvqAY7CwxNIkbYhgAAG3kvukeTVgyp6SA
         AHGVX+gh1jTbs7VfKnFcdZUv9kqP4wXHT8EMIOUTabgPIwPpGMrJP6fEZhsOnPW+p1lR
         RN3c0uPUmEwY1EVvauY3WbaxPeIz3sDL8vDNxDPWsyY1yTEDZnmbbF8fkGYpBUt/s0q5
         hlwm84Bvgf2QZitYpOWJxlVfvAqNLm5+Ls8WtQ08MAhnHKIEAoPuVhY9laOY16X2c9pW
         2sTqzFJWHWNKMvynA0K0wS1cXw0z8VPoamIc/qfPztjbj8JEj7YwXlAJwINTJhwuUxZ4
         TNUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391748; x=1797996548;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cd7v0qpF6tzafvJoffaEcuBfB9V7eEc1aMmoGEIb4qY=;
        b=pM7mbWycHfoqCoyM+tY4/IzQqZU51HknH6dll7HFF53We2IqL4CFQXLHZoBf2wOVux
         j5wuIU0IjF0esul1GC/GHBIupSZy01+eSZKXg5e8p4fLZsbKGw0ja1X/3VSikpXW2dSL
         VJV7MGOoyhlN5a8KNPV9ypuA4kSBz952yS/3B8hbPkH4dWok1fxmDKNgiwiXYlYX5nQQ
         GvvmbdjPtK/Wlx8z6eekLfS3EEruEyqBfuwxHLnpq04BaFBYKHbRS106GNfytS0hUmRg
         0qZ9brrwyQaHjyabIostOU6/yitTdQX1WtZG1HkZSTrQet+5biRVM9YM4aiWm/gN1NWr
         tTuQ==
X-Forwarded-Encrypted: i=1; AL+hErFtzM/94SOtMJCj3wzrMHHX4vXdX1urMFFpd5h2vOlDJLv4ZRfCxABqJ+J0upxOrIvPMLPERktpU/X7wrY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEkqza2F0cpm8BMPrY6tRiyIsWrJWYgCRawoLx24m6rqFoF6aoD
	68/2puP4rI9MNlPepSy84iB2UZhWJ6x8StHzELVlcxpqP1bk5DDld706g8MUosOBjRU=
X-Gm-Gg: AZFdTZeZ+wGvnqFIK4jWDUPI/yqAprTeaAZTOEbMCeflJOkC+VnZpxhRey42BOvNeX1
	NFho8jEBkDEEurA1P1Z3HyBQN2q22H0QLqroPlGn9jKCHZ4E89dlirLcnEf1CcJtFvf9A8uky3p
	+JxJZTkFGtFwqzx1T7H2ql9hg3ccFG4vf+pl/ibRlX1pInb+xSwwzAbYnH723psJAccZ6xItGiK
	EJQfDjZHVWxh+jzWB4O+wEyPyLzJFEJwRUEw6r40ipB9eYuIVLN+eYumUWqWnFecREV9EsBJemt
	8wAMIdkuP/ZcGAg+ecR7mLrsDJ4+w4VOHf316Jr6jOh80XprnkgkhY/PJ8XoypldMeCZeflRRPj
	jiH77sO5pJ7zh5evUYXmzopIUUpoprsj7FHNtWOM9Ys7KjpQuCJMgXWtxDjxKSE1jQa3x1AOiY7
	NqdZ7pQzikSojZo8CJ2w2f1VS4GwArVRjTUsU07wYNomeexLp/pwwIH+CfG1PaI+4qc/a97CdBd
	Rzba2yAdPUa2OMhqnb7mrwdT6INfpN9z6lY+Z5evn3kL5y5olrGg239dhQUPMn0l1/9YTJS3YDK
	XmTKduJGqI5QvPc6xAkMeKcNpEG8Se7l+pF2EKB0rFabYGqhF4DP78Pxg93BVRRvp1ciVcPK+Uq
	3xIUN5Q/QYiyj/HxPUqAQuwA9yJgmwUHJ1XeKcBvdwX0OyhT/b9qSJ9r7YiXYbO28bkeB0ITTZW
	leJ3ZTM8hlsGM0dqhS6KkegbSA4dJdexiFLh+YmHRZxrZj7TS7wjVY1lN/JudaiENl5SOWRmibD
	NA=
X-Received: by 2002:a05:6830:2b0a:b0:862:b4c2:d179 with SMTP id 46e09a7af769-8661ccd8387mr752184a34.30.1797391747975;
        Tue, 15 Dec 2026 19:29:07 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961e02a5sm4039854a34.23.2026.12.15.19.29.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:29:07 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 20:28:58 -0700
Subject: [PATCH v14 01/13] serial: 8250: stop at the first unused RX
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
Message-Id: <20261215-submit-h616-uart-fifo-v1-v14-1-5236b215cfdb@gmail.com>
References: <20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com>
In-Reply-To: <20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com>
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
Cc: Crescent Hsieh <crescentcy.hsieh@moxa.com>, 
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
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

