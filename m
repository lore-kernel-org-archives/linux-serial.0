Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843915;
	b=4VXx/0TfrSPR5lLC4RolGdh423DkoFTc3nSNaZRbQVOE6z1QxP5vPAvwKHm9Ka/lgcJY
	 8aCuSfBv1t7XC0/KDnDvtWFi/iePeWHwWr8ylBxH26/KLExfMzpFbMDdFnXXBOiD1zcGy
	 6UggTx6iya3RvloaH56nLvtNndRN0l9KLh+kgZKpzcxv0DwP8525R3dyV1pjvmSjhFEQs
	 UaO5OH3lNkavumnmBmqmAQ99xBtW8e2AI0lM68/ds3kc6USpk6Y5FogkOX/yYWsJs51zS
	 sRP6xpp0WGchFgiLPW3DIMdbB6w8ZBPBjadyp5hkPIPTv7m2XtkGcqydDqFqTOBxPfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843915;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Date:Subject:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=ZYBL2IXkWio5cJHgTC5sZSbBBEKMH6Ii6yg09DLnlmU=;
	b=VYj6OR9qesULoXwzFcy7wtYVqci7up6kSYjhFt9LNmz7Z6hUyS057AbdZQIZ3KO0RUCX
	 b8GAgFvJwwgfGbq10IfiuroN4ezo11xD6hSVFObNjaMuAZndnhAtxEqwRwy7LFYaEVa7o
	 F253zOE7VKGglO/MTSl/mgGqQt62O0lS3cMCDyJp9dDFcKymAPgzixGMywXns4e6IpRd8
	 9qsJgIHTQCw4jcsLlp+P3S7JzFmB2aAIhfDC3zhRcnKm86QzjFn46Nsg2Sq4rXbYnve64
	 F7CcTLYVBSkEWnIf3lPnvLJ2+NMorFWYhuTlyhkdL9NYIWIBke83C3GJ9ssdzFOtGrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="s/5PzPhS";
	arc=none smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 634A8606A33E
	for <linux-serial@vger.kernel.org>; Wed,  9 Dec 2026 19:18:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 634A8606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s/5PzPhS
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3b02ef6d489so12748761fa.0
        for <linux-serial@vger.kernel.org>; Wed, 09 Dec 2026 11:18:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796843912; x=1797448712; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZYBL2IXkWio5cJHgTC5sZSbBBEKMH6Ii6yg09DLnlmU=;
        b=s/5PzPhS5J+1YInX4erPQm1guKXOKqNvh8xLxpoEKcQCKsohcBn/8i8bj7fvx8xRDx
         TvezSJLX5Y+piPWMUUH50xhF+G697mamX/FioW/NfVsvBjwmseVzWoXZnhlLxe70Y77x
         nuV+tHrV2Vm826VcrfV55GvBmr16uAl0/ynIu7ymA5yQn12lJHreAvGqlHbqzDJOkpMx
         OjPx4zKjiipShOtn+WtVPdP4zJD+UpFMktXDowOMWnAMyntDIWQ30Gc/LAZtzYmFoZqb
         cJqDI7ix8JYt6BdJk21As8yQwpRmC+r+z2r/jsDKydV/gdGGW6W/sdu+vJnp9eO3mxHK
         Pqvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796843912; x=1797448712;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZYBL2IXkWio5cJHgTC5sZSbBBEKMH6Ii6yg09DLnlmU=;
        b=BYPe571Iw/mk2XpJr/I3/rO+ejxyPGAS3i9g5Wh+bKWojTxISJjVCTun6IC5sb8Fm5
         ELP1fCQEmlW5unR8do3Z7W5MLp9Hs7qkCmHuJ+MvRV+tnqX0O6cT62SLftZ9D16WqN9M
         727w6isFHsQ6pOHN401wqj6OMg1KSrftP+FUhKTrWMkC+lk6SJhnU5lG86zc2nAWXdvR
         LHclBAwrm/AthcnxvbeV+2846ofPhx25ZJ1G0jBVzTFzRsQk1GcrSzaaKxb9lqt2OeuY
         xNCaNaG2Vy7klDpTCfcYNBd1UDOgDuaRaRF6j/lNY5kNUZmtPuDI3lKevjKb53nZ4U3n
         1kew==
X-Forwarded-Encrypted: i=1; AL+hErEkTS1Ath7xNIdaouZYHFyKrWSBFKygIGzq/eegqx0RC+y+1RrWg3rjpuULXCVpKDWO1Qydf7aSPE67Zrw=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1czGrD6KC2zAQ7+IiM9CJ6ZWSBqpThW45tTb9LZCHh2clwPyY
	GnEjQOt/gtmlITOqt4VY0LjwdCIpQ9wwkpSXDbAIkQloQAyyVI8YUy7a
X-Gm-Gg: AZFdTZd4dmo0k1loO9q2nh6Uos8bOoCTOZReagiB/hw7jjt2WNDUxp9QDjx8pUgpCu1
	D+E83XADuLNaGon2rzWCTbvzrIXzOSyH9J0SDaTLmM59CTX+39XdtPFiz/eSh1ZO/fKDBGvYgr8
	LmVrfvOU+iEek1hl3yAhjifNyFh9Lff7YWZDN44joztfyYd+SCVtbZfJ0HfEP9sbLo+ltPTMMof
	81ydNrUbxyGCq+rKUrLpFeRXRpTJvI5Xqr2Oqc1LwZ62UujHXx98HNciXK9NK+4aqwezkE3Kddf
	eFVAnWovhtYOo+S8tquuWLUzV4mTKCcWSJHPku4IiA86TWryPe3U+y1Vx/lcDZrHt8AdEP1b0Zn
	wmV0UjWR3bp4QsT9q4ASnPRpePfARsd6wEWXs9lGeDEQBrxMW7LARKS2x/Dlyuee+RQBWkY47Dt
	ENfl7nVsNAtuGAYUmAsJ8J+OzOWj3aWVXE0oXaJh9S4SzzSJUICdO8Ce23DiPPug4fNjRisaImf
	UBXjKGqGD8aFiXECYyWRRlj+BykTX9xyL7IO5iQL46fSuoz26Q/48UmnnRWJl+fTP9xDrUWD9K3
	YReHu0A9yKqTnJaRi0wkIuDLo9AbQAuw0b6MGpdg4hJz/q7XQXQqN5g=
X-Received: by 2002:a05:6512:6ca:b0:5bf:b996:d8ee with SMTP id 2adb3069b0e04-5c3b4b7290bmr928641e87.47.1796843912522;
        Wed, 09 Dec 2026 11:18:32 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b45e287bsm720460e87.54.2026.12.09.11.18.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:18:31 -0800 (PST)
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
Subject: [PATCH v10 01/10] dt-bindings: vendor-prefixes: Add Securifi
Message-ID: <20261209-cs75xx-platform-v10-1-157c730d7a41@gmail.com>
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

Securifi Ltd. makes the Almond series of touchscreen Wi-Fi routers.
Add a vendor prefix for it.

Reviewed-by: Linus Walleij <linusw@kernel.org>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93f1..f1f764ddb741 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1499,6 +1499,8 @@ patternProperties:
     description: SDMC Technology Co., Ltd
   "^seagate,.*":
     description: Seagate Technology PLC
+  "^securifi,.*":
+    description: Securifi Ltd.
   "^seeed,.*":
     description: Seeed Technology Co., Ltd
   "^seirobotics,.*":
