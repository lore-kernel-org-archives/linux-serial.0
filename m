Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796489793;
	b=tEcdUDdVg0UyP3vox+7kI1pQkGo4N7mHc3j8IEUT6y+bZysQL1tQvZ7L3cgg+hm2VzAm
	 OnMQqOKM6JKKLl2w7HOzb81en8L0RmdQdTS0QJUsv5eLrVYL+z9oHBzPiaBdLP27MxLeR
	 VNBr9TvX8zPK1aAhk1i5TCwni5sE8njnJm9oxGWF1G/P87APqVf7kqdvvp/rItkOEpo8h
	 +E5JDoST8IAZ+qtcoeMs7iB21xXkMGe40m7yCgKk6qC8Nrci1KNhvAsowE9T4mM8kmvZz
	 HPoCBqzb7vMsgJ84X1nK1q/bnqrfyUSL9DMyXoyE2tcqdQjRpaiY7YsWQ2IaunyWITw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796489793;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=uZtZOvxQMA8AMgkRg0SWlRi0izZxAL/fFPbCcuvrkUA=;
	b=I95aW/iWErXJXkysxlhZtj1bNUTVCyZz8Jz7yk2edSlVVQiW8Vg8d0L8C/MKZUOp85Kh
	 fo4L831Eg5AnhxCK0+x9q/g9xHYc7HHt29Y1VphYR53Oj9mj9h2IiLoTjGN4Zyw8OQgJp
	 Cbgvip4M6iaKSoMcFW6/EgvAOtLzKo0HtYfMeY01lDKbSUsF/dx+gLl9EmY8DcLvQ05VH
	 phfwNEHxPNpf1DQAT3kGpwKsVMB78wKsGsrMFH6FLzBb7dJO3IrwB6Z2VEo5CiKgVH1jn
	 TeJd+zZxITEE+kfcb0pOUSxZtDp8ccq2oTjYzNLEShpPz7mYRbXbD3rd7TrgOs83EsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=huhXqr+I;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AB36606A33A
	for <linux-serial@vger.kernel.org>; Sat,  5 Dec 2026 16:56:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AB36606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=huhXqr+I
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb55cda775so11700525e9.0
        for <linux-serial@vger.kernel.org>; Sat, 05 Dec 2026 08:56:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796489791; x=1797094591; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uZtZOvxQMA8AMgkRg0SWlRi0izZxAL/fFPbCcuvrkUA=;
        b=huhXqr+IT16ZN8Kh5TkAf8iqKQRyiHTky3Y1UhvC4ZMlyLbkD5QIWKEGhhFYiDKrOx
         Xck4xTBsS8A0ZctX9dXVeh0Bw5TrEEugvQWwAPRegyqlRu4VPCra/JRi4QU3qm6uSygW
         WKtPady19bDtguhAB2oFY6UaoGsJg73jonQ5I0wyGdW+aWZxrp5iips6q3OtM5qjUq55
         jxwcYs0JjiDRgDAv8veVDONImzJSamfG5BDYtqs+hGrblMfrr9aE6hs2KDxhJF55bJMD
         FhUX6iN6QYRMHcIGgkY8rYuUEiyiEvCpOLWY4ylStVtenhvrUbAvfmrY8nEVFbddgqC+
         GB2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796489791; x=1797094591;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uZtZOvxQMA8AMgkRg0SWlRi0izZxAL/fFPbCcuvrkUA=;
        b=HfbQm8yCi8yKCsRPLIsEmCEyJ2P7ZunR+DDUdf+kmWPIW1A6uvC3rNavXPyE5EdY5S
         IiuZvSgXBqwU7sNfAOIrP9COB2NL2nVQqvsdp21Bw+4bZc2e/xaCYJK/VLPfOJiL4w7r
         rrn4GtRSoWDog/47ZuLQVP8kaOWBR5k0QIx6NegTm/N0icK34b66HTE8EzD4UbTD46Zc
         MyEuZUi1kYHCz2/vdoJSEzQHpJIX508CcShl4GBszFBg3OxArrN/BYB2WH+7XhzfUGpG
         4zgl5vQ0fKn731xYAU9L6sHKMT+xZ/LkJRlG9UWneQPnB8kbXm/Hnd11wA0xL4Mgm8Bu
         QPaw==
X-Forwarded-Encrypted: i=1; AL+hErGIBhvqXC4Sx9YejcJoY1qyktSBGWlNJFCTkNhXLJE144l55gMF/ziFkSAp6MlqUhdmgfkOQbi+CYyqNC8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/FhbRYJOM6DClkOCU3ZiOB7OBww+5L8SQozAbpJY3OlC+S6PE/
	mdNojLy/Onxu4C6josibZRht/UPwqHY8CEhB0mwM3s8VrKD/e7SS/jbf
X-Gm-Gg: AZFdTZdsuxBilNr3bDp6JiRovjcMYKz1ygH4rNAz8Jl66WT2IP8v3Q23L3eNmC/6/wm
	PoeuX8nIRvG4judbVofPgWdMflvSIXQJ29zul9OKMYmOKNDR12SIkEK57eysg5XIbIlUxDZDnej
	rmEa9msMI52qNb7HWaI01lJJfdbbCeyN/mpWW2nQrwRyij14p7adTbh+KuQBdUmc1t5htQYDppY
	Bj80YXl250akREOvJaLZj3YMDKx0YYQu/4VAr2mSHWtY5f+9Xt4UjGrniTOLYZ9lMzkQGWZHL6T
	7SlfMYe51Kl05gZYT1fSmWlAXbgxhP4+Q/dkYVVG+7i7speCRZufan5Bjf0ua3ubezLEHbcP9TG
	zT97vZtbMPzwDJUeu6xR5VElVFYU2ZuWTIyjuiy0qaYhG0F5wWb3uFFXkqwU7LDytgi5tduf9yv
	TBgJ6vB45sVHfdw/sZTQzS33Nu6xNaLyIPM72/mFMU/bi5eR43kACr9nLVXR/ukhn+hS/HnzpMf
	IerrTRq+1rhS3UCOhbamYfmfiSPZhl9MNIxQXL7wU8q9JcDY2PtvuT0AhrnQKggNn3DDmVA+G1C
	y1VyT6+y2gmxolPe3q5G+X+MWutjdl0UIbYNlCJEtGlJR0+x6fRS854CPufiBTLjaw==
X-Received: by 2002:a05:600c:4743:b0:4a2:1960:6fa with SMTP id 5b1f17b1804b1-4bbeb851326mr107945325e9.4.1796489791546;
        Sat, 05 Dec 2026 08:56:31 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:dd5e:bea4:e35a:320f])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17eefe6sm59769875e9.5.2026.12.05.08.56.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 08:56:31 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Sat, 05 Dec 2026 16:56:29 +0000
Subject: [PATCH 1/2] dt-bindings: serial: renesas,rsci: Document RZ/T2N
 support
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
Message-Id: <20261205-t2n_serial_bindings-v1-1-7d98125dce02@bp.renesas.com>
References: <20261205-t2n_serial_bindings-v1-0-7d98125dce02@bp.renesas.com>
In-Reply-To: <20261205-t2n_serial_bindings-v1-0-7d98125dce02@bp.renesas.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, 
 Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-renesas-soc@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796489789; l=1514;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=8G1anHnFTPYyGk4HBRbS4bFP9NeT4Gt5PlaT1EK0K4o=;
 b=9ifsmVs4e4AB7ZPuqGlsOtPkfgHUUzFWZuHSwxoIXAzk/FE4YZiFl+4S6tH+NnLfDFMYLEJUT
 /ZJHbVNNB32BuE4vMlHsptlwU0GXmV+qV3nhH2x29zGvV8Pdge7ZVnD
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Document the serial communication interface (RSCI) found on the Renesas
RZ/T2N (R9A07G076) SoC.

The RSCI IP on RZ/T2N is similar to that on RZ/T2H (R9A09G077), but its
serial clock (SCK) is not a fixed bus clock. It is fed by a CPG mux that
selects between the PLL1/PLL4 dividers and an external clock input. Since
the clock topology and the resulting clock handling differ from RZ/T2H,
add a separate compatible instead of reusing the RZ/T2H one.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
 Documentation/devicetree/bindings/serial/renesas,rsci.yaml | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/serial/renesas,rsci.yaml b/Documentation/devicetree/bindings/serial/renesas,rsci.yaml
index 85ebb3056066..4fc9a7b0a9e8 100644
--- a/Documentation/devicetree/bindings/serial/renesas,rsci.yaml
+++ b/Documentation/devicetree/bindings/serial/renesas,rsci.yaml
@@ -14,6 +14,7 @@ properties:
   compatible:
     oneOf:
       - enum:
+          - renesas,r9a07g076-rsci # RZ/T2N
           - renesas,r9a08g046-rsci # RZ/G3L
           - renesas,r9a09g047-rsci # RZ/G3E
           - renesas,r9a09g077-rsci # RZ/T2H
@@ -102,7 +103,9 @@ allOf:
       properties:
         compatible:
           contains:
-            const: renesas,r9a09g077-rsci
+            enum:
+              - renesas,r9a07g076-rsci
+              - renesas,r9a09g077-rsci
     then:
       properties:
         interrupts:

-- 
2.43.0

