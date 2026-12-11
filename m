Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001988;
	b=sCbIYUrSP9OdqGpnyrFBV4z5ferwEKMLLd5RjwxFCFPfwrdGiBe6u+bD1OAfaVdEt4Pj
	 qnnh+ChcaTz2kusKcJf/sccAkimh7lz2x8yDaRfWBEGYkCMNYBMeQnFMfbfTLOyieJfTb
	 QwYWfwVeaoIw1ObZTIw0nQVHSVY86btLGPeb8fHRc0L9oOchOaX95u48wtuQ9NSnDZfAH
	 y97XOyIxE8vXTohzUuf1OblwFygiv5qqhc898fCtcx1eNBxGc9tu6Zfl31m3gQFsqxbmK
	 4gGesr1DB6lP98dlqBeIWctsBHEBDyBlCpuyA/xxl8XxDbm4zX9swikUaUZcyz6rJug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001988;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DOoA1laA3VUT/r1a/H7v4lAfpWhhBY3ApyG+RELDgkc=;
	b=1nVHbL4PLjeq9I5annU3QLlkXtf/1MDFlwZl/EZtb3bkP/WagXLv//K0L3BIzI8FZ3XF
	 H1FEmColqQg1WI0rXHX/uUnXI421ZKbCK+FWpHA3Dj2xDql/ehBojkdAcHeLPEv2b8z9q
	 MXSYY1eMbdv2RTnRFHPctz3MHlEZTxo/qt9jDKpc3JT3ql9eaYEhxnK0nkGbMSWGiJU7g
	 BM6OB4uc3Niu9ifLncQObXwu0BnA65VxjZc4hmqYMM8Im6OvvOgK4pkU77EzEVYv2HLmQ
	 0fEzedXt6a0lCSHG7sTXDiBLW/yqgg3ZG3ge76s80zaD+vO2Bs7tjURAFKgxARgq9RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bs2p6HoI;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3489606A32F
	for <linux-serial@vger.kernel.org>; Fri, 11 Dec 2026 15:13:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3489606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bs2p6HoI
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc1ec9e134so6314795e9.3
        for <linux-serial@vger.kernel.org>; Fri, 11 Dec 2026 07:13:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797001972; x=1797606772; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DOoA1laA3VUT/r1a/H7v4lAfpWhhBY3ApyG+RELDgkc=;
        b=bs2p6HoIWPDTPsficb3auqJehN9TdSDzbv/i9TKykmnaCdNJtomlwWji11kXOMHU/M
         o1+/xJGAWAC11dQT1LkAJpnSE23BLKnkQr6q44VSKbjpJh7i9qgmNx5MXuEFmgWSI4CV
         6ESTqxNErvQkmWEd4azPJHF0pztCNnJ+yPgpTRkmviF9SvIBLVlA9t+H4lzY9exIgbI8
         +TCLrKidh9/0paJsqacGbuISH6O3M35z9KM0HqPqA7rcPakQzhWsSBfqvFt0n4omgRLH
         czMgA6cvlxkIeAKHIm6RbwsKGZsmgzMiRyga5RqPMwxXDLpTua+4lVo65ktk9sf4QWui
         Axxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797001972; x=1797606772;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DOoA1laA3VUT/r1a/H7v4lAfpWhhBY3ApyG+RELDgkc=;
        b=mSxBKRpPVfY5P0cy2EGrkRk1BZbofI3+Ll9/Wf0U2RvA1MJ8wol0sfjq4ETI97sipl
         GLVx197VV0iK8+syFYcRJO0RO4zNsj0AnnhIGanDPUD7u3GrjZ7+cxx2Dp7Zetmdp0vJ
         sWEJMkDCZr9vE+BWdpht0btSnLNqbePxfjMQz9GHnia6qfMvkcBXGRqhnxBXvcIWdVcx
         /GYR9f7fGdNIMmpFfOs564AlivTRAyQFq6wkxCh8k6RxBlheY3McXYa3jZUpGE00A3O4
         RLyow/FltuDPGxllrkC4PXiWH7dOvVaMeOtS5zSEcyP++hqGLVb1lpOjDITf3nKjvpDL
         GW3Q==
X-Forwarded-Encrypted: i=1; AL+hErFNFRdUAFTG5wpsSMBPu9VBZa91e/IC/43jCyKNxw3fNfFCWk4Fp11EfYPmuCnv4zB7sEexfn66FHE9ycM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9xbB/t2Nuxo4IbMdZ2RlwoAqeiVtOqkkAnOf2fRgviGEpClDrD
	d3K9/uyT4cYD69hofG0UCBKlDwKK0ip3Rd2pav3y3n9FQbozRyZ6Jxda
X-Gm-Gg: AZFdTZfqgudvKN+JnoGo+bxiZImRg/qqb0LWzSxuQB9Hg60T6rwzCtFNDEmTeGyGShj
	LQ0Ydw+3972pydjtdBk6iD+fLtQlldppOAv1Cryqjf2fO1M1OcmE8amkYjZYukWuSBtuTqgTUHN
	Jzc8n56m7GmtV3Zhak8SmiND/MbhxP3QsadkRlgnwhALW2twYM2uFN2JV7XBOmPakgD5u/RL4ts
	KYVB82MPKcp4wueXsGEC3R+8AkLQQD2B9eN6icc9tLaQFAhOiI4k4BDucVzh9/IiRfT94dQWHa2
	9t37mBjWTZqdE592XB2ahMzAiZubc9Pxoi3A0YjAGUwD9gcVWLHJPkqmIRt2HXfCvaGmVYWvFWA
	ACyd4I67ngmSslVG+kgBDFkWkV3hvHL1tD55yvGTFlQMFlKZFu8H/TJhr8GoOvkJ+ZPsqRGpYLx
	LoRENS1kH6Bxyh2SIPmPUZ4Tp9eJCAbU7dqdcpqZneXzpEiGXm+ZVGjMbhtLLZWpnoSZu/rX/T3
	DiMHdYwcBDA8u0CVJXIkr+MGKVspG3x8VZASkbQfz7UoRbQ2iEJvy4tSpbVcQUIwDfQzf6XXZJC
	cr8CYV8OCkMQAQhe+Vb8J6eP/yDNnCM01wNOE+uQlKQ3CUW3nu4=
X-Received: by 2002:a05:600c:19d4:b0:4bc:25d4:b8d7 with SMTP id 5b1f17b1804b1-4bc27be0f8emr56898765e9.29.1797001971760;
        Fri, 11 Dec 2026 07:12:51 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b1c383sm43403975e9.3.2026.12.11.07.12.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:12:50 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Daniel Palmer <daniel@thingy.jp>,
	Daniel Palmer <daniel@0x0f.com>,
	Romain Perier <romain.perier@gmail.com>,
	linux-serial@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v2 1/2] dt-bindings: serial: snps-dw-apb-uart: Add MStar MSC313
Date: Fri, 11 Dec 2026 16:12:46 +0100
Message-ID: <20261211151247.1591079-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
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

From: Daniel Palmer <daniel@0x0f.com>

Add compatible for the MStar MSC313 uarts.

Signed-off-by: Daniel Palmer <daniel@0x0f.com>
Acked-by: Rob Herring <robh@kernel.org>
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---

Notes:
    Changes in v2:
    - Add the compatible to the existing enum of SoC UARTs that fall back
      to snps,dw-apb-uart, instead of its own items list. Same schema, so
      I kept Rob's Acked-by.
    - The dts patches of v1 (3/4, 4/4) are left out. They go to the soc
      tree once the binding is applied.
    
    Supersedes v1: https://lore.kernel.org/r/20220324124402.3631379-1-daniel@0x0f.com/

 Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
index e2ca126d58ba8..c24225a02d08f 100644
--- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
@@ -64,6 +64,7 @@ properties:
               - brcm,bcm11351-dw-apb-uart
               - brcm,bcm21664-dw-apb-uart
               - google,lga-uart
+              - mstar,msc313-uart
               - rockchip,px30-uart
               - rockchip,rk1808-uart
               - rockchip,rk3036-uart

base-commit: 0fc23d8d9db8e31249755a7954546703ae22b870
-- 
2.53.0

