Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391758;
	b=m14GKicnZrzuDc6cQlWEL8+0fGhRSkB6PCAmUmkBeuJ06SFazevdGcB7asOUWnmt2dIZ
	 R32Kz+1iXSamZsYlpfJfPQ//cCbUyzoWxAit+0S3dds/sAptlHT9ZHkQasttGnTWj/6Kw
	 7PiCT5MAEwmReOQpnFFPtEcDy66JTUugbk4o1q3yPfNIqtvWY44/lVD42m1tgQqWH5G3G
	 wFJqXeV4s6igdBYCDBEVJmqqY00w8oygBSPwEKu2iDdka7NISSlGAGt+VFGnYrGcRUogf
	 7qblVC5cT/9rm5Fyw869iHDsslP0BV5O9OSSzOPgffiY73XQRn5JeMAXfHo1nklAhIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=0X464QL/9DfFzqfa4BP/boaAY+jjEiUmO6GvD0hjrOg=;
	b=I/yxuK2au8QCB6RnAVTSka6q4L/tfzICKKjHbojDdn2uSleixKfOD7owm1FAaa7TDIf0
	 ZgZtgp5I/Dh5rLSV4a+CLPdDyz8xj69yN6cFIka+ueStdJDcVQZ1O4+ZGeeAS+6hE5ELX
	 ftHkNE7GMHWhQCUejIpq3Oq83kSejsIzMaYI+yK60Jpb/+YVJYSwThNPW6q6w3PP0N697
	 cbHTjppePt5aPSRllKbhoQHuFELkrwie4u2h7MKOxne7EQNtP2omUu0BJ8+jxikwVi/+R
	 ReXB939LFs7kviQ5ONSZYvPdeU8Y2SBwXWk6naEVpDabRq9zvY+jDiNvAu0zWI/xr6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RVh2xXED;
	arc=none smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52B75606A688
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 03:29:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52B75606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RVh2xXED
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-71c60b5442fso911394eaf.3
        for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 19:29:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391757; x=1797996557; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0X464QL/9DfFzqfa4BP/boaAY+jjEiUmO6GvD0hjrOg=;
        b=RVh2xXEDZs7Z/cYiDUsCudSoRWRvN6IwL8ToPhZtnG+hYezgamUJFcFRVo9zgJlE4z
         G3b1rrGzs+RgdDpScaYc4S1CR+9tvW9oXYQdiUDO5caWCElsW5rL6iCHIV+3EDme5SsE
         Jyl7IcrKcgi424xHoXPSR8dxwIm282jv6bU6izgpYUEaKoK26NEjjBhnKDo5MFxO/Hor
         t0dUW5HTLg/HoSEnex+YB03XSJ8sTo88Jcg/xj6t8i2Q0kybx6IrdVrMHeRiKhgqlmxj
         /3HqfoVDmmMhAz2zMDxxkEQrmXoL8DulD5IGS7FTHUgYYEiu8QsUbpwhOErSk7UqBvXF
         7Y/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391757; x=1797996557;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0X464QL/9DfFzqfa4BP/boaAY+jjEiUmO6GvD0hjrOg=;
        b=uof5SacJEywP3H79EgPN0y3UyC5/1QnhViYn7UKSFm4VjyUTVXAV3ioqVcvnKSwIcd
         kJLrIhOXqgoc68B/5eYIMfx4dXjileIYHfX+17QlEDxDqnH1jTwlg4PHSB0XYA9qHE7o
         1mGQZ8GB+fPLwSAv6ZundyBx47crMX7jua8uKqFF/Rz3nunWx5w58PSoPtV85tqYZSGM
         OdrYPXzjkLxmkyW0ehEm1HbhMPqWJeGshAsU3MR3twInYj8GwPQb1np/tW7qBS6wiIB7
         s4YEkM/oLYKegi6ccQwvM/x3sscAGFSf+Vf/KNgjyVRFipCPHwi0cc6TX8roKOXlU7mG
         FRDQ==
X-Forwarded-Encrypted: i=1; AL+hErHAGo9Use8rS68j/8lCo5BRlQmHnRWtoF9aPytFg5eJhjDPiHTJF+nUay2xrBspNmhui7a4UWtuKZU0oEk=@vger.kernel.org
X-Gm-Message-State: AB4q+uE4CEmfFTc1bbvzsY/j1bvivOHE6j4d6EeBKjLIKvD6UTg8gYFO
	yvHAu1nJbzsVbYtTROHKiiwz4lTYKBKE57Hrv9ye4HDI5ktkIK5THxHi
X-Gm-Gg: AZFdTZcxMoH7HIe5yTgY/8dDoS7a+TJnXofv6HT3xxcw/6xW2goAh12KYhVIiBB0nKe
	FwMFSYFfgvilXDJia34fxz9yHdUDp2DrrZuVDVXCrE3nXUHIHT7IyEORIAjSuh8bn5bG47w1iAr
	FeILg0b3LWcQs1Hloi5G8C3j4UeJPZvmoGUy1VUH7+qRBO5Bw8rbmepmut92D1sppadkP+hVBm8
	xGdJMzK8MYy6KpvgmpUHNJJYxaLG2O/NE9IlYfopGzMd7PUBtyjg7NEbBpui1s8rMdRTxutSR9/
	oRXsfntsNEBxtFXzqhksi/Hzbz5IQTKfn9cy98X//7ynPvaE4zeJdPwz28JOn2dIgt5is83E9UA
	/eXmOYRwB6e0Nu6bJPG/wbLzueqFElpa+XAi3kZoxZy1DIRCzISFDwlbrknjtQNuph6K5k2aU98
	XxTEWTelOeq/RJ1kYttX8lSkgqfGdytE42GB57RTzAkoLE4NwGszZXLlmKjJszpctQQ2hVES3Fw
	GnoIL/XcVFrs7yVxUWOGGigto6hnBi63tBwFLV7HaAbW3MirNcYmm55pm1KGtusuzeGLbA6cDTM
	fvcmJ86lC1ua7q+srQDhj2KyJhCHyXZ4EbJxrjKqu9Z8fz8fd86G5PyC8DDoRWdQMjO/pvslTd3
	KOxKEVL2c7/PDw1bccXQVCe5FvAhfC/G2DKsy4TIaZBuAJYVG81gDW91h23C09KkjInh74LhsTR
	JCHnB7UNcftfhRxVegiwC/IF4kpCvU3T1QeJ8sn9d6xV9sMIyc8xoGTpBS4aGTHu1xlxY1PAtVo
	tk=
X-Received: by 2002:a05:6820:810c:b0:71c:3bb2:2690 with SMTP id 006d021491bc7-71f6ebc2ad0mr1034801eaf.90.1797391757346;
        Tue, 15 Dec 2026 19:29:17 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961e02a5sm4039854a34.23.2026.12.15.19.29.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:29:17 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 20:29:06 -0700
Subject: [PATCH v14 09/13] dt-bindings: serial: snps-dw-apb-uart: add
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
Message-Id: <20261215-submit-h616-uart-fifo-v1-v14-9-5236b215cfdb@gmail.com>
References: <20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com>
In-Reply-To: <20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com>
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
Cc: Crescent Hsieh <crescentcy.hsieh@moxa.com>, 
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>, 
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

