Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533928;
	b=abg4yHevq3b3ftJ3bvNauGBHCMFFhmL1n2VbqOK7N2qcMmM/DM/LuQUMzbZSo9hn0ZtJ
	 jUanfI65/tUK9hnarVK+ozv4+ehucQmplqxBMSvKNpe0e5NzYOksdbwD29x2D82aoVWlQ
	 6IYqIG7i7nZ87HC1qAYh6J15Uga20ssTfWj42Zp91D2887ifFBIL9A1urMWOUWwjiO7sU
	 t1bPQLRnTGd3F41pMSaAQDqLzbeWmwzfPS/goULj2DE9msEUn3h4ifzgR114em9AbCWyl
	 7+dedKMl+yXAkgmlpyQ1I/tsLck40cxja4+641I4TarvpRjduveOr7KfcBwnBOFenjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533928;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=0X464QL/9DfFzqfa4BP/boaAY+jjEiUmO6GvD0hjrOg=;
	b=tT41xawM8yAPLR85J5fAJZF+vUJvWUUWYyJX3h/9Anipp96PC3gp0frHH1Fe2EKiCtOg
	 /ZrgaRS1/+7P2Q0mu326cJRGXFAJRDfafLf592QZ3OLV/k9cKWmpr0c0eyHiKrDDi4LhC
	 1O0U9YtSdpZu0/K+FGDCZ8KvnyUe5yEwWWW27ke3uaZ7PKJod+TxOYySktiyygP0cFfdc
	 NgLaWAM3Gq/NOe/89ScfRPw6EfKWycq44lcK8S8HlmJLYQ/6n5BBJrgtxhBmtMRglpEuB
	 MnxPSwBk0Dz53fmrEx9aDEX66JbQIwbRtH8sYvCLYKpeayb6yOmjIIy1A4cY3vOxreA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IhOXQ6+S;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E96A260A260B
	for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 18:58:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E96A260A260B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IhOXQ6+S
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-86621a2b4b8so370357a34.1
        for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 10:58:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533927; x=1798138727; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0X464QL/9DfFzqfa4BP/boaAY+jjEiUmO6GvD0hjrOg=;
        b=IhOXQ6+SlzJgY8xX/jL+j0fRAbtpCS/YSDMeMuT4n0LR9pZX4D2zhjSaNdfqlcVeEq
         27lyGDB2Cd7U6tb6LNYFqsE/5Hidu3YPLIQBGmfpzq9he6Nhzroxb/htMkNBYC/irCks
         7I8lmp1K2RuXOKclpyRoBe0m9J74L92uB8qPAcqhmcETZ+XPv7gREd9MQNTwIi3LiGtk
         W0am60RiRlr2AzvKWK7gI/Q3iQhbdoCS2qDzLxEffdAi+ipcL9flZ+UZz9TGpUsNjjGs
         xHjxL0de/FWEL4b3QtQ9jkOHtWNL6lgeretaEstU7NB6jLgiRVQUIunx7KwR8vz8J22k
         PF5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533927; x=1798138727;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0X464QL/9DfFzqfa4BP/boaAY+jjEiUmO6GvD0hjrOg=;
        b=1At4e4hJvnjwVMVTnFERVV0XL0LlHoMnzsll8HWZT95fo+MktZGkGg6orWPu1ZruYL
         2+D18oum5xWvFMD9WLKbyWaqz2XUpYJ9fd0aL3hw9YcyRxwXmFyKn2u7K6cKXjQAu/6H
         xVSCbp20GAQIFPMV+22Nz9oPtSxy+Qg17u22nNZO2Zm09qze7Sow3eEu1ZRD8yptFPdW
         nbYrKs7is1Cc8sVGoO1IzjpVA/SAkDtWuPiBnaEuvebnxP4GTVWs7a0X4nC0cF/d3ZPj
         s8Zywp9lTAG4hJOQwL/xL4+PD56KczStYlkh1D64/YNjb5HxQplyWqYaU5cfydjtQ7K0
         U3IQ==
X-Forwarded-Encrypted: i=1; AL+hErF4BhuKmQpg4y9S6OcoXposL22AMSJZ/ZBiANw0PlHElAzQD+HagT01CjX4Qw2E7+l4sF5XwTu8cRo8L94=@vger.kernel.org
X-Gm-Message-State: AB4q+uGfIeLhHaGISr4r3JxOqZNchgYXAi1XtuVZLL0z1sEiJXGKpWnD
	U/tPVj4RLB8wHpTZFPgcDGd+eceF1Xih/J41i2S1plGnWWBvwWIhh496
X-Gm-Gg: AZFdTZdPHAQQaCRm+fMygucAOyDoDBysItMOCcDjpx2EHf09Au64rVj7NqsVu1AgKz4
	8q0AwTC6sCprAMEyAyXt2rJUqhqq7J8CyTMlTZ9lPzxbhqP9Nl2yeJ8uJopFOgRYSrtc+FHG7oP
	EW0pvkRVWkw9TX83LDhconzyD5q6eIx/6GncJh0+CUdK4u8Y2M5+WRC++UMxc8HXDzxAm8xC3FJ
	4ARgiPUT5Ui2hheBC1QzMvPDZx5BswzzUf7XFuU/LPYwJLHm8iXd4CeIp9yc04TVZiw6vhF2Db9
	eSEfe1SNMaum15ivJp5XsKkAoBhk0rLq8/Ao5HQWB6fBxKNLC6+rZuCoHNCVO6WBuR7MIVvXE7G
	uAKnTcOBWJCtoKIMlhs746hpNqOfDYg5JCXjVF6kVIzMxyB0VUqDPTGRJDO/m+/XUuRgrFVQfH+
	PlAIZvTeSEt08uXrSL95CzMNnnl9rLDwkJst7ghny9VjOQuj+e72xc55hpxKrQxVDCPK9LtO3/3
	LgTrO+xUQxgNduZysqDfV7/qv89VCZfQYO7sFmIXC1pCn2W+sQTpqMGTE7Ld9rZOKeusSvdQ8Eq
	n/tjGrf6Zn5mWKa6kq2nLTGcyM9idv26qVOZKUvRhPhvQXCQx4hAYwpCTM5/CyVJL5duTw/MAlQ
	6bJruK81yEnY1CcsPuqrA+ErTfnsel4Ugvqva9DCdRxJZSH9Tt/LaUDPMEjYqOiTzDLBvjk7lx7
	8IlwCx3yZ6F/Ui87UbumuXGsM8XoVvlczk4HCITVJ4XCm9mDEkHPE2nb8BYW83gKkxbEmrYYOWD
	NI=
X-Received: by 2002:a05:6820:1523:b0:6dc:a915:335f with SMTP id 006d021491bc7-725dd2acfb5mr1983439eaf.88.1797533926860;
        Thu, 17 Dec 2026 10:58:46 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865920d84f2sm9286480a34.2.2026.12.17.10.58.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:58:46 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 11:58:37 -0700
Subject: [PATCH v15 06/12] dt-bindings: serial: snps-dw-apb-uart: add
 Allwinner H616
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
Message-Id: <20261217-submit-h616-uart-fifo-v1-v15-6-61903c94db4a@gmail.com>
References: <20261217-submit-h616-uart-fifo-v1-v15-0-61903c94db4a@gmail.com>
In-Reply-To: <20261217-submit-h616-uart-fifo-v1-v15-0-61903c94db4a@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 Benjamin Larsson <benjamin.larsson@genexis.eu>, 
 Christian Marangi <ansuelsmth@gmail.com>
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>, 
 Crescent Hsieh <crescentcy.hsieh@moxa.com>, linux-kernel@vger.kernel.org, 
 linux-serial@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.17-dev

The H616 UART has 256-byte transmit and receive FIFOs, but its DesignWare
component parameter register does not report the FIFO depth. Its optional
register layout also differs from the generic DesignWare integration.

Add a specific compatible to identify this fixed configuration, retaining
snps,dw-apb-uart as a fallback.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
index f380cb0237a9..35555f3bd309 100644
--- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
@@ -59,6 +59,7 @@ properties:
           - const: renesas,rzn1-uart
       - items:
           - enum:
+              - allwinner,sun50i-h616-uart
               - ambarella,cv75-uart
               - anlogic,dr1v90-uart
               - brcm,bcm11351-dw-apb-uart

-- 
2.53.0

