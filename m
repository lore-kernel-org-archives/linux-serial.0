Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796155820;
	b=cfUtkL8619GeVbBrze5obgbuc58/Jgg/n6DzrcLV2V9wVA3TJcfwmjlocRcAYiSVj13o
	 m7xO/b/OxRZltXULuUXPyr50XxpQzK/810iQ3SKEhVZ+CqQQ4vyV+hrNSg74t0gpXkaDv
	 TURlnONZOs+MTFCgh/72IBjfRVQl0ChSZGhgiSpk5DIUWyWdv2li0L2OwOZO4vUYN0yX2
	 4FAcQ9rNRx+s86anc/yvEys1DYo4ZqGhFGAIXjq0nVkqLAB1e96IfnkyWyr9F5MYTQEwj
	 PKX2/8t6bM+ug4ZuJOrHeKZsEfaOqg9tTHsMKTZE3rfWkFuhnoMF+F2Stad4l29REoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796155820;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=YQ8N9lrkCBm6g5O+8A22MhXclICDJr3w2WLdfhFanRo=;
	b=Xg73PYxVWj9kgiz/dLnvA14+3fmooj4pNLMJmEuSnnTvtIssd7O+H519lg5FVF2PlRej
	 XpbTppCv0lemuGJV6Hxn8eAw2bL+6uzM8/euCevwDXGOvzsRms75Q7vPBsFJLKyf13lmA
	 gVwUCi8GEQVAmwhT4qIM9/gOdq5NG9vzqJkV/Zl55QBwFd5wZL0UnXx2dJ5RIhyWx3svO
	 EIcQt7Q4UVzLxNvCZqAauHJSiG5BvRyquQLoRFX1DEvTDAt7K0slDWaD0dVRSUbaOGrbR
	 ygqtHHPTtgynp4KYtXS5Rsu4xyeYZE+dIZXAyvc9YD8/9wFqaDLTNB62ogMZNORPrPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A760bJ0E;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E43C606A325
	for <linux-serial@vger.kernel.org>; Tue,  1 Dec 2026 20:10:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E43C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A760bJ0E
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c516a192844so1465483766b.1
        for <linux-serial@vger.kernel.org>; Tue, 01 Dec 2026 12:10:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796155819; x=1796760619; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YQ8N9lrkCBm6g5O+8A22MhXclICDJr3w2WLdfhFanRo=;
        b=A760bJ0EnmcGz2k6aiMQ7vdL8TQuUiK1R050/fn5apyNlfWwT8LzAyJCKYh16zY/bs
         aZ/yNEkDWRW/G1JtRx3AHpo8JK4/wIMKzXyHumEzbVJn5sKiiwJ2fu/wZ7QixGG4UjOk
         PJBegTedxtU0OyNhWWHoNs8NxG41wkDLlhQkkzgVz7b/4B9LzxSWRuSwH3K80q3zkuuf
         kPPtNXqPYmwxy9DqLIdEmSwAfO2t53SxjbNZuexOwO246iqWI7RGzLrPkXMPx9pU3sFo
         ENI1O/GCB0r8mlVr9h/pNXewFJSbYhn5oKniteQecqw1HPLXdkGEIS8ynAFpdy+JEUQw
         H34Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796155819; x=1796760619;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YQ8N9lrkCBm6g5O+8A22MhXclICDJr3w2WLdfhFanRo=;
        b=Td8Dr5ACyPseJhcrpyeZDaxX1mWC5pGFc/OK/p8GVefB1uAWLGbHV2ivCXmAkzjuk5
         cgvQf2rTiJvIJRr4NwP+hsKjZOpxa7i4Z2zq7KqDGRkURodKFAlCokYmTS+z457FBDGw
         8S2Ss3dl52jqEHusHPbpWSguzhDWyObYwBRKRZj1ZC7E7/N07vS5JfYFlLQnzrXUaBLe
         2fGG2MZRY/qC3cg9Ht37ktqe1Gbqa/r/vepL5iaxVF3F2lJ3EKuIKCDrhYPaygi3XYSa
         GPrqGrC3Zh6rdT/PjYW5FqYEjvaUoGf/WAdbQ7EAwQpG+C9E3Lh0GmlnlWtgxWJ8K7OX
         Q9Nw==
X-Forwarded-Encrypted: i=1; AL+hErEgQyedLqZkcf+5lAL4zkX3baeuxW96nGA8yC9adNsdyIAxpsWr03VZqLYrZEI9OSsGY1gqfuaDCAM67pc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8GiqJY5FRoGC3rno+dx3OkdG1abi9xdo4bFW9npkLHZa2XeH3T
	3Dq5zO7NW3uqCwpltLHrxpXidaRVmZQ5c+uBdAlmUF6m6dhP7mO9cuBu
X-Gm-Gg: AZFdTZeA6qv5wlyVofy4Zsh9MaW3g24wXjsJGAZilKPapQCSqmwDqVSmQgA3Cg+5U2t
	sGP9sU9Tjnvtm3ObSpsCRT/8rH9qEhkSfThGL2zNKCSKSEGA39QBVpGiCDyFrQ+dhSqEqg0uYDw
	jbs4v0sLgquRmJMARIgHqkB9MEAfMuplLrAvVqyKrn3+PTGXQIwMv14ZJdE7Ww2LlfiHFDFOUcW
	TZelglNd4drrZoHSY/z3pADz5iaK/mbtkf+uSmsQe7VtQhkJaPWhtYdxZTqqIjdaDkum3za+2F5
	e18qcbq9qNvvc9OCaVr8SylxKbWXqtp5zAzcaN460VZPfjwhJK/zFay6tUObUkoL/+xZWQ5pjkE
	DUa4qv7Hf3EUrgPBTIvivTHN3gCO34hDqNsbOUhE6YqLVNqJC4qbSuanqMRxLDcn5aeWqEiZhgZ
	yYFDv8k2hHpDXyJ9wdeQz/yjHJQJ0b/sZXLb721pLnWEY/QHXwSk62U8sPXmPF2iyymY83ShHt9
	DhgxxKvBKCmw+tMj6sLbrl3mwxsTGuBJE2VI7pc/fMlyLaZ93exdHlhaQpEPcxLvfwjYkoh6hg1
	yY/KewNHwqOYdHeJTKcwkVR6bNmBH7vwJB6RqLFUn4osXx3ePDqYbrG0REY55LA4Xg==
X-Received: by 2002:a17:906:6412:b0:c51:24eb:e5ed with SMTP id a640c23a62f3a-c513aabb094mr2216652666b.42.1796155818722;
        Tue, 01 Dec 2026 12:10:18 -0800 (PST)
Received: from [192.168.1.100] ([163.245.50.13])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fd431524sm299863466b.32.2026.12.01.12.10.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 12:10:18 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Tue, 01 Dec 2026 23:10:04 +0300
Subject: [PATCH v4 1/6] dt-bindings: arm: mediatek: Add MT6895 and Xiaomi
 Poco X4 GT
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
Message-Id: <20261201-initial-mt6895-v4-1-a7079f1d94db@gmail.com>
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

Add the compatible for the MediaTek MT6895 (Dimensity 8000/8100) SoC,
along with the Xiaomi xaga board based on it, which is sold as Xiaomi
Poco X4 GT, Redmi Note 11T Pro/Pro+ and Redmi K50i.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 Documentation/devicetree/bindings/arm/mediatek.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/mediatek.yaml b/Documentation/devicetree/bindings/arm/mediatek.yaml
index 26f096587631..13e5c31cecba 100644
--- a/Documentation/devicetree/bindings/arm/mediatek.yaml
+++ b/Documentation/devicetree/bindings/arm/mediatek.yaml
@@ -72,6 +72,10 @@ properties:
               - archermind,mt6797-x20-dev
               - mediatek,mt6797-evb
           - const: mediatek,mt6797
+      - items:
+          - enum:
+              - xiaomi,xaga
+          - const: mediatek,mt6895
       - items:
           - enum:
               - bananapi,bpi-r64

-- 
2.56.0

