Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894643;
	b=AOj5IaMroB+qyjc/oQJznRRMgsgGPRAikWnZY9fAocx/jpy91QJqiELz1PHbuvXN8OLC
	 pu2k674/49DIFDb8byW2JjrGS8sEvxC8faSR8Vo8OpQDugzCN5UZ4GUQX+GEqV3L2tNT6
	 vn4C2ZAY92BC9VbAVdx8NhmnyykSOl4WV0gcyV2vXZm2NQXOsh5s6nZ+9lelc+418PHes
	 k9+VJ0Wi5TyKOyiBw012/XUT4LyNMx3ePbBAL+1VE/KElLufLbfixzkFQaz7aN0+fAndj
	 ozykUWXjghI47Xj4KQMwE3pP0Bl8hwmruClkH9B3HHD2OvIk3qeUHmLaavSMzF3bGKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894643;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=ZsGYkHSaF8D1INVVG7IqcJD0MRHplG6cSUzvau3umEk=;
	b=EZ6V9sfF0epRcHZeQ4Zu7zmiZfqvXNw1h0rB78y7Z910y00m4RSboMBIunY6PCLvXpQZ
	 d5BhO70me1AcqaQ71EPVnH87DtsEbEOD0N60CcEIasJ5x0FMKPTRQAX23fWI/lgpBNc6L
	 TCDciduRfZAwQFft/Q6BhCVJ77dw2GI2vN8ZlQtBUCknSKcvihFc0ZIaxwX+c5FjhE5eW
	 AjonQNHadwacVv0GdATAn06nDJKRfmuEhBwdZsHl5ncE0EIvsxpvSye+xOz5heFmBW1Z9
	 nmeh3nNg+5l0gHVsBXzhBOL19hG0NBj2JbhmJRoAByFNvB0ftRCMQTICGn+VlquWPUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LeoQOuBd;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4998B606A68C
	for <linux-serial@vger.kernel.org>; Thu, 10 Dec 2026 09:24:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4998B606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LeoQOuBd
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-86288992de5so493054a34.1
        for <linux-serial@vger.kernel.org>; Thu, 10 Dec 2026 01:24:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894641; x=1797499441; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZsGYkHSaF8D1INVVG7IqcJD0MRHplG6cSUzvau3umEk=;
        b=LeoQOuBdwC6ksUYnuq7BgWboT3arMJ5cqr3L+tpmYHB1xZyJD8UW9MCwH0085lU/4J
         jSHjV1+V1wBUhrnZVjDl9lEZzx/0Vs1YuLmk1oAZT2upQgB2Ks2hdnZuF22V8koBz+fv
         Sk9JF1/L7+0lOwkGdgWjny/H8MBgx2E7IaaHk2iD9Ip8iDdT4J+DMA+CAQiBv3CP6EK3
         z+7g21d0cHvw+2uMyNolB1CEfrWhAsn6wcafCPrDoLw5qLW5uNEIY2UHiv5A08JQB9k8
         bHNc43GnxJ6p52WPmhozh8iyuJpVQZVa36DgU1KMwyHuk/ls68buj+TN082lB+ZCZmzz
         itcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894641; x=1797499441;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZsGYkHSaF8D1INVVG7IqcJD0MRHplG6cSUzvau3umEk=;
        b=pBG716u9feYSegnjZ63Mv3639nhYsNbtL65ANIDIv4cwLOGwFL49TSIovrgCb9+asA
         dCm5TDiQayhkS8ZLIUc4qErTz3g71QCGkGbHNhCN6m9aFjvsOeQSu5e2h4oSax8yQpvc
         M7S9oOJuX+pH10ZC6LvexYOcwoatR4h592Ik1w7RsPk3/dHB9TkQNv34Eutb2ZmV/gm6
         ovzQpSpyXb/0GTyVKcyCl0DX6gvAQ74LGMAvA5DOLsQ7Rn00x+Nd5+jjWymjQ/xrVaJN
         Z+PRTck33j9fa3KOwfM7IrA4lziC2/b5YGwBhrq/qt7f+S81/sHV2FR6glL8hnIOLNba
         Rx+w==
X-Forwarded-Encrypted: i=1; AL+hErHAAJKconTvoJ6Ff7/DmbUYiydzb2wLc+dKbCHwoRjXBOdHxDDkzs3VAl8STIMqJkzNfuqUPY0N31hkKh4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8juE/l0L0pJrMF9ztr1QZ19m2eEx7/tW1ADecjZ7LnmSntjDW5
	EuzmzWNzufxOaF7I383RwrlxFkhMheKauzoPsQLxVlwtsv5YQBw3lltq
X-Gm-Gg: AZFdTZcAJtkGlTN4FfDx2yHIBg1eQ4OpNUk2piPMLf16et0N5xV0QUsHbbzQdb2VPAf
	1zM6CvWw/eQ7QpTZFRV+P62+jsbSy7Wz7fqOqz2Imcx9qzUoT4a0v4HEfDLauJnK3NA+7A1gmuD
	QI1A74ClDitIxoF6n/k/QA20awyRUEi4YzW31HHudCXbAbXkfTDOJEAYRaUIhRgiPs2mq60e1kS
	p+lwH9Dr1MeEDdVwHEy48Q2pJ1aTm9AXPujnHOW4RDvCdAhZ/rrqhVM2+YEbysn1t/wVvBNzu+5
	apmv3pNNERGEeEbUjItNGU1w9YMLFSX0Rydd/aCN2h4PYbcL4Exktm3huI/W/jEfE2xjFv5E5Em
	dMCqMK0+NNgLs2XwlxRTLpMDbAGrQKSvxSLikw4NwVjp97B1mPM3NAIUA8gNZbuz6mrZCtu9b1B
	rn+wAM+CqvRgOo3zU1blrrtVmjSnKzAcTqYVErmWMa/K7QdLkXHlGw15O7eMzKjgvwuYr3zkyk9
	66omCtAvu/9KtKI4u+qsU7l2/gfzv70dsP2kajSQkBHeucQSiNsGk3qaKyD9PkEyr0hE4ccTRqX
	CYcFG2+7oR38VhthHviTn2sGtomGJmmOpqzPYk12nTvJT56xMkz9g7kzSZS2zc9pJBLZd6cRPA0
	HaRQQPex+h+8gh4EP6VIky/Ge9PXTfb4Hdrtcq7qnpAJY9LCE52qPWcUWENE5c7TRIMqpiA3jYq
	iEb5vW/LIkrvG1OcW8k+2RR3hG+rapZk1j34sBWmbRPpy/rqrJf1xFrcAQFE5FazIuU54E9eFaq
	Jg=
X-Received: by 2002:a05:6830:4c0d:b0:864:4c59:b0b0 with SMTP id 46e09a7af769-8644c59b106mr1434596a34.10.1796894641350;
        Thu, 10 Dec 2026 01:24:01 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d55c418sm4588915a34.3.2026.12.10.01.24.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:24:00 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 02:23:08 -0700
Subject: [PATCH v11 09/11] dt-bindings: serial: snps-dw-apb-uart: add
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
Message-Id: <20261210-submit-h616-uart-fifo-v1-v11-9-fe3dc3b3570c@gmail.com>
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

