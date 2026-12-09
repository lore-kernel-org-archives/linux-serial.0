Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843919;
	b=QQCYCAUPkZiKvXhK6qu6YIq/hAaV4eku1Lg3c5PbZ5DjJykhtxVeLjPObGSh2B3UqonK
	 FdHtonLYmmOdY6FOeYaqvxQnQUkvvxttZw26Ny/XpIY+l7q3qmBnze9jK88nElaFOXlSH
	 eSVakYKxNGRGXGMpY5Z6L10fQGIL4tbVPqbz4aGjGs29OfOxJIASG0lPoc9c6aBXtxKRI
	 b9nnd67QCeBSOmq4V/r2ocE9o4LobL0Pz+EKj9lTehJbXHt1Be5y+/+gIu8oCOWFpscry
	 suMNUHt/gMbrK2wxI9sKvpWiztmseEAMasKrvUJzxYk3dH34INXmu/iN3kxW/a6RaNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843919;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Date:Subject:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=/yQDwXKx6KN1m25lOfHPePjh3B7ppLdMqO9vzPUSduY=;
	b=Y6CObeKH2lh6pCaidQoP0Cy8WegVROOagmoWBaH3iZUAVMf+gDBRomvUhauXZSi7jxXe
	 83fVm9lk0S9JXpK21RDjJXPB1MEFfyHHZGMmg/BW5Abz/vZ3Fbv3xPfrBhPKaQHZzg4r+
	 syfWIIm4i4dKf4ePk2SxJkRj5XGEFLqCQ25ZC4qAoLfK5XpSyItA39FjyXJVrqDgpJYYN
	 VZ6qt2+CBVoZb7pLNm/KxebecK3/vp41rhS4fdiWn02Ts8aR4+kpbLSiBkOU0vpvqb+qk
	 pGzXKyEjh98YlQl5M3AuDpCaOezxQxutr16A9uKr9KdNeJFM1ob4PLNfY40VeCKF6kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yvci0Clh;
	arc=none smtp.remote-ip=209.85.167.44
Received: from mail-lf1-f44.google.com (mail-lf1-f44.google.com [209.85.167.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69599606A690
	for <linux-serial@vger.kernel.org>; Wed,  9 Dec 2026 19:18:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69599606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yvci0Clh
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c39bb7bfc0so978091e87.3
        for <linux-serial@vger.kernel.org>; Wed, 09 Dec 2026 11:18:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796843918; x=1797448718; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/yQDwXKx6KN1m25lOfHPePjh3B7ppLdMqO9vzPUSduY=;
        b=Yvci0ClhTmRcao/CkQNtJdFcfDuh9lFBDH3V4cv8rsYg0gz6rTK6ToJGkBjafKYNaM
         6Ld7Qu2FDNUcDJSxETq8XxG0LXCv3512mrAw9++wePV3KaVuUYFGTweV4dIDs1a9ntH+
         nuxRghY22mKv16G2pLxuw2O2bxKRIHjNyE5zqpwyFi4zGxW2vxBahcJO4is2fyyC3x7i
         i9mXqmFbkU04H79ZJul1oDke4ITKbnQWmIRUWrynRozTV1M0a621Wx+mA3xgUlTfq0Ib
         EV5BxsxkY2j0KvBR3Mzi4E6Uqzv0QeSk6zUdEHRbJhrfMUeAbaKsN7tpTKiyt9HOu3Lz
         KkvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796843918; x=1797448718;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/yQDwXKx6KN1m25lOfHPePjh3B7ppLdMqO9vzPUSduY=;
        b=l82trDFEWOOxWJkMv9Cz6hELXuHjsa3ke18fLV9augml3gBQq6CYXD8ktB+yi6hhcu
         vRMvb/A1MQ2Ok4/SJzvGJoxVAynCWK83VafFgT89xOxHe8xH8zjQDxWlaP9ndv1D5qk1
         0FY+/sKMA+aaEcO+2jhf01vbfUAW/TIUqywQKa6FATLEUmhNwWmfDdZW6u7Q/VjccZ1x
         GXKw24VSFyv0DkcydL/ukQbOxqWoQBz4jlla25f5HvwwadRMAMBdiWbuNxz0nroJLBaR
         mlhBk3aut3cLLsHc4bm9NXn3GQgZruWGRFYPlPFAwNc5M8qexza7ai6bLU+PjDpCb84p
         nNKA==
X-Forwarded-Encrypted: i=1; AL+hErF7qsPRMjJLR5rfiq986tfI+NreB9H0YaXe2NcaCLq84BUipJaDofY6o3k73CvhnMsHp0fwhvL4cLAQLG8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGqMVXchjtmwXAeZPt7rslIqb+mExJUKmqgeJ0zBmsHmgypkom5
	6Di+b8gOuS9hWvGQM2/Iy5Nzb9Kn/Lr5JzYzEAZGUfpgBgkD6BWR9x/1
X-Gm-Gg: AZFdTZdoj+bpz2GW+wByZEOBHJPV20k7L1pAtYi+6kz1/n1benMka+cGG9EkncNKsYp
	ZGsWtkIJ8v8cSTk67m3MzJG2I0SUP4Y2p8Ze3PrvsBSn2YKBTVfsf4HySJ3BdLN4ANaljltY1+Z
	ZYfWURBy9rm1fNwZ4HlLHt1f42zevbTrnwfrc3qTCFgfbNEYfdXP9Ie9FWmh7/TjQylcOUHerB3
	aLIZioew+QDCEFvVrTNUByWrbuTiuyXxnn9BCDgmvewvfIgjTVIc6QpZTtdP4xbIAoouZGhCmFm
	gEQl88IfXIIIhL8vs8IpN0B0cV+4dkdbDYcKV0dk1kNXL0BAYAQXw1/8cpLncAhFEjaJjpY63rV
	Nj9SDyYEx8Ot/UpwU523W8HVs6hfx0CRexbwv866KMHtYzxAfrXXhCsUbD6ZbTbMH1gnAMFz8Ke
	ZDyIUeC/u0ZioMl5C5Hf52Zr8zp3YnobTkY72JWnM+3mnPEhYVmlSuOo0AgS51kRV7DSpXhskel
	Gkwik5Bmop+xAIMY3x/ABLzWilNeP/igm/sS4cl6w/0MYzO86quDlcGcBF5lfpAeGELr5Oif+fd
	udrW+Ao/KkSXB38bNTNudGYlnHNKG9qTxiUEq5zidEpUOv3w200qcQS5CMT/Zo+QPdnMWSwx9J1
	e
X-Received: by 2002:a05:6512:b07:b0:5c3:a674:3706 with SMTP id 2adb3069b0e04-5c3b4bc3664mr986200e87.43.1796843917571;
        Wed, 09 Dec 2026 11:18:37 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b4595e4dsm716748e87.26.2026.12.09.11.18.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:18:37 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>, Linus Walleij <linusw@kernel.org>,
 Krzysztof Kozlowski <krzk@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jiri Slaby <jirislaby@kernel.org>, Russell King <linux@armlinux.org.uk>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Drew Fustini <fustini@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org,
 Jason Li <jason.li@cortina-access.com>,
 Conor Dooley <conor.dooley@microchip.com>,
 Fil Dunsky <filipp.dunsky@gmail.com>,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 22:16:10 +0300
Subject: [PATCH v10 03/10] dt-bindings: arm: cpus: Add Cortina Systems CS7542
 enable method
Message-ID: <20261209-cs75xx-platform-v10-3-157c730d7a41@gmail.com>
In-Reply-To: <20261209-cs75xx-platform-v10-0-157c730d7a41@gmail.com>
References: <20261209-cs75xx-platform-v10-0-157c730d7a41@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On the CS7542 the bootloader parks the secondary Cortex-A9 core in a WFI
loop that polls a global software register and jumps to the address
found there. Add the "cortina,cs7542-smp" enable method for it and,
as with the other release-address based methods, require cpu-release-addr
to point at that register.

Reviewed-by: Linus Walleij <linusw@kernel.org>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 Documentation/devicetree/bindings/arm/cpus.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/cpus.yaml b/Documentation/devicetree/bindings/arm/cpus.yaml
index 96136b70dacd..7a394c500d6e 100644
--- a/Documentation/devicetree/bindings/arm/cpus.yaml
+++ b/Documentation/devicetree/bindings/arm/cpus.yaml
@@ -269,6 +269,7 @@ properties:
           - brcm,bcm63138
           - brcm,bcm-nsp-smp
           - brcm,brahma-b15
+          - cortina,cs7542-smp
           - marvell,armada-375-smp
           - marvell,armada-380-smp
           - marvell,armada-390-smp
@@ -484,6 +485,7 @@ allOf:
         enable-method:
           enum:
             - spin-table
+            - cortina,cs7542-smp
             - renesas,r9a06g032-smp
       required:
         - enable-method
