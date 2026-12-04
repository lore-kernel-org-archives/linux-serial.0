Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380160;
	b=gu8OVvPNbwYmuuruiHx0nGPxxtUelPFBnuJdq4KC1KO/Auw3RJbruFY022ygBZsn7EzA
	 bVtQaBWODulibBrIeKxLIucg+re5Aq3LCGFEsl06KWeoRCMn+hNEeWZRb/BYYduLz/ax3
	 oEeZ6bvk3OtdDaCe2Zmbr2cKbYB7gNd41/iOIHXBSZ9NUejWlm7uLYfhduS3mJjCGnvXI
	 rcW3/4Myh9Bvcb6k1GcwsLKMxddCOQK6diIMdcmk7gYBb6CGjIJ+676Nnr7osRjeow56h
	 RCPc9gFB9rQ0VojYOAX3TqHy90Fvl36xI1RBOY9at5HAJaJI1AlJX/h6zU+hebFynRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380160;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=ZsGYkHSaF8D1INVVG7IqcJD0MRHplG6cSUzvau3umEk=;
	b=Qc5uiN+inoS3LBEUcJsZIHXnYPEGivy83kTX6hCRGWPkYsZ2xbkRWpPYRWgI1BDH3HRK
	 emOqk3jzkgjfhWQvxre6QjMKlmTonMpAGJxsQHHdquiGQCOc3Hi7vUIb3FuY0F0lhnTc9
	 vU/TbnZePBrcUpY1XxNMawNq/QwqahmVV45yWBAWcww/jeBhcDsh9Bt3BZ9EsUmM93/uL
	 XFJJNqzSnwXMZeL1uUd4Qprm22r0kDovfNyCKrwri6hJlVNSWMVIixvAsyyn1BhDDOduZ
	 ZyIspVXRvYEGumWPhUBp4kh38XXc5bj48Kh8GWMFOasG9YJyTbFxKG9AE7WfPvuU6/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wT4gNFia;
	arc=none smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DB5C606A685
	for <linux-serial@vger.kernel.org>; Fri,  4 Dec 2026 10:29:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DB5C606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wT4gNFia
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-7190d9bdb2cso456338eaf.0
        for <linux-serial@vger.kernel.org>; Fri, 04 Dec 2026 02:29:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796380158; x=1796984958; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZsGYkHSaF8D1INVVG7IqcJD0MRHplG6cSUzvau3umEk=;
        b=wT4gNFia4t7PSjLhklQKPf5KCwsBB04k3v1dQFwIyxTFjKyU4rZqHvK5rade81cwU8
         ya+RCl9J1Oejq7ou5sDgg5IAOLdHcrS//VlxVZOsh1lP4w1P7o8RKsePax2hRtPsz5As
         1RM72QBDbIlDuCInvY317YCCqKnbObId6e1VFk77SuVZiNOVgDFd7gd31yPIygyqbQSP
         etAX5ATL80SaAxQOlTqgwmlk/+BysGHDT+Z4qMc5NIjOXQKuxiSc8wMKhu8w2Njl6CeL
         LSRtOA1YzgtyLgQRE/TgCVieg7aHHOPjG8IKsMT844naJkpdR7ZF7lGeP8gtfCSxT0Ce
         hNwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380158; x=1796984958;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZsGYkHSaF8D1INVVG7IqcJD0MRHplG6cSUzvau3umEk=;
        b=Nooo6FvRRdtGZzxMgobcf6P3y0IjYmtkZr49TrPoPi/NRtfpuOYvMH3qAyEBqWavBr
         fxLvBfFA1kBlH4WvlWEtmcl8xwtWtGGDRSPFpNhruJo7ubhdGL59AAp/T8ONMtqHuX23
         2lTejdkJrUT6MTVekbRiSVmfZyRmlcdqAx2JaA+E681SqMabnSitGdJb3HnrE11QnWNp
         0BVCi80lVY0wSAPvvtSb2+EgFXyVH+FhG18aIrT+rBrLPdGr9nOQSjTL925ztWoNDszc
         z22MxVrLr9R/RlcDcdmDbv0+PgJTtAIUFSoxPuH2h1kvx01/P/iLBaUKzgiiz5mJrlOt
         t8Ww==
X-Forwarded-Encrypted: i=1; AL+hErHA7TIAgsDvMItvRDRYqxgcZEZzvinQikQWvOBsdJ6nF6OTlRCf9ezmKNmNwU1sZ2JnFxW7Z8eMrIckgdI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/FILS7kGhaQ3EfVAhYKTujD07Rir90nk0aj8jTDDfY8zvKlCpE
	exbhcVrav26dAyib/xxsM0R9BqKZC8XGVXEbu07UFGoi/lUoUTD9Hsec
X-Gm-Gg: AZFdTZf1ikVuwkPNnKPLyFh2CWTAyhouBJ9mCMGuoKEGCWI5tbO293FNbF/umVqjZX+
	hA4EaAtHOsgABKKQAyMGq+eGjLXZxIy1v1Ty1I60Un8GzxBv8+VRfMl63w6kaDP87+RsPlE90ws
	0Kd9r+w+OiRKlmUTNmGgw+ylEuaHXY7mqqL6uXmBV5yRslfKyKAWZrPGLCpGC1d4eYd+rI7F3u6
	Ft6n1PG50/kJ10/RBD6ROc4+SG4jF+4Q8vl40x19F9ZPqo6Ts4ksyC26LI7YEyzlcZbS6P0DpPj
	fjY4JaeNVva94vDkMRwMfSS0MY3ZkSGRyTmylnOQHwa59N4490srWE9wYzDuras0TF6a37oQK+g
	h+GlatjVLTQ2MozXtQUs8mt2QzGHnKMzuOs4QnNBBa7zvjPBuMzpB5ExvO7QSyTcfB1Z4l2UiLD
	1Mpic2jipub8N8iyiqPJo1m6qQ8UZwnqrEd5poG396Nwy63TY5scO+q/q4ZYCsa3d23Q21ZO6Yj
	3Lrh2w5DTod89VV5i8UWEHE/kstTbN4yOCl+AjBFtT7ToHrmHWglogld1u5qgTcUhogAX0x+8m6
	podoVCEF5HeWZ3MgUT07W78oewovNrEudjnFAs6I4Obs+/oHeC4rNj9zxZtIeFcdtUMtc6omtRL
	B2dKVFqSetCMF20bAlJhw2B4PO/b+swo9pf4bTO7mjR66VyrzSz7fhM0JAY+reS3OFc4hs5OEaz
	83ajwcEg75iHsNEbFafZhXtWxVLO/ARS2no9/YwnONZifyiOk1cCuRaA==
X-Received: by 2002:a05:6820:418d:b0:71a:f390:ae61 with SMTP id 006d021491bc7-71bf22d7e3cmr876868eaf.86.1796380158581;
        Fri, 04 Dec 2026 02:29:18 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fad14sm1747533a34.9.2026.12.04.02.29.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:29:18 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 03:28:54 -0700
Subject: [PATCH v10 09/11] dt-bindings: serial: snps-dw-apb-uart: add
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
Message-Id: <20261204-submit-h616-uart-fifo-v1-v10-9-1a9fb4f79635@gmail.com>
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

