Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796122248;
	b=P0p43hlZJoJl9kJ3jlbwvvTlAgj7dMyy+9LiwMH3bbJqrlHhmNC7Fw4Ofs26CWJw3m9Z
	 SmKivKI3uBqoTT6Puf2tPJZ+k8Tjxg/Be2BE7nzATmpZIWeYVeBJ66Od6FHPQq/lqMlZh
	 opx0xRLxq3AV1cu/QRlFtuLuO8/EHg4zGG3fxhRWx4aylUZvT2ygwq2ecIMpHvleqBbM5
	 x2Q/0ObMv2nXYIaA9Uq7y7IY9+9mVn0Ed/bu5oL6cjA8SbBXi39W2YKOz4AR2By9mdo1T
	 +fkuHucWPxihFQmjNaTL08OnaOS+tAKdWAmJAcXvu2dSxyYfUay4MIsvfAEilKs8qcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122248;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=i26nNZwr87DRXuaXqOISNBOPmd1uRWqt32rMLpo1TPQ=;
	b=FeUKq5Kgjp3FKLrS8HjxzWatJG0yaTuvLbcd4amo7J4svFLvapV/G5Pq81ARVPN+3pJm
	 7DklbpOs+OgVRGSCG0qyte/KyoZ498uBbA61L49m1TTYZunhPvisDjPOIUKZW99IGHd46
	 jw8xpEIkXh49GFKlKpdSPtF6uz0mR63UV46RVMjX5xJWcsuGU3QpGL3/yar5Bqrn/AXkB
	 5COKGtG7zBAvUyz7GYWoszwRHSdiQV2Glx4N7/QKxvs56NmRjAOALVxc+MFv8S0rO/Yw7
	 zdqi2w9bgRaFWcq1uVXkKreGvHSRpRCKKJQ4ht9kx5H+OrNZhihnCdgIRW8YB/d9BHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=djDS8dJ2;
	arc=none smtp.remote-ip=209.85.221.181
Received: from mail-vk1-f181.google.com (mail-vk1-f181.google.com [209.85.221.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B4D6606A327
	for <linux-serial@vger.kernel.org>; Tue,  1 Dec 2026 10:50:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B4D6606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=djDS8dJ2
Received: by mail-vk1-f181.google.com with SMTP id 71dfb90a1353d-5eabf243d05so4396756e0c.2
        for <linux-serial@vger.kernel.org>; Tue, 01 Dec 2026 02:50:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796122247; x=1796727047; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=i26nNZwr87DRXuaXqOISNBOPmd1uRWqt32rMLpo1TPQ=;
        b=djDS8dJ2NH7x2hYFQ1l5NNcD6E3TM4NASM3cEu//kJOhvZsJ9lsKNQppyccTw9sns7
         wjW9u1c/lK7ZsfstnJznNQh5/CrAhslSG0ahirD+80AYAkQcGlodLj4vBxbek7OP5Uzl
         7ucS/dV2Sm7MEUNxgW7A1BFdzlMunLQGs3SAhm4JVHM53CQKI0zsLy8P0b2YUctZxcx6
         2fxi9H+2bDWg/bjYDuf1NsS59ivBrZo7Hws+8/34PI96yKBk2ep25Jy94NhgD8UNrkMo
         23gha+jfDB6dgCQoQLkF/hH6GJZcu9FCbQDyYd08EG5dJ0/F/L+W/UfQRtEipeysAd9o
         DAoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796122247; x=1796727047;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i26nNZwr87DRXuaXqOISNBOPmd1uRWqt32rMLpo1TPQ=;
        b=PY6d3ftGuoPoGmB/hUBy2vS7pVjb8ZGJGSa+srczq/B23dyJsmyCicAQeBxAWGpCat
         Kb7Cr9DxArJAnf8BPbWrx1EjMnD72iQUH0kuMQz0dHjmw6TeFgvxz6/rhIFbZgoyvegk
         ahKLHwlxt10vm2ZF61NsgZVWah3Xt675Ca83ANaFLqgVAojZOaCNEXBb3qg+dste724X
         uB9qimnzWu0pmcBLAnriTzKePlWP6YCAM5ldB3dCs5g4UH8k1KfoKY+oqucCFFsIydf7
         Z3sJCElAfwZJH1lw/oel8r8Ru0DWgfgz+OjyNazTVDok2iGKGq1ZnA9cPuK7w6Ygj19B
         aPaQ==
X-Gm-Message-State: APuU4Z8MYBWPf+VRFINibW035owK3vVcUvRPLbFnPTFu93uAifyW46Iz
	1Wm6LIYcqakxG0MqP9MxCrIZRr96Ot2WaM+R9Ybfh4IgcYU8CIZJsbSOQ9E2gGOP
X-Gm-Gg: AZFdTZcKXCLO5UAHHwhjg4bpgUaZv0wiKJGAFRY2S3KBT374R7xbEVQIaKw2lhwNYk1
	0Fjeb/O98w5Nq+LjyfNSf+u+kWyBOsP+TMCZAacVnXnqCXbjrlCC+vfQpbGwheiL0Wdp5utDFwr
	uk+5mnCexaI3VjKQIRPwVuYoyDl9f4nd5m9SgXuxTF/v7qIKGWTd9ARmbZqEh+0aKogyvq8XmXM
	Eexcq7r5T3psA/jhTL5tHG9uLxY4W/6oZLbzWpS2s6tGVE7/bkU4af3u0JMR3qbzVVOuGjNiLq2
	46ncN7SSZAq/+snRHFdrTg6/R5ACGf0n1NBWaWKdyTogLb/oRrnc5TGQsua95xeXRMSQDbt1pko
	E7kNMVqmm6+Q8WeUideIHx2QMMxbnVZKhd106WJkseeg9KiaryyPM5InjNcfSqslGHVgXS5GM2x
	2OH5KqUkJ2r1MmZLe0xZxjLcjFpxk5swUk3rMdDnFwPNm7zfByf4yQSqTsaXKuSxVJkhvmZYxPl
	Jieu+CrFdCR76S+nc1iPEI57LxwpTUKrdCCJ4snoZrJ0Qq7Kj9WkcZFwU5EdXDiF/wPSyyz1KoB
	BXx9K4+n/i/9R5I3l+tq5UsFhyoXwUCTTt7OJqz7oBr0fyOBT2hNMom4Z8zurluBiX+fHRSaBLi
	aNvLR9vsV8dPBOKLW3x/HSxbff8gUusYWoA8fhz4A2kU/wDjF
X-Received: by 2002:a05:6122:338d:b0:5ea:bfba:f540 with SMTP id 71dfb90a1353d-5ee8adf0e25mr25035593e0c.1.1796122247255;
        Tue, 01 Dec 2026 02:50:47 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa42:d9ac:e1d2:86ee:e41b:f19e])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5ee8b42f564sm36291404e0c.2.2026.12.01.02.50.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 02:50:46 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: linux-serial@vger.kernel.org
Cc: gregkh@linuxfoundation.org,
	jirislaby@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	andriy.shevchenko@linux.intel.com,
	ilpo.jarvinen@linux.intel.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	Andre Przywara <andre.przywara@arm.com>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	Conor Dooley <conor.dooley@microchip.com>,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH v3] dt-bindings: serial: snps-dw-apb-uart: Add Allwinner A733
Date: Tue,  1 Dec 2026 07:50:34 -0300
Message-ID: <20261201105034.19895-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The Allwinner A733 UART is a DesignWare APB UART, but it needs
SoC-specific handling so the driver can avoid stopping its clock during
termios changes.

Add an A733-specific compatible, with "snps,dw-apb-uart" as the
fallback.

Signed-off-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
Reviewed-by: Alastair D'Silva <alastair@d-silva.org>
Reviewed-by: Andre Przywara <andre.przywara@arm.com>
---
v3: send the binding on its own, as Andre suggested. The patch is
unchanged from v2 3/4 and carries the tags given there. The driver
patches wait for James's divisor fix [1].

v2: https://lore.kernel.org/all/cover.1792439398.git.vinicius.eduardo.pedrosa@gmail.com/
[1] https://lore.kernel.org/all/20261027-submit-serial-8250-dw-divisor-v1-v4-1-41714a75e15a@gmail.com/

 Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
index e2ca126d58ba..532392dd54cf 100644
--- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
@@ -60,6 +60,7 @@ properties:
           - const: renesas,rzn1-uart
       - items:
           - enum:
+              - allwinner,sun60i-a733-uart
               - anlogic,dr1v90-uart
               - brcm,bcm11351-dw-apb-uart
               - brcm,bcm21664-dw-apb-uart
-- 
2.43.0

