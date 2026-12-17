Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.142.180.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797471982;
	b=XFgCQq7nDX/ro2zqYdFiN1MA3ox37KKWOt2UL/BveakzKdKCXGoVCZIpUbLuEa1WfU6g
	 Nz7B4a5oxQ6kiZjv3+kU+XYvWNz9H/Im7ohYHbwwFqdRHc8k7/hpKCM7hrHj/67wm5fZB
	 0KujnSvyNMI8pmQWvysFajkuoYrst22oMeDq00+2sZdU05G4G5/0uSUlSFnUqm9uAZz4L
	 2MSkcgqLM3HF6eMJ2DzMcmVf8tKlakRXnP2/ikjyxmLnbibJ4p+tlRQE0vUxPPQVRDfmh
	 mH1GZVwrK9SBb8ppYxR5k/NW/ZjuFW9DFOfx9ixkVAoEkGgAiFaVhygfCnsE08X1FzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797471982;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=XVYylrAS4KyF/eiguMmUTHLgECgcw7xaYwXkvpUSta0=;
	b=Id56X0d6WQNljxFgxfdq/SMF8NxVcjEFksLZpvO5SWTOo8bQYV7fMXyqd0AhtCWLxsbT
	 aaio3qSWwPOfUgIk6HQPXmE9DC273JLaJD4WyS26tDcUFZ1nbpHIHLSrpJCJAuGoLLIC6
	 Catdm1JGZjoXM+0Ew9KVhOPJeND2XYwRxNDSiHSUGGM7kcQr5dZU++EueK1+eRAIlpoYX
	 srdpta4N24WOlGVIoRnsl4Pz1nJH3QI+vfisSXDaoqR4Ig10pTUO8QFsSxhMybYuCzmyr
	 BSDhq5qwqqOuswZ+ZU4VbBzmx7Qz8Tjq8T1A9mSooP5cncpZiiYU7rCWg4H1trnNQdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=makrotopia.org;
	spf=pass smtp.mailfrom=makrotopia.org;
	arc=none smtp.remote-ip=185.142.180.65
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org [185.142.180.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0441B606A334;
	Thu, 17 Dec 2026 01:46:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0441B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=makrotopia.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=makrotopia.org
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xdyyX-000000008R7-1Y5X;
	Thu, 17 Dec 2026 01:46:17 +0000
Date: Thu, 17 Dec 2026 01:46:14 +0000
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
Subject: [PATCH v3 3/7] dt-bindings: timer: intel,ce4100-hpet: Add LGM
 compatible
Message-ID: <ec03903550cccf9c41d7a82d38eb4253bacab623.1797469863.git.daniel@makrotopia.org>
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

The MaxLinear (formerly Intel) Lightning Mountain SoCs have an HPET
which is programmed like the one of the CE4100. Add a compatible for it,
which falls back to intel,ce4100-hpet.

Signed-off-by: Daniel Golle <daniel@makrotopia.org>
---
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
