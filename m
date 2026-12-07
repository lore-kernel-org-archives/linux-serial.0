Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668320;
	b=hpXYUk7+XkPn9LEANWG1XtEHE+BAki0ycqK7cISwN0iGt/aojGf22v28AHFIFL/M2ICP
	 0QGw+OJfSGSVqMLR8kq6oarj/Ps0Fr3aGKeWOD1jqy3bGSzB7LTBXinsMgWGv/rbq/eRD
	 vBXJmanBjdKg7zvWo2LNXPSpCJsclm0AnVP/0nq+gL0lJkzRXu3OSWOQAkdlDcNHafpz8
	 EHrnM//fLohKzlOkFHeIdtITXVo2y7tJ1S5u9/kd8nYA9v//+Txae51ul0kWykpyOuC9Q
	 cVkdQ7vxVBzg/9JetRtr2n03DdSygTkUMBqxw3y6zM+iwNdUDJooOo//75jhj8aWGuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668320;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=RFT6hQ8L6rVOgf9oXM5/AmpJyNHMvyk6C1zr/9wA3Dg=;
	b=uAktD0bEk59ouxU1lgEplItmr1uSMWcLfxfgMxJyIvK0R48f2huOjNKC1Wv/EBPiXLvN
	 2E09wbbl9FDEgqEVHzdTNBOhRXkuWkVCBoGOvRucx0wJYkIbYaizdVU0j27De2w1xW3x/
	 Ei2DeLawyX6jZElwXewg2iFPqfs05ELd1vEFYanvQIQiALeS3+tR9euqalb4EcqlH9Oav
	 j0cBbQhLfSJ+x+rrdkGb8hwzZ9bvabWz4WXosa7byhB2/1+1Gyq6djd1xgmdVzl8QehkJ
	 rmhW9lxOsU6CmmjdeqQ4ZjHm3KFOkf2y+TmgFsJEzhDHSvUqunicxXBNw9q3tRt55Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mVk25M5F;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B6AE606A33F
	for <linux-serial@vger.kernel.org>; Mon,  7 Dec 2026 18:32:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B6AE606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mVk25M5F
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so3100313f8f.1
        for <linux-serial@vger.kernel.org>; Mon, 07 Dec 2026 10:32:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796668319; x=1797273119; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RFT6hQ8L6rVOgf9oXM5/AmpJyNHMvyk6C1zr/9wA3Dg=;
        b=mVk25M5FJicejDC64SulbZMOmSdYL9KzNO6CLNHKuDJ97tAl+VxnMEExx4NcXnMBMv
         BQwSgfyGEJQP4Y9Gu/debrpvLSMkYntj2o0OKndA+RoBPsDxOO+Ewq6tt9rNCqfh+UuE
         rP40ybMGU9NbZdNjmjIGlbs0JP7nr2OszqA1DgGFrK59f6m9Xi/ssOh7pHayGp03/OUx
         VJ5MxU0Oahswt2uLCq1pAwSVgMp0Y1IXEJil/rmmtFHatRuMDHoQlinQPmt/X9DYYVI1
         TwjtcWgjBVTPRWgqTpRf21DLvGj1IKZRmTVQTRcgjKis5eSreRr13c4hFu6gT1SdPMt9
         M/ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796668319; x=1797273119;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RFT6hQ8L6rVOgf9oXM5/AmpJyNHMvyk6C1zr/9wA3Dg=;
        b=h7vBy0WG/z7bOvvMoaE4T901vs23tv9HHULcqq5vnGnfjorf2r5+ID6Q+Trmu5PzZq
         kabCU7tFQ7Uoekx8OG0mhmu0J4smDhbovwY+qvmIx1Xde2IJgHGj3zitAzXR2kbqCobf
         enzyFfGRiR2n+V94UXCxBvY6maf1tBuqIpCaElzaMy1fUz15TVb4uoknrzq6cQemrc3f
         2hqws0qFtWX+1xnGHN4MUavXyrGR7ZaVbP2G8fkfpSLWqHHjWRntXBgqcKvYOfNzcbXB
         5eXQNfuD3Z/fzQIVmcvfQ02KsDg8Ri58TWG15n2Lpv+HhSQ8700tCVy3hWnpLdQb46HA
         rQbg==
X-Forwarded-Encrypted: i=1; AL+hErF36LaTfHW6dGzVs/Io+Kourwj6aYltG0pFBRA3b8+U5Pw2Q+HkIh0Ebks6hBDqbG7ywQ12g9zjaZtwlIw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGoT9hK/LKO9fETIgeNAdK7W9Mha2bJWM9rXTCMYMLEyjSLwCzh
	64eWPPGoK/MoHPcpBm2rf7GXCgFqInFPVYGh1cuGAfA8brsToznC35ie
X-Gm-Gg: AZFdTZeabBkqmYsPCoXrSkAjqaf9x9MFuDMjtJUEl+62CWvsrEhOazsHAaLhf8ZjFYH
	BfohUq3giZE6t5PcU81viIH7ZGLS9rP8jMG4xhgoWHQJKEhci/mcdbNGG47Ij6wq019zh3JfSP5
	617INKh5PXOpdKS6Bm7Zuj7gVJaAiCbFsGjq6ktOWivMmCLkiXk1a7i47ByCAESVby/AwUoq4pH
	+dNcPU7l31sxfU88W8NesinQ3iIGeGDvXWueAOxgln3v5xsAEPXOlgETFuIxB3BBKQLQTZ3etVd
	9Q5NwqZJfmT39SkUELbl+acvvN7gSE8RlehSrq8OiR452U7JsllAAi+MJ2+hKwjrXjaRJS6kq9i
	ELZKHFrJTymuEaeCPgqp6FoH02OY3idmWkzorPQ9TXXMRahfcFiDzzRQN5SjaZY/og1Y2/mepUX
	hXerZCNVpvLun0DBjbkebk5ZxmxK7D0i7umMgaCUqXDBe8iCTK4Cqj1NkopLYltFRoXnl8qVF2B
	HyZVCSw7yNrA6cNmYVXltX9mP43T+AJfnyb5QkcxKlJVB2wqL65WHv511G9F1TYVrdwLuhTQp9I
	pdG7P2jX5SAzW7hr+8BVYkn0ijnAzgUk54Otg3O1zZRSW+g1TA8S9JoFgPTfNLof
X-Received: by 2002:a05:6000:4518:b0:4ce:53bf:f78b with SMTP id ffacd0b85a97d-4d1e2a133cbmr15038731f8f.4.1796668318736;
        Mon, 07 Dec 2026 10:31:58 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:69d8:d62:76d0:75a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172f363b8sm25744065f8f.22.2026.12.07.10.31.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:31:58 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Mon, 07 Dec 2026 18:31:56 +0000
Subject: [PATCH 1/8] dt-bindings: soc: renesas: Document RZ/T2N (R9A07G076)
 SoC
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
Message-Id: <20261207-t2n_bringup-v1-1-16d01baa330a@bp.renesas.com>
References: <20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com>
In-Reply-To: <20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-serial@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796668316; l=1844;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=c64g6fYCJfZ5W4jpVg0SSMG7AyVFqGhfkIXgjD43Cq4=;
 b=elDl7u1shkuTuYopIR1uZHu62oULEwqArCrsIjjbGjGLqVmQ4ERTlHTt0e2FBPxfa2OpIuozR
 hn6CryZVsqQApK3aIt+PByk7IQrcV4mnFYQSvwZCdp/skdpvROWqCf+
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Add RZ/T2N (R9A07G076), its variants, and the rzt2n-evk evaluation board
in documentation.

Board documentation link:
https://www.renesas.com/en/design-resources/boards-kits/rz-t2n-evkit

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
 Documentation/devicetree/bindings/soc/renesas/renesas.yaml | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/renesas/renesas.yaml b/Documentation/devicetree/bindings/soc/renesas/renesas.yaml
index 1673005a3d93..06a89f1c3165 100644
--- a/Documentation/devicetree/bindings/soc/renesas/renesas.yaml
+++ b/Documentation/devicetree/bindings/soc/renesas/renesas.yaml
@@ -572,6 +572,20 @@ properties:
           - const: renesas,r9a07g054l2 # Dual Cortex-A55 RZ/V2L
           - const: renesas,r9a07g054
 
+      - description: RZ/T2N (R9A07G076)
+        items:
+          - enum:
+              - renesas,rzt2n-evk # RZ/T2N Evaluation Board (RTK9RZT2N1C00010BJ)
+          - enum:
+              - renesas,r9a07g076m30 # RZ/T2N with Single Cortex-A55 + Classical CAN
+              - renesas,r9a07g076m35 # RZ/T2N with Single Cortex-A55 + Classical CAN + Security
+              - renesas,r9a07g076m37 # RZ/T2N with Single Cortex-A55 + EtherCAT + CAN-FD + Security
+              - renesas,r9a07g076m43 # RZ/T2N with Dual Cortex-A55 + EtherCAT + HSR/PRP switch + CAN-FD
+              - renesas,r9a07g076m45 # RZ/T2N with Dual Cortex-A55 + Classical CAN + Security
+              - renesas,r9a07g076m47 # RZ/T2N with Dual Cortex-A55 + EtherCAT + CAN-FD + Security
+              - renesas,r9a07g076m48 # RZ/T2N with Dual Cortex-A55 + EtherCAT + HSR/PRP switch + CAN-FD + Security
+          - const: renesas,r9a07g076
+
       - description: RZ/G3S (R9A08G045)
         items:
           - enum:

-- 
2.43.0

