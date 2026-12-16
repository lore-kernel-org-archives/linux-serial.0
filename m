Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391760;
	b=h1KbdP+99hVJCd4hi1pFdCAdUDj/FhAiSbE/BpsWvNyOZNnNU+ZWhs6IPBUt0ov4HlSL
	 gAUZjEcF9Ytk1FHoWuyqrEwYo6+ypw2Wyu+l8vf78tNtckiqOSh+e/Nwy+Boz9U+88BYw
	 1L8uo4bkSYA7ztZYfut66BJOwf/de1bqUv2yBm+cvdNdn0RQJ78VVpHj0oqUqsxjVMVyA
	 EjvNS4O/a/KJ7ydGQnR88yWyHsEmiJSrLN3fqlBbkFV1yZBQ1wqswMLpW8WhP7V5oMIII
	 vAUqWgoj+U0YckkqSipOGc7jHmzN1gmrgyuMw3m2CsVyW9QlgVA0BhapvqW8dtfpEEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391760;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=RH1FaArvbpG8pMPizkzY4hGYwnLLXa6KcNxxRdh1DdY=;
	b=eclucRdedvCv6cU3IT2qAfoLmW9OZq8Rq0bDH7rjl0/IZm1Mot36gDsguayLTCbW1x4k
	 VPypp0I+OV+EVo++ONZzPS4cZQh5X1X7+o1bZJMD4tqEqjE/YhS7MCgPfSKiCQI3FjbXr
	 KCuoj3pQ3GG7e3y7uUmO4R0NAdsB5h2lS7rMFpm4Fdup/t0o/gNG3kdJh8NZ/PV+/XWeS
	 9w+FKqm/FJaOiNcXpY9kXDjHR/IErAchnk/9x7ynpM1vq4Hys2k+2HVaHcqtSH8afsmHI
	 7mS2Fw5RPxEmheE+bLYAj8xNuCxGRQRpEDETQ28Z+OqFcoXGSTtgnQdIMotHe5vwdkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cKMbIuD4;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88BD4606A33B
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 03:29:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88BD4606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cKMbIuD4
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-86448194350so854278a34.0
        for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 19:29:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391760; x=1797996560; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RH1FaArvbpG8pMPizkzY4hGYwnLLXa6KcNxxRdh1DdY=;
        b=cKMbIuD4wlz4oHmhiEwBuwmZ9le3wFC48kgq5E5kRrg1kkyKSWt2PlrByD69XkHuOV
         f42pP9+cZme8VJP3rqbWB5yv/a3aiKiiDCueGx9IY/SQ5wIka+DSeHJZtuxO/1H0k3hJ
         RzYgNPw9vklgPQwpxm8Z3PTpQxYR87P2N14QMrzOZuQ/il86w2IK2gVKimTWpdLwWhlp
         /nnYcMROJYqRWyvQTC1bnWr5liBzcvNOwf1FxbMGxHMQlklKJCP/hLyGkIf8sST+FOEy
         Ji27m3rOCZVQSRI3ipo/rEYAP1vk8Kv0So2WNJ/l5YZ8Fey0qQQSxh9/9aTNgg0s9uPS
         NAHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391760; x=1797996560;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RH1FaArvbpG8pMPizkzY4hGYwnLLXa6KcNxxRdh1DdY=;
        b=aYqER5aYXQcOZ7METoKdq2JqQW26GfJOKhoZLjg47AlNFO4Kvc6Syrgjk83c1eivR0
         b6dlltqO/ZWoq645EgQLCgD+FEMGqNTNqxHKxToLyoAqlSF93610o1PDwy8qD9oKn3CU
         lGfyJQLicb9cXWu3fgTKxGB7Xg+QHVyMhZNhLzYX2JjbP4dD0ScGCZ+Cg74j9KNjkTCK
         y/lnNv3x21JCPUfbu9ok0odWp699+sfbWzgcXSKoPH9MSOv8RxeAVQ+iQ/kpqkcT0GCI
         HNixbuko09tcDP5OIyA1o6jayoMrHVMggxAWuwEmdgLCIjcTFdzSRBYNHlL/uiPICemB
         EPvQ==
X-Forwarded-Encrypted: i=1; AL+hErFFRPtFTFJIz2OjLy3wo7bRy4Eo9S+rmHYfNFZ9KhS09DFXl527fWFNoA9H0DabgkBoEAeGGtW6NMqnDcM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHb84BJPs0dXz3tT3cDqgdpcHhgO+o3WsMGRKwnqVvAQI4/8O8E
	LdqlnAncoURsWSpxYfEVXyYbq/ufUyjnV8IDd0NK9YtGJUQlNhW1gtvp
X-Gm-Gg: AZFdTZemW+ckS/8D6DzMb7WvqBipyILcqQTNiRIFJB3P7sVlifNo+UpWK4zjcRtk9xu
	WXUhLHdTP1kjtynTXIPHDklqAz/RyOyTkBAAlzO4Dc9O+OIrJJhkDqPL36n+QbbRdn99BwwZB9e
	YZr3ji5ctylfU8WhcfueucS72JNn4J8VDmavP/TyLG6vVa483qMdcxkdyubNe9wkdUC4gHh/iXO
	OXWFkAp87MBSsVnKiVgaOuZZY+lSvGC4NOp49wprg0C5gr0XyMQpmMEgk+h2MM4FQGeuptIiIaj
	mFOA4urBegiL8jkm4k96/QzuTMw7N+rG3NmuhImSeAGDX2d9EJFcovIQ/DH+yLf8OeHCkGONGfq
	P2ig69L1BZsKXdDeP9rOH7TckcCdair7d6zZeE5rY30crA251+NnSWQCkJbUXm/NlpccWMUMXjX
	DjOA4TZwln50GmkkTFa6x7sVunvzuOjOL/Pn8EUBWRw1YWXSG+iGC60sgJS2Hpf/GuIOqyAek07
	BW4KZf6FI4BgJSFjOibfyPjsuuz7If0s6iSAkgFPwvLvgqGX4uS8e2rD8vooJWZnYo9giHscbM7
	6eBTgXXgagybuUvAFDIfDN7z/KNihGwz0lyxbtzP3tP3n0gAQrK9neOvyx6d73Pdoj5rOEoOB+N
	PbVsKFlAUAexKVMdQAKxQ5dDxhkpEZBLRvGsQK+5orBs7ZH1Dw0QzZvTTxIRwx/dgBbbvzurSxp
	22rYcUykKj726t+9ZMCZyWts/Zax61txHhb4+ZqUcn11W1LxiZMD+ZJdFVZJBBKQeeQzcwqWAaL
	N8=
X-Received: by 2002:a05:6830:264b:b0:85d:4ed7:1caa with SMTP id 46e09a7af769-8661cf7dc34mr692145a34.29.1797391759656;
        Tue, 15 Dec 2026 19:29:19 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961e02a5sm4039854a34.23.2026.12.15.19.29.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:29:19 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 20:29:08 -0700
Subject: [PATCH v14 11/13] dt-bindings: serial: snps-dw-apb-uart: add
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
Message-Id: <20261215-submit-h616-uart-fifo-v1-v14-11-5236b215cfdb@gmail.com>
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
index 35555f3bd309..7ba89b02fcf5 100644
--- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
@@ -60,6 +60,7 @@ properties:
       - items:
           - enum:
               - allwinner,sun50i-h616-uart
+              - allwinner,sun55i-a523-uart
               - ambarella,cv75-uart
               - anlogic,dr1v90-uart
               - brcm,bcm11351-dw-apb-uart

-- 
2.53.0

