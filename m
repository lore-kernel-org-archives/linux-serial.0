Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796155823;
	b=aJ2ZfFqWtTsBym9vXLw0U2zxrzRRm9SA8OXmkSFJpjGr9pf9PSDL40IFsqwu7yFcRSvj
	 4wGxut8owUBYJvjjYxQPGS8tIOB0FiVBcuyMyKIFJh3+wV86npDjLxAfOE9cdkti1TVno
	 WZm1ERa0tUTv8XDLp4ndD6Ox2pwtZwMjCmNW81dvDHNMLmKqvfy6e2qr9xOFD1QxTTxSQ
	 ZZigG66+AdsglnoMa0PPEQSKVO3vQ3ctYv+tC8BtAbaiPNxS8J2b/zVAdIPnPmmm4CT5J
	 JSXH+++9mwKJrrkB5hU2E7+6ISj88nHUmMKNUisokH/vWEzS+2W5JfnUx+QJXkU9hlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796155823;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=zrT6DbEJvz4ECExg43FNwTLdWyOBlYWHwiOjUGlCrug=;
	b=gfnXzcuV28hod3kyKJpAzpSuN/ADgWqnxA7Lw/CftNlCVJO2f/fWOgEj5YXizDdil0um
	 NSbftUv3uRquH2xyiLMlbfO6rYhaxbAM71wN+xzhJ23CLN5F/pR/eca1vwtggsJZDHWmc
	 83sgHM4CfdWmEDrxdQsyPFz39BqnKAadZR9MNOusdN2v85dKrpXCycfEJ8QQ/8vVPWUaI
	 aljcNsEvfMjAVUtc/RNKp5Zes8yWvcUIiOzw7aKKUzQXqTM+ekUmzdKqp7AIa0S0AyI+U
	 x8hVaMIseuduTwgEVyRCRNN/swJmnO2cCK+g2dqQKfznEDlXM/D5whEREXqh2tSb/Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fJkUG0ke;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E44BA606A320
	for <linux-serial@vger.kernel.org>; Tue,  1 Dec 2026 20:10:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E44BA606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fJkUG0ke
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c50e26763a4so1120135866b.1
        for <linux-serial@vger.kernel.org>; Tue, 01 Dec 2026 12:10:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796155821; x=1796760621; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zrT6DbEJvz4ECExg43FNwTLdWyOBlYWHwiOjUGlCrug=;
        b=fJkUG0keON3y6pVcj+MCKNmMy9tkosGtXqZ+vaScx1ax4oCFt4kbqrAlQgjhY6W7qp
         il3kKRwBQwtxRV/QHSynIArAr2x0Rx9clcwCJX8uCpRE4PHFx4h7VKdD9X2uTuNa/i+/
         wJPG+rxEZMkptvExM33Bv2pG+kJTYukobg+CJo8AabgJWunraLgalnTkE0XgAEISXQlc
         zbI/QSAKD0yy1L2eVxGZQDesE8sPiG4hJWg9/1ktTz3lpB0IrIAZzkk/4vZLaaIuoIu2
         8s/wBFddz/It4ntEUVfKyY7kmK2bVeVo/0kRi7UGCqtcZG8taWOO54VvpgCyqd0rpzTf
         bTKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796155821; x=1796760621;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zrT6DbEJvz4ECExg43FNwTLdWyOBlYWHwiOjUGlCrug=;
        b=x66Pqgdfc37CD6Xzzs7Hsfpt8lvp7BrM3j6NWEdkawVl66U8EoEAlfTYyWRG+Z36QD
         7g++c8sloSAXYyMp/ss5YUJoZD76ko6hTPXD/O7Hf8/JOULMK18Eu4rgd9EZnI4o3xOl
         IHlZaNhJUBXTJIFVoWs39hNUWqhi2fHVYYTTRcDgF3evsI89HWCSKxF+R7TqLufOVAl4
         xdsFfxjQbJRbrb/WX5LVvbJkaiR4cZQZbOYlowTdJI+Ucy9Fa5zN4JFi/DWoWn5UE0Lg
         TREj3Di1q/b7Vc5+uYQQbyIck8sokBuUb00KRRWWrouhlD+UNOh6Q6s2Jqn3Y/SoNrD2
         BHBA==
X-Forwarded-Encrypted: i=1; AL+hErGnP1ronBG98GAGw8xo79KsK04WAz0WA/uAy1pzgD09eUX6SsWNU5TOCwkLG+I6XYvtmhYePysg1AUUmCU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/2zewkVM2VelqR0vlBJCJXm/NU279M5ghv1ScvJR8Gpc0frc4q
	Pszv1Ptpf3zX7Wq/EjA3pH+zmEP5N4h6i9zhdNEV30uwHs5JtiuB0yB3
X-Gm-Gg: AZFdTZcFoWtzfV4aKrP5xSILpfzmBzsTMow/wC/LdUsjYUSLgwKQJwrlsYmeBHNK2Jg
	ySJ4UAHIOZlkUJl0tyfGa1azbi9Kik4QZGNjFaKxzGpQswXz1LVtwNERf85DKkMLadp5+8PYZqr
	i60IxLHVyb0hCgDGclAR/La0FlAzxQVv25ZwMEme1FDu3EkN3MwtgbzHr+iYVXX0xoTlI8e20IB
	p9q0hM4bJe+miWaxtRltatdrwyLYlyksx4Nse8qRjV8s9LHXZ0e97swwPX35tcA9vJakPn5giLi
	8qAd+AVgX+6jm5zezT1T1KGeKBwQqBLWEHPA9ZmiIh9905uGF0WzdJSrf5PF2pJRi+punZJ+Qsr
	UjwbORk99K0sxE032vMKEwuvHiisaVxeqXhtUG4aS3mFJzK32NTOje9gv2nqhKI3SSKxjTBqX6F
	A/pY4mRuJWlppREu6LhDPHrJSKQqRqyq7Zd9WiB4Q+W3fyBUfDj00RgAoGFAR0Y9t5ta/iRHgMq
	NiqzbDoLMWB8Fi9IJYXyFfLuZuFF5jVJY2XEWT28f2pXRwvIQx6PHMqUmKlKGh+ehlcaQYBh7C1
	+O08KxAkA9SrhVoNkvwPZ+3hlcqZY/QIT9mLnx14wsxpbG512m+CqZX6QOe8ZFuI
X-Received: by 2002:a17:906:c10f:b0:c51:b21d:72f4 with SMTP id a640c23a62f3a-c51b21d76b4mr1872097266b.36.1796155821335;
        Tue, 01 Dec 2026 12:10:21 -0800 (PST)
Received: from [192.168.1.100] ([163.245.50.13])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fd431524sm299863466b.32.2026.12.01.12.10.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 12:10:21 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Tue, 01 Dec 2026 23:10:05 +0300
Subject: [PATCH v4 2/6] dt-bindings: serial: mediatek,uart: Add compatible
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
Message-Id: <20261201-initial-mt6895-v4-2-a7079f1d94db@gmail.com>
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
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.15.2

Add a compatible string for the UART of the MediaTek MT6895 (Dimensity
8000/8100) SoC. It works with the existing driver through the
mediatek,mt6577-uart fallback.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Reviewed-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 Documentation/devicetree/bindings/serial/mediatek,uart.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/serial/mediatek,uart.yaml b/Documentation/devicetree/bindings/serial/mediatek,uart.yaml
index 5bd8a8853ae0..a3969cfdea7e 100644
--- a/Documentation/devicetree/bindings/serial/mediatek,uart.yaml
+++ b/Documentation/devicetree/bindings/serial/mediatek,uart.yaml
@@ -35,6 +35,7 @@ properties:
               - mediatek,mt6795-uart
               - mediatek,mt6797-uart
               - mediatek,mt6893-uart
+              - mediatek,mt6895-uart
               - mediatek,mt7622-uart
               - mediatek,mt7623-uart
               - mediatek,mt7629-uart

-- 
2.56.0

