Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894639;
	b=F9LvMTgylOOgpbgkVZMgH3e5FsUymYxfcg/H6F7D855ktFQCqOwZmIJJbiqMz9jKPuZa
	 xaG5erCFLw8xAxzRFEocsXa0EdIw7ZAbt0hN7fQhurVHMAZHVmDhMj/FMoIoQfkIfJgSK
	 /zN0qzS1+lyL+5NrgN3+7VQFzsJLiduvdrd9/kHj1r4pOmMgkSoXYLdu3KgegtaIECTtO
	 4+tKpApxO1fUEPxmUuSHxNcyPMNNPxZyQHhxMEj52ZVSm252w129mcwviP8BBSSaFhGI4
	 ggus3EPDomgoAwrKZT3aI43QT37dzbmRS4HFBFLCyI4K+YsyiC0/btFr0gE6ywomE0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894639;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=50LCxLXq1ONz60+fBQWM97PfWNlYgnOXKUeuJz0wWmg=;
	b=D5e1wnKsiqjoe6T4BSVFxOlzABGhyMOJweFTnYm6B/8u/3cV2c10fGvqTmZS1zDYBR9s
	 wo8LdTZ8uhzPEUxK3y1q5ZmgoFofe0biXQzY9THtq7MzIM5Gj2Bpz5VUqyjJLH3mRPADz
	 UEFitzPe8Ve/L6vvw3CrAd+gBjfPDdyKP91zxkws9Zuf70Z8KGoatMqWm6uEFhZ4oiB3h
	 k08oKMKNlHvxfMDBiJooBNdM2aOGj4bXD8M+IoLHmUm0+mK3uh3oLSkAvHXpRFEhcYJ0U
	 U6M/ZWIEUzW9D/GwMUFhQM3EYaZzChwXa2P6O/Op3mtfeM0TyHaRN55Zl1oVFM6Pg+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="JOYbRrk/";
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59A3D60A260C
	for <linux-serial@vger.kernel.org>; Thu, 10 Dec 2026 09:23:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59A3D60A260C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JOYbRrk/
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-86430b4ab3aso250365a34.2
        for <linux-serial@vger.kernel.org>; Thu, 10 Dec 2026 01:23:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894638; x=1797499438; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=50LCxLXq1ONz60+fBQWM97PfWNlYgnOXKUeuJz0wWmg=;
        b=JOYbRrk/wsutECfnge/vvmBn+T1pFXEo9aY3Ew4zSryIBgW7L1nAdsnwwZ+5lD70Sb
         ZtD6DwSV66v9lSKgnSwb/Xl1PYOJMMsSdT4ZUCmFcjgXrTSAfM+hvWAzu0jtilgkFfjb
         IEOFOLUJ9JqEdLnJOQ6VUBBdKcZjq+1z8YZgmnrHnE3MjlhvRb+qo037ymFKFNoFx/mh
         NIQKx6TEyySxgLq6CHJ+KVUaSxRiFwqvZbV7AWEu2JINHfYWw+8uzZEkkxbDzjLb0T5l
         H7uLQNK8ui7T3UB3Oj4DRmnses8ZkbgKK/EH8JSHekPY8MfhuyljtT7bekvOI5bZJ4TL
         j/3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894638; x=1797499438;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=50LCxLXq1ONz60+fBQWM97PfWNlYgnOXKUeuJz0wWmg=;
        b=n24HmEQrPeBy7iElZRYAYkyDWJ2sGdgsLhXF6n8vB0bHybq3u4h4J5nucG2l6iYoDI
         VFzuwYpzuVZfEfC8VTzYzmiTMo6pnwdBsoKZwfpuzRavABsrpVyeMXMIvCQmEDn70hIS
         BbCgYOrfwI8MgS5xrDHdXcDxo0YTKc5AIaHYI3nD6piiCRFTTlAWogXxBrGM+i3Jzcnh
         WZOicb0PMGpObSSyr/6gvz78m6g96w1baaxXX8l3F8fq4XVPkHJjWBFKsCU8OsQoth8J
         eNG2kAa+AyWXy13BdypInG3PIQ3RQGdF4o0WDSU6atcRVvIevUyukmbDf66OmoOEvdUq
         L9rg==
X-Forwarded-Encrypted: i=1; AL+hErGpoOHyom1O0x2d8q7TRukATO6mrKL3QuTFuvClpMZUcGAwLeR5hFoPF4DkmXG8egmP2KZu0a45KnsH3p8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9SZ7daYxC9l0pVpoffJALvx7MH7rWaSd+VtHT8A1AS3cAa3+ke
	wwooKjxrIw6ZSVuRy88LNAXPuy+S36sAoK8hMRd1osdmZUmhhUOPJyb2
X-Gm-Gg: AZFdTZevUKVX5YyAp3pWNivVgaBjczbHpWnJoueJg5/8CEAzWfVppS2KkUQ+aUEu0JP
	KGlQIq/DA2+x4VzPYqvnV4V5phaoPzqm8uU6m95C+5zW2p0L9VNFjkQ25FxHX7V7FinTZu/xuBW
	AprA+IM8tjkeIP08kvb7QhxQKa8YnjmkStF5/GI5za7VTlgnlvmnE1xtGst2RwV4IW3JJj2akaI
	P7Z0fTbH6LPaPrkKXQCOrSMSwupDmoqZyVkEnw4iNx/Yy0BSqnA2r2uIiqPTiX47E02gG+ndYVZ
	Ztui+QD1/NIQMtVYZQNSPBnAnZYkdm/NazEfCyXRzWMVsdJah6v0y6fbqvQgXyNkai8G2auE2a4
	PPbAXJePEPJ/4boSoKsMKxdkO+OsmIjfIAIc6LZ2shDzIxuOmRk9UCkKJr+aBx2zTVVUkLEYVyz
	T7XNya8EFDJH0w/eYV/9BUZd4cs7i4+FkzLfqyU+e3C+4g1lMnTy+ViwC+/gB/wmswwsPhtEwr6
	jHg45t7RyL2mwHuu0/WcOZzfNtDZQJeIvteAPvsyIUQfuDd0MTS1OCeNK9ipBaMiIK8UNXiRlbp
	bD4+jG6dNZCHh9B2OAkJyZtJ8OnlIt4ru/TJmdFDhkbc/nVl9isGwja8h7FNST+lGnrALg43MLN
	sBgugI+3hHqpm9mn64+bOnDhwGnRoQgOQOyIcikcQC7caRV1q+TM9epGcGQ/Ghx5P+h61OpAPh6
	reBNcDX1yxsjPs0WX91g7xo93RuTBKCHvmti0gwZ32h0WE71XZ8/Zpcp/Y+bqAI6KzqtsUpDF2Z
	TQ=
X-Received: by 2002:a05:6830:a1d1:10b0:864:4153:c67a with SMTP id 46e09a7af769-8644153c8c3mr2526638a34.26.1796894638366;
        Thu, 10 Dec 2026 01:23:58 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d55c418sm4588915a34.3.2026.12.10.01.23.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:23:57 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 02:23:06 -0700
Subject: [PATCH v11 07/11] dt-bindings: serial: snps-dw-apb-uart: add
 Allwinner H616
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
Message-Id: <20261210-submit-h616-uart-fifo-v1-v11-7-fe3dc3b3570c@gmail.com>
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
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.17-dev

The H616 UART has 256-byte transmit and receive FIFOs, but its DesignWare
component parameter register does not report the FIFO depth. Its optional
register layout also differs from the generic DesignWare integration.

Add a specific compatible to identify this fixed configuration, retaining
snps,dw-apb-uart as a fallback.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
index e2ca126d58ba..fc1289073241 100644
--- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
@@ -60,6 +60,7 @@ properties:
           - const: renesas,rzn1-uart
       - items:
           - enum:
+              - allwinner,sun50i-h616-uart
               - anlogic,dr1v90-uart
               - brcm,bcm11351-dw-apb-uart
               - brcm,bcm21664-dw-apb-uart

-- 
2.53.0

