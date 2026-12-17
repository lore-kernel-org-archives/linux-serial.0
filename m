Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.142.180.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797471990;
	b=Rbs1koQjYqnDT9kS/xwE+oG8qmIj3KbhX0tpMnRNg5fpQ00nfnluUlACGYiWQFni7Zd7
	 xAoHZE6DIFoRX3tlm4u3LwImrswFIkK+tkahfDRgDU9I/iIN1BIoDR90gYTrfvUZE9him
	 TRVve0d1k+mfOnjmNzZCU511lT0aQStujks1n2Krc5c5JfdxtRwoN3y827ckkZhzQLOjc
	 lsu2xobN8sI6TtwCnhe3PlOZIZpoy3vbV6KfxTB+a1GUxJO3VxGtaCb5FERO/EK7l+iIs
	 drzmbGqSF+Me0wLZyUVaWSqKqtGDr3leKnXX6DWj6Hbv+pB/arn/rHADiS3eYwQ68Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797471990;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=0Gr3etQQ6tR9KWmAs7Z8Ic5BMEXOmU9cNVu8t34k8ts=;
	b=fsIpX5cZgpsw/EBhHwbP9dfecfwj5Iv0HBqiRFn89RFhCkMCAHtqXxHMX84KMEPjNiGv
	 vJxH2jlTFaCep0cyhynpWFSIhykIOkGl8TamqZbkuVf6V+ed/qspzjGJ9PBWzV+Nhthj4
	 jM+kijcmENZL2gGVtFj0kNBUjsNDhzlyP+ZCuU2Wc0YpX4lic9PGCRlNVMTy67i/zHHBQ
	 IFANmfYWnbHfnpe6XGjv/B3Xa0z2ILCahZGpI5zOfAM/q/j0hHBuo119x7bfFXBz76xhC
	 VD314HR5hcGC6dSkRBDKJbhB5ugyqZ5MIPPBVBh9zp3wibj1vuGz14ZjBg/9aAFF5ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=makrotopia.org;
	spf=pass smtp.mailfrom=makrotopia.org;
	arc=none smtp.remote-ip=185.142.180.65
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org [185.142.180.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E6ED606A320;
	Thu, 17 Dec 2026 01:46:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E6ED606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=makrotopia.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=makrotopia.org
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xdyyf-000000008SR-31bf;
	Thu, 17 Dec 2026 01:46:25 +0000
Date: Thu, 17 Dec 2026 01:46:22 +0000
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
Subject: [PATCH v3 4/7] dt-bindings: interrupt-controller: Add LGM APIC
 compatibles
Message-ID: <021ad6a1c0a0e6821ea730dd17654c9edd53fbbd.1797469863.git.daniel@makrotopia.org>
References: <cover.1797469863.git.daniel@makrotopia.org>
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
In-Reply-To: <cover.1797469863.git.daniel@makrotopia.org>

The MaxLinear (formerly Intel) Lightning Mountain SoCs have an I/O APIC
and local APICs which are programmed like the ones of the CE4100. Add
compatibles for them, which fall back to the CE4100 ones.

Signed-off-by: Daniel Golle <daniel@makrotopia.org>
---
v3: new patch (Conor Dooley)

 .../bindings/interrupt-controller/intel,ce4100-ioapic.yaml  | 6 +++++-
 .../bindings/interrupt-controller/intel,ce4100-lapic.yaml   | 6 +++++-
 2 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/interrupt-controller/intel,ce4100-ioapic.yaml b/Documentation/devicetree/bindings/interrupt-controller/intel,ce4100-ioapic.yaml
index a3ac818f067d6..4d6b2f96723dd 100644
--- a/Documentation/devicetree/bindings/interrupt-controller/intel,ce4100-ioapic.yaml
+++ b/Documentation/devicetree/bindings/interrupt-controller/intel,ce4100-ioapic.yaml
@@ -29,7 +29,11 @@ description: |
 
 properties:
   compatible:
-    const: intel,ce4100-ioapic
+    oneOf:
+      - items:
+          - const: intel,lgm-ioapic
+          - const: intel,ce4100-ioapic
+      - const: intel,ce4100-ioapic
 
   reg:
     maxItems: 1
diff --git a/Documentation/devicetree/bindings/interrupt-controller/intel,ce4100-lapic.yaml b/Documentation/devicetree/bindings/interrupt-controller/intel,ce4100-lapic.yaml
index 6b20a5fa8590d..45a0fb0075112 100644
--- a/Documentation/devicetree/bindings/interrupt-controller/intel,ce4100-lapic.yaml
+++ b/Documentation/devicetree/bindings/interrupt-controller/intel,ce4100-lapic.yaml
@@ -29,7 +29,11 @@ description: |
 
 properties:
   compatible:
-    const: intel,ce4100-lapic
+    oneOf:
+      - items:
+          - const: intel,lgm-lapic
+          - const: intel,ce4100-lapic
+      - const: intel,ce4100-lapic
 
   reg:
     maxItems: 1
-- 
2.56.1
