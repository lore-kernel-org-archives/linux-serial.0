Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797601380;
	b=dwrPuLj2PmQthD/mC/V57qduhR4t1oH2B0SKbx8kEvKNb0OmOG6Fr3HkcUbtTrGtxU6S
	 oMPOXkv30OfHNr7pIc8LVoYEF/0+0iy50rskgVljKyweJt6M2kjhIhx12JWHpm3t6rjak
	 mXm4wS6jqRtQ0RPldmEVrMQRjOJxI2hm8XpE+wGqn7UH8eEZvNKCw4iKza1gbO435nEfm
	 pTRkx1AFm8XAx8BndpqwtJ7plNC/5DMYnYBFy5E6eUvZkXiPr7dUSs2fCiohxXrAr5/Kd
	 ntPHbXlNLljZ6Vm3cO390oE1IrDkUUy7RYk3drDMULuVynmGjuZWRqUI/tmLn6ArURA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601380;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=fJWIiwKixpI5namsUaw6Em/YEk5k7gU8F36MTHVSVpw=;
	b=le6TD6IsifOz4C4O/zKO5vvL8De4wiEWPbfwMfQuVSd2toDNcNMPGsT2/tQSycMMShuu
	 NuWCvCyP4zDQ201BcIJHGI3rq5AQtZZV4mSNB5s56PgVRBHx+ZkLD79zkJgxNpuAN1QEQ
	 qWVKDi9cfWIZMvUCchdlpOtKlwHbgLb9kqbI2VRSjBqxIgkf75tzkGS/j61Wedwox82d8
	 kFwb5M7zAuOTAt4pxQ6BnQnsOOksyaukIk4rT2bNHiwGGTjcOap38tK5wXFAOHRBaM7y2
	 MYfidNu/DidBtYrptkKh+otrxPRVV89kTuAoRIVaceo/5plyJeS0W7YsqHaQ9z2/IzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lt5F6g+5;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE424606A339
	for <linux-serial@vger.kernel.org>; Fri, 18 Dec 2026 13:42:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE424606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lt5F6g+5
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso18698025e9.3
        for <linux-serial@vger.kernel.org>; Fri, 18 Dec 2026 05:42:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797601378; x=1798206178; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fJWIiwKixpI5namsUaw6Em/YEk5k7gU8F36MTHVSVpw=;
        b=Lt5F6g+5R1IKBVDmnppDKb+t2reOsF16O616C3945dh1scJv9qW8apKOFsxBKFlsjB
         dIodhUtLgyGpj4AqGfRVbglF3eemtWqrW4IZuPxT0OXzvNwlzPQUTcrbkdAbSw1Q3S7b
         FSvUtzcO4WuMr3KMbHa495dF9P48cuOIWhhtvdnKjFXnBdALy+oTIvN6U2CH7kRYsB22
         XhwhJJnOPHBDAV9Y5791bTN0DQtyRuBRuMd4iQN1HGGsbqXTys+Jfw52dSVpZwvKqVUS
         74it0gri1zWgir8OsCIWanpLVp6dMSnIX85ixfQk3Weh8BOEMK7/jeYPM4PbrzVePYzU
         As+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797601378; x=1798206178;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=fJWIiwKixpI5namsUaw6Em/YEk5k7gU8F36MTHVSVpw=;
        b=Atn5v4EegA4iQoRWZY4XEL95E7wTRhPAZ7GtHzs1wHWkVUmgoaiA7bVuCaw5AcTI0S
         LqUhc33N0EesTYz59tyoXNaGOkOefPwVVc82NprVnty+UP1UYDjwB/GvUa+2dtN1Pljj
         crG1kjz+j9m6dMdADMCyjr/4jL2dZK7df2Vrd6ZC93caSLT0S9EYFxWrxI4WdWnVo/xr
         QdLeFfDANPk08n0vBzyCEB9ld7dq8bNcPM/aN+cAPNHfsqnpJSxWtjt7MgHtn7uT6bCx
         1zjFLCWVqaFI/w+Qfr8Bz8Rhyt2u7JMVJDVJKFrWa3s1qbvE59aDPn+bMhYq850UUU9X
         EjyQ==
X-Forwarded-Encrypted: i=1; AL+hErGcTfjiOz+c7F+BQn3r3NNmjxhKCr1fmjsCBq/dXOp8u8TKfxfsRyrRBNGV274dtn1qFf5Inu8E+yFU+xM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxhYz4pMmvdczQEgvwOqru/rdkwvrrrTRxiHDvQlSyxd4I7ypm
	3PQbrJingKnd4/b9OwJi9TWPt+QVSAWRigAZ1JxW+8rqIctK0UcBGRnV+j0Tvg==
X-Gm-Gg: AZFdTZcLB5Gs3k+tBBJjAKPl4Op5h06cJkidCYzWM2RdclmB31tgVD2PCe+dSVR1e9K
	u9e6GZcslNYZaVv4kuX5QFOq9GS+Gm6it1L5VmcojqAafV2v9L3TI/gxD9aBlfAEPeho6hvPyAH
	tVhFY+SDInPtgVWQs6eaBlO8dzGE65A7sXIJwgXDjYQLYyaMivEUoI6afPxV7Sc9JzhTEtfFTIo
	PyaWI2PLoWlmdm4PjjMI4S0DOcLCCN7CyLgp13R896N9E8v3WN0iEY7vmBUc9gExwTvkiIyfwwf
	9oRY3PAI+iu+BCy7fsRbO4XoibsiMnq1pOvn5ywoajFI+hx4ZmPNrC0KWgO5stDlh2t9/+My5wm
	XLJkGCJSMkJBDXPpq8D1x8CwDPDNlGjevAzYyXWS/j/pegKr3otYiUNyamU76o8ngznkVaVfAnI
	zsjCsVL5gFnfXz9qHuYLglPdtw/OhBXrPJxzi0xzDFxIa6hmyswTlxCYUFfjYxWy9fqljNS6Lo7
	WoQNojKVpEbR9AdOfw3adyqCZQuQPmRR30DugEJRQ+/8yXvPI3Jur17GBYyG9L/GvSAr+oXjPD/
	YCHJ+zo5WZRzgqIIBLYYtJZvaVnJ28ZvWshzy+6dP7vjyd6O2MidpGu+Qc1C/ApYM+sne7roaER
	mif0RJUxxhKc=
X-Received: by 2002:a05:600c:474a:b0:4bd:93ff:caad with SMTP id 5b1f17b1804b1-4bda5f73518mr36869435e9.33.1797601377978;
        Fri, 18 Dec 2026 05:42:57 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:ccf6:690b:d30c:896b])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfe1070sm350790605e9.15.2026.12.18.05.42.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:42:57 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Fri, 18 Dec 2026 13:42:49 +0000
Subject: [PATCH v2] dt-bindings: serial: renesas,rsci: Document RZ/T2N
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
Message-Id: <20261218-t2n_serial_bindings-v2-1-043164b3527a@bp.renesas.com>
X-B4-Tracking: v=1; b=H4sIAFg4JWsC/4WNwQ6CMBAFf4X0bEm7QqWe/A9DSKELbKItaQnRE
 P7dwtGDHuclb2ZlEQNhZNdsZQEXiuRdAjhlrBuNG5CTTcxAgJIgSj6Da/aPeTQtOUtuiFxpaFU
 PpiwqwdJzCtjT67De68QjxdmH9xFZ5L7+9i2SCy50pc5SG6NNcWunPKDDaGLe+efe+C+4WF1JK
 G2HAr4F9bZtH12hTAH8AAAA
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797601377; l=2354;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=iEOJgMRV66l3skJr5ayFlrtxeQo2nQ0C9Xg04u/FyI4=;
 b=RvO/xXsf2pwQ4+gzSc55JQUlmp0o4b8Y19NgBCxT2/j57F/rBA0slstQ3h8j6kG5+GFqN9BhO
 2WdrbPXxd7eAT13fv55rKzb3Jk2TTGB8W3siqwQdD0UJEfyqXwtQ8qy
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Document the serial communication interface (RSCI) found on the Renesas
RZ/T2N (R9A07G076) SoC.

The RSCI IP on RZ/T2N is identical to that on the RZ/T2H (R9A09G077) and
RZ/N2H (R9A09G087) SoCs. The only difference is that the PCLKSCIn clock
source mux has an external clock input. Hence use the RZ/T2H compatible
(renesas,r9a09g077-rsci) as a fallback.

While at it, drop the redundant "# RZ/T2H" comment on the fallback
compatible.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
The RZ/T2N (R9A07G076) SoC has an RSCI IP that is similar to the one on
the RZ/T2H (R9A09G077) SoC. The difference is CPG mux lacks an external
clock input for the serial clk(PCLKSCIn), this difference can be
handled by cpg driver. Hence use RZ/T2H compatible as fallback.
---
Changes in v2:
- Updated commit description
- Used RZ/T2H compatible as fallback as IP's are identical and CPG
  mux difference will be handled in cpg driver and dropped the
  patch#2
- Dropped Ack from Rob for binding patch as there are changes.
- Link to v1: https://lore.kernel.org/r/20261205-t2n_serial_bindings-v1-0-7d98125dce02@bp.renesas.com
---
v2
- Updated commit description
- Used RZ/T2H compatible as fallback as IP's are identical and CPG
  mux difference will be handled in cpg driver.
- Dropped Ack from Rob as there are changes.
---
 Documentation/devicetree/bindings/serial/renesas,rsci.yaml | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/serial/renesas,rsci.yaml b/Documentation/devicetree/bindings/serial/renesas,rsci.yaml
index 85ebb3056066..b5a13700d5ad 100644
--- a/Documentation/devicetree/bindings/serial/renesas,rsci.yaml
+++ b/Documentation/devicetree/bindings/serial/renesas,rsci.yaml
@@ -25,8 +25,10 @@ properties:
           - const: renesas,r9a09g047-rsci
 
       - items:
-          - const: renesas,r9a09g087-rsci # RZ/N2H
-          - const: renesas,r9a09g077-rsci # RZ/T2H
+          - enum:
+              - renesas,r9a07g076-rsci # RZ/T2N
+              - renesas,r9a09g087-rsci # RZ/N2H
+          - const: renesas,r9a09g077-rsci
 
   reg:
     maxItems: 1

---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261205-t2n_serial_bindings-692b6f2a5480

Best regards,
-- 
Biju Das <biju.das.jz@bp.renesas.com>

