Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796155825;
	b=tlx8vsQu1rphYSrra3QjOvDio5Gt2YWp4tw7HWuDFdIUGN55cFusJR9oD6hkUImoBIz0
	 KWCD8tc7TTsIe+bpvSN2oDzglLg+BPkY5b/4ZbPPKwecQY1ial4C7AU/yUbmbHcBho/SI
	 LvO+xHqVlkCfa8XR65iFmsO/RRdU7vUwaA+tT88zYc2n3QtkD6BGjj4jwrfBqnCq/7RQY
	 Jf81as2gjTWeQRJOAnvIJf2Zj3Qan5NOtD4XpG0HfYdLTyqHsnceOQa+HFThtkzjZiL/4
	 T0XNsw+e3H3Wf2+SEwY9HK7Fw/HpOo413sfSCM4485IIS3jAsuXDrvtgxlc37CYMBGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796155825;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=fhdQyf6FbFbh0WyyBUC7EygAiye6PpyKpdmvafidO2U=;
	b=MgC549kT4upmcQf3pVkWfBMNY21NvM0tbyKe0tcRWe7LUX56nUwVvWIxFg3aZqwEfx3k
	 0z4DejZc+l6Bu5hx5vz4RbUN0+nWgru9UirJAbYJ5N5bJbAJu0XRtck+GSQKJpMcPoAhc
	 aK+ZRTK6UopHsEqrUhEGAaiBvsHKacMGdO6BuI1VhLekw+MFWu9MICl6Eb+dIPNiadFDq
	 yIXW9UgiVbryQgXjy4VptZNEzqH6vThRfl+XnRHUtUuAm1zgwedlTLHCrnzvyRg3bFe13
	 Bg4/agxgNhi2ZbV9T6oGh8iJctMds/+B772Is8IHkXAp9VYBCNNcNP7cQfckP074bAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U42KpPsX;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D1E0606A33B
	for <linux-serial@vger.kernel.org>; Tue,  1 Dec 2026 20:10:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D1E0606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U42KpPsX
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c4395d31228so2123485166b.1
        for <linux-serial@vger.kernel.org>; Tue, 01 Dec 2026 12:10:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796155823; x=1796760623; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fhdQyf6FbFbh0WyyBUC7EygAiye6PpyKpdmvafidO2U=;
        b=U42KpPsXB/XwhZKNw92wX4X0MSYZNA2lVwmnAuXoLXqEmRXC11MNXrdxSmpCTakcvi
         qw2zpLqA6RrDkEUyvnkFYW6KpMFi+jpr2ixYD5B+xfCmFevIoWi7uOupOyUL5TzPeSaY
         Npc5x2a9qprVmCMyRugaDBykb7UMG5WhfZG6HiVg7qDjwoafnkVSFPZ0/4+Zfa3beRf9
         +swbZTdSR2KqZ4XLyHbzXct1NKPLzWUJZDtEjZZ6IgJVJTfkWKMFAKbOctlg6ZPQWAxs
         5IwQt5m38xtIQ1PPW1Qiip585etZ2vlnEl4ohcklSG1IfKNtNJCMR3saT+fB5Tm9yKHB
         eD3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796155823; x=1796760623;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fhdQyf6FbFbh0WyyBUC7EygAiye6PpyKpdmvafidO2U=;
        b=WK7dLeOsLOm8nCzpVrfON+0hvtzsUoeOmZDB0Hwrlar7SZ3RplmnpzzJ9bdrPKZiaf
         tda4gVjCItzfWOf0eyhvS2izMfBuZY87AZbAKIvVSDJrXr25RePFQ3G4cUKqlxhQXpDT
         fjDAMh+kWcVcDyZhRQg5e6V5fZX2jgzbVM94BEUNzvOk9L/PNgZheBNuVR9XB4BHBcG4
         kTYdReIjTl0iEo/AYQGBWdokKoLCS7ladvyPwEbu7cJ+31JToECD7Uyc5fiiaGTMWBg3
         o8uAyhPImNslAs0tuk/Q3PK9Tk2nqLeIzcZZOHT/4aZ9mRQ71XiwVqnl/fxYfZ/EgtJ3
         q9ZQ==
X-Forwarded-Encrypted: i=1; AL+hErF6u2YHVDkJ5k1qKU7NKChSAG/pH0mLOXnMSp6liedrNB6mX08+GoYRjb3Sx7ysCZUpPv6sUU3SyoFGyzg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/vH4IWGZddX0WCcEJ6zR7SYRnW1vneSuju9veTlLHepnAh6N/n
	NKzTlwhGtdpAePXv2J/m7n/eCoGlahoxLoPBZoZcXOKuGpAydNFuSWNu
X-Gm-Gg: AZFdTZcrDSxHBppV05GRs4VBaN2+Kt11Ig8z+dja2BfhmghpWgV/6svsBJsyzG33+ek
	Dtl6mU2nDslBrtX3AfVACOoT7p0TkrcEAotEV/JXmca7yOmoVHcOwEpVl55juEXPyW4tERUyesg
	p56aqzvgFcCMZ3dS+TT9jBfjn5tE5jul9rSAk/eyuEVINomF55w13UiOUwy1jkYgc2BzBcRLlk1
	qBYdSEJdzjTAlw4HshrJPiHe1sVZa8tkg+MpuTSZ53DckyMe6+GolMOd4p0vccNNAq2wyjSz0Hh
	zFixvnCTQtfqCLHMteMJtu9IKd3e9F6QyNnX3AWvMZRDwXQepM7UdGQhlDIA77AbKIuoUhcXdCr
	WmtD4IFM+4kE22SCpVDmFGvB/saCFyWXreXDZUvsvoN1xjoktRcnDeSMMU4Jg/NiLessZVdFw12
	mEXEnhIhd4W5qNdBWdXltqLe/EBA35i1x+MuTuyWSj1XRX9zK6mpjB4OkwuD7+66i7CJqQI0KsY
	Z64u7Za5VdemDEgXPA9uJBCRWWRz2y1dDysSy5UwqRX0MP0BZyenSpXIbqFQw+QF6PuseFfSok+
	4ZTdsp2DVKAhRj5IR3Kjrggfgll8X3b9A1ChOve67fX2r6n2azN3WXbvmqh76AXk
X-Received: by 2002:a17:906:eb56:b0:c40:36ca:9d1b with SMTP id a640c23a62f3a-c513aab5575mr2417289366b.40.1796155823390;
        Tue, 01 Dec 2026 12:10:23 -0800 (PST)
Received: from [192.168.1.100] ([163.245.50.13])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fd431524sm299863466b.32.2026.12.01.12.10.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 12:10:23 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Tue, 01 Dec 2026 23:10:06 +0300
Subject: [PATCH v4 3/6] dt-bindings: timer: mediatek,timer: Add compatible
 for MT6895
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
Message-Id: <20261201-initial-mt6895-v4-3-a7079f1d94db@gmail.com>
References: <20261201-initial-mt6895-v4-0-a7079f1d94db@gmail.com>
In-Reply-To: <20261201-initial-mt6895-v4-0-a7079f1d94db@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Sean Wang <sean.wang@mediatek.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, Kees Cook <kees@kernel.org>, 
 Tony Luck <tony.luck@intel.com>, 
 "Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-serial@vger.kernel.org, phone-devel@vger.kernel.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2

Add a compatible string for the system timer (SYST) of the MediaTek
MT6895 (Dimensity 8000/8100) SoC. It works with the existing driver
through the mediatek,mt6765-timer fallback.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 Documentation/devicetree/bindings/timer/mediatek,timer.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/timer/mediatek,timer.yaml b/Documentation/devicetree/bindings/timer/mediatek,timer.yaml
index 337580dc77d8..ee4af54c29b5 100644
--- a/Documentation/devicetree/bindings/timer/mediatek,timer.yaml
+++ b/Documentation/devicetree/bindings/timer/mediatek,timer.yaml
@@ -40,6 +40,7 @@ properties:
       # SYST Timers
       - items:
           - enum:
+              - mediatek,mt6895-timer
               - mediatek,mt7629-timer
               - mediatek,mt8183-timer
               - mediatek,mt8186-timer

-- 
2.56.0

