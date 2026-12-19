Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.142.180.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797642502;
	b=YMnAw9LDcxKyyk+7QhyOePWTcGiVlrWRMdCO/dWAvG7G76Rx9DW/GgZ0kD9RsWCz8ht1
	 VTHGuEwAfDCD1nmDPaz3QWJWSjUOfRE6m5qf0pXeKa4s+hh1a/T9UugrXLA99CAnHLblG
	 6mR6BpAphZNwSjUWfImTWalj6iOZzy7MgBrLvrwmMckuBZ4E0hhbc5CEIpMt70LP6gcT6
	 0CfLtgqArnmjLp9RT4umSZNiWERv6wKPPayh9T0lptovgAzeL+wbJ7gDFMarY5ShV14wQ
	 u+61YLlBRwgQAEl/d2QoMJ7AWKbstTCn7LQMrGex1fbrs+ko6lU/Q8Y1IzNVmVaQaPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797642502;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=uZRWQO/s88y1wq6U5i3QMmzqf6EBDENF5Vjm+wmalC0=;
	b=GLCdF9maxezixQFlAv5iXg0IPoGuzM56QS4qzL9mbPmQlNwtnu6jsjjPKNX2MMmzxvUT
	 GwEuqGvFATZT4lAZpXIdErTFA+4ljyQslz1E0J2+Ow+VmuI6xijxfpXbxj/ZRnb0Ko7b5
	 h9gRKxrstN0h6kOawLxFD88ssa46ylMGh33cqxEuQr/d93qESY0Il9kZGIZmOXIxvmc1g
	 MhyoPKs3E5MebGHXtLWC4di7gqGejtDoC7gr/akZnZMwGQoVJ3ruJs15twFh00U/MSHHj
	 bj5e+MiClqknW5Bn8oNHc8L8+V1qmXwY7sPJVvUloOTtBenskLmfMAWv3s0TzSJz9Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=makrotopia.org;
	spf=pass smtp.mailfrom=makrotopia.org;
	arc=none smtp.remote-ip=185.142.180.65
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org [185.142.180.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FEC7606A32D;
	Sat, 19 Dec 2026 01:08:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FEC7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=makrotopia.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=makrotopia.org
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xehDj-000000002vy-251z;
	Sat, 19 Dec 2026 01:08:17 +0000
Date: Sat, 19 Dec 2026 01:08:14 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Daniel Golle <daniel@makrotopia.org>,
	Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	Rahul Tanwar <rtanwar@maxlinear.com>,
	John Crispin <john@phrozen.org>,
	Songjun Wu <songjun.wu@linux.intel.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
	linux-serial@vger.kernel.org
Cc: Arnd Bergmann <arnd@arndb.de>, Krzysztof Kozlowski <krzk@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Subject: [PATCH v4 3/7] dt-bindings: timer: intel,ce4100-hpet: Add LGM
 compatible
Message-ID: <23a1e2dac8f6769061c6a7a6c92dfc3a5a2184e0.1797641956.git.daniel@makrotopia.org>
References: <cover.1797641956.git.daniel@makrotopia.org>
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1797641956.git.daniel@makrotopia.org>

The MaxLinear (formerly Intel) Lightning Mountain SoCs have an HPET
which is programmed like the one of the CE4100. Add a compatible for it,
which falls back to intel,ce4100-hpet.

Signed-off-by: Daniel Golle <daniel@makrotopia.org>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
v4: no changes
v3: new patch (Conor Dooley)

 .../devicetree/bindings/timer/intel,ce4100-hpet.yaml        | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/timer/intel,ce4100-hpet.yaml b/Documentation/devicetree/bindings/timer/intel,ce4100-hpet.yaml
index 38e5b93c0ed79..20fae199f4b6c 100644
--- a/Documentation/devicetree/bindings/timer/intel,ce4100-hpet.yaml
+++ b/Documentation/devicetree/bindings/timer/intel,ce4100-hpet.yaml
@@ -16,7 +16,11 @@ description:
 
 properties:
   compatible:
-    const: intel,ce4100-hpet
+    oneOf:
+      - items:
+          - const: intel,lgm-hpet
+          - const: intel,ce4100-hpet
+      - const: intel,ce4100-hpet
 
   reg:
     maxItems: 1
-- 
2.56.1
