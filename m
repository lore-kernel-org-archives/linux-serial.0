Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237758;
	b=usq05PI87w79hTPxWyurdDCscmxuB9iYo1DLJOF2aClubyn3NkA8bz7f2BOTExh7Bdo5
	 SVCC1RdBlD51YotLaYfG9n4WutC8qV4+48PBxwwy1FT93x3OAR8WKisMiPwE4JLV1kZcB
	 zcC/2+IOBQlM9JcsEyQqHPR/j2rclhkRw9sl6Me/QS0utf9mPNDOHvKfOBbq63ZhfcLTz
	 3+9aBY3zNffUBCqKyu/5ko1XTYRA/tsDlefdE5tPcgC44YKGDFm1nAJR47csqUG8Npj1m
	 h2+lUglmuP7GTmf/mYc3ZeRDmOPGN4qfxIW7/nfZzRkpciALAfZAnL9JTJiP/Bi/KnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=ZsGYkHSaF8D1INVVG7IqcJD0MRHplG6cSUzvau3umEk=;
	b=OtsSTodW3ei9hOVUUY2jy8B75WjnFWWVT74P/LMeY5qLU4j/iHBtlDjXax5Wa29azfPk
	 Z5CgNWBFK3SrI78oxRqJ8d6tOU1hiCaPgEmgoN3NaiR/b5YsTdnVgLPcxt6c+tITgdPzd
	 jvmlsAVwRBxf/pZVXvM8jMPqvs4C/O2c3d/fDvtUCFph6NpfVZoqP31Aa1iYj4QXKe4xs
	 +BtqRz1NW2ltDhUpovo7uegj/1R6/qAXGxXz/Sm7KOzkx7cibGbpsYeSjKhdyzecJ8fFb
	 RDAV5T43HMpQi+QOZe5R4SUuemM1ghsulNOxZd1BboX9O5U9A/ihkd6ZG9srfSodfsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y4GNMUD7;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA32B60A2620
	for <linux-serial@vger.kernel.org>; Mon, 14 Dec 2026 08:42:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA32B60A2620
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y4GNMUD7
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-8643d4fae53so1303965a34.2
        for <linux-serial@vger.kernel.org>; Mon, 14 Dec 2026 00:42:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797237757; x=1797842557; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZsGYkHSaF8D1INVVG7IqcJD0MRHplG6cSUzvau3umEk=;
        b=y4GNMUD7o+XllUp8iYwPgXU42kKbJ2h8zcJGdzJLGasZmYLLlVlmcnCs8ZhP2OdSzr
         DrKGP4cT/2V1du+gnFL5wa6sVMOem0ooww6cbo8iBTRQmpBuCrw3C5VCk2zyWmKtE0kA
         dzEqiSAMRYJOEdt26rbR1vW59AL1w2O76X8Kh3D5EWG0T+iXqDrYVaIU4FddKUyeAj3v
         nD8B7xw3QLHUKiFbfDoh3jiKSMn8h/2cso1RGwdv45r+YCwKLErJmsWN9So+zJgrb5hF
         Plk5+Jofgy9bKJG4y6OMJEHzyuXeejgO4I+kLwQNv0VG8vpag3F4RzZ2E9upXssyQKYR
         tyRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237757; x=1797842557;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZsGYkHSaF8D1INVVG7IqcJD0MRHplG6cSUzvau3umEk=;
        b=aSa8ajUFXXhoD6cO/awUgHFTyDnej+t7mMnq9NvsHeLtmd1z8b7KDZZcHSk/0EJQc5
         +DEBXbdmObmMqFGMmHPbZJOlW7fLWB65vWYYOe2nwyQwQV/d7JBcqA/AG530KYmVt1Wo
         NYW9ODoDK8jDA0y+8plmQGrGPCx74+7c00wZqHeKSue7kPtaYveD+iGCyEdWunZCXHVz
         mO5BowSfUak0Ihjk1AoczXbJzgQlXy/MJ4T/e7e00gWWrcOWu6+ttX+JzFpHbbMh0mCq
         EOvLiFgeZkQfTt0kGZ6dD5Lnu4L8y20MZR5R6mNkiM28msDtKUyyxHLDACvIjYzGAcnU
         mqSA==
X-Forwarded-Encrypted: i=1; AL+hErGb7DDepGGVqwl3Aesak364CxcxW0NV9iEpDCkXp8lB0CIpir4qdNP9ThSj+qTNclLifU1G4Mg9cVmU64A=@vger.kernel.org
X-Gm-Message-State: APuU4Z/mDIVrEQUf3kop0URT4R4sCuVfLeMVe4LY6EJxeWZLuAZrc0hr
	DsdY73sTtGAlD6cNrfTeK3xJN9vkDW+ddDUenuo04Pw0iwCKXwRPeEWr
X-Gm-Gg: AZFdTZeyIatheAre04neaouY4YtnJChVn8C1Y/zFb4uw2a3E16LruqfTFpG1RjCHuz7
	XkM7fLrY+6fiXnhWNJ/B4luOySOcQheuNbQRB592qI6crGlPE1+fKELBd2vrg6ZPwgcQCJHW4CR
	+M3aVOJkax4mfYTHpbOxnw3+vaay57CZrREq+BGbHYBHPZ+7mBUEugDCtyVPNk5AHjCcLapt2rG
	1W++GO3Yb6DDEQ+n22omk0keL68gqDFBDYKxCouiwT+jXFmp5LnKEkLL5/PuePo4qFdT7mcU55p
	AGGhjl1Ho4AHHqq7b/WCIsN5e962/N93ZRpWjG9R8RwWOdmTZjuE3l8UiVittQQR9YTqf+uQZZh
	rLjyNKlO8uBBW9qiACV1cDHfIHNyH4AwrAjzH4sf+mpi3QvAhxkZZSE4G4kQxccQNQqt6VGjdLG
	BJEw7d4SY3+7pvW/MKt7AhkY5nUZsnW5xEd0dd67Hi5e2Bt0NFc7o7ZsFnFm6ANWV0uMB/MItm6
	TIIGAjca7JaTMJQ/oY9VDdG3+yEWYrcFeZtKUv4mHUNtIHm2OQ6vYHW6DGqIuQNWrSTSpC/5Rvi
	hk7IhVM+uVHebZjYeQMeckGBnyQmOzpSSSjUZi9CqTOKjeYARCbiqZTPLcAr64Nkyo6cWAvlyxN
	qrhX1u8x5yH9dhQg9XeOf8BT5nMicvJAiB9/S/m0cL2f5/OTetmi3L5Hsdt+6t8FQb2j048ruuf
	5HB/6mP6r0gD6mQ4M9cu7oaXfgM1BwNsusui0LVXZf3j0JDz9F2fANLnb4WjXtOC+t5Ac2c3QVE
	EvY
X-Received: by 2002:a4a:e912:0:b0:71b:89ce:bb6b with SMTP id 006d021491bc7-71c623dfab0mr5159290eaf.63.1797237756713;
        Mon, 14 Dec 2026 00:42:36 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5dac5283sm6852446eaf.6.2026.12.14.00.42.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:42:36 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 14 Dec 2026 01:42:25 -0700
Subject: [PATCH v13 10/12] dt-bindings: serial: snps-dw-apb-uart: add
 Allwinner A523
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
Message-Id: <20261214-submit-h616-uart-fifo-v1-v13-10-e5ffcdff34d8@gmail.com>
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
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.17-dev

The A523 UART integration has different FIFO depths across its controllers
and reports each controller's depth in the FIFO Clock Control register.
The receive thresholds follow the standard DesignWare FIFO-relative
mapping, while the optional-register layout differs from the generic
DesignWare integration.

Add a compatible for this integration, also used by A527 and T527, with
snps,dw-apb-uart as a fallback.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
index fc1289073241..ea6ce99178e3 100644
--- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
@@ -61,6 +61,7 @@ properties:
       - items:
           - enum:
               - allwinner,sun50i-h616-uart
+              - allwinner,sun55i-a523-uart
               - anlogic,dr1v90-uart
               - brcm,bcm11351-dw-apb-uart
               - brcm,bcm21664-dw-apb-uart

-- 
2.53.0

