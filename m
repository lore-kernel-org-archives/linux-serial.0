Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796764781;
	b=urRyI0VV2qE0/t0aAKt3a9pBcqhLqB5sE2YdOaIoaVayerub1JXUXdpHXQgY+vlshuAN
	 M7AEUhz8ZOSnOyByoYB9al11/ihI69Vi14Dzr5Xv9xzxke3nEgZASocXJYInFxan407bN
	 a58FFtFrFrnZ2v6qWjrFnlCQCkEVBbDoCy8GaiIoip/ns/OhzQqDpIBnIyS3SocfYMdqT
	 5i7y3UvvrYiNm8aDJSBrROrQ+BKaPlcSWHpXkl82ynPGU6lJaNMjoiES583EKri+HSDSX
	 OytenrAzR5qEfPP/Gnehk76zLf6H2MWqdzi1jfSic9ExHIs62+sG/dQqwbNeU0KorqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796764781;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=sFwfkJrvpnq5aBwxL8pvISiui21rA0lcAuPZfWOhRjo=;
	b=Kzl4saQ20GzFTi+u2ZcsYQ9MuEWCoGh1KMNyFCHQ5kAMkxpRLT+qdU5+SCM+VQCXvIJ9
	 p3LnxJousITvnXYcd6H4TfgwZrjVtAhL0bfTittFREGBJdkWVEo1YBIEH88oZZVaq3qne
	 F5frC9oRVdAR2EzkvYJnuXdw3NogFVF6I/u3t7XKFeCBszUVjpdLGIrS/5AEfhqOhSpvz
	 ttxLnGwayzmRlQiwMEl5HcRcaPp8f8jfULmvZYet2jmsyW7c9AyScKjpugcg3NkE6N/ez
	 RIpYNTSEYZs87JrPlXazi+wJ6AxNMwnv0TVdK1AaLCm77hU319dKh1ZFEEo7+V6Jajw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=VYBAItVH;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A6AC606A684
	for <linux-serial@vger.kernel.org>; Tue,  8 Dec 2026 21:19:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A6AC606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=VYBAItVH
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so1301955e9.2
        for <linux-serial@vger.kernel.org>; Tue, 08 Dec 2026 13:19:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796764780; x=1797369580; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sFwfkJrvpnq5aBwxL8pvISiui21rA0lcAuPZfWOhRjo=;
        b=VYBAItVHZQI+/jQi+i9I2Qto0IZEv9FhK2UGr3RFAoT77mxGeWP+tq/k8tsbbwn5y1
         fcu2czPJ3UWWDY3lI6dtx2GNLECRJ6YBPFlnPEW3bCYdwjlSldiN2GrZaGKO/7Nc17dG
         jrl/ltWAKU4zb66LRKdF4frXSHUhXiYsj1nklUgF5YGPrRjRo4ICpRIRmqk5+kFDHT4y
         uCnlG/bHdkVAXZUYRNx7A8eu68g03QRsddHtNBeW3pOVXTYWteOZkZt7/Mb+/MpQ58zV
         7Z4EN4FypZK6XSWB8VeS98/OOUxxiwv5VKR/lEcBYPXCRGz11HMVYiIZ5ucDYjmnw4ke
         Sfxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796764780; x=1797369580;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sFwfkJrvpnq5aBwxL8pvISiui21rA0lcAuPZfWOhRjo=;
        b=iJfjRp2PtAi9Pm+LZ8KMIr3Hei1EgvyIzmJ4ZHTCUbv1bscNIU4J4wTwM8PdXMfbin
         MgYZHDuzJcaUU5XcZoE8+jT87U8zRgDbPleomd/imDnFBhBx9OVRmrNyz+SOff6qEGvJ
         k+wGULUooeW4GtWfz8nePLF11GzILdMarvC5Qhu/EaudgHXPiCiMsSEnGH7pcVghEV5N
         vw2KLjxtAA6ZerYrVRri1QkxjrDCwHW/9ZzygcIaXZ2suqxIalYImDQHZ0yhSvv8lILq
         dUzYBH0s4R4jMlIi3HAY/gJ5kAIafCpMjCNjBOs1/t9PGq2Toq8BBJWukaKWLYBsSySa
         Yaqw==
X-Forwarded-Encrypted: i=1; AL+hErGfiapU3cOX6ilsMKQ9/2ljkwTQt5/eYTdMauTumPXmyQBiVp7GcjbfNWsQR7p6jsGz4cvW1Uib0UhdEnA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9zUGr/OtTBGI0pcOagqS/RmxR684Hkm2+HzImmSu/OoPkvHYEW
	AV/UE70ZJZ7cxDM3BuBq+ZwkW69A22DDD9mWs6ZuoOH4yB1ScgFpmU8aJ9T8ywcV3Iw=
X-Gm-Gg: AZFdTZfjIojBdKyE2CKbiFjhogL93EdhGfXyXCTcR+CZdBm4F7FvxX8gOzzWLhPQ84E
	UZlfMWX6PW4tLQlD9lLy+maPkBA3Q59Gle3QM96VWRM9HYkGX4K4jzu4bu2fb8zP8J4QsqqH1Sr
	J6O97UDN4GlfuhQ06+b7E1JKuFTiPvuYwrkE8zuXn+xaM+7RmhX7EB0OmClxrBXdKpDwrOx0Ly9
	ieTRkVTpr9bjrfQu+SzEeWgi4JwP/76neIznRbVsMd6mSTRNREInGa6iE+C151jRH4ZejBEYXLL
	8b4E6QevH2Gf4BX5urn5S/SsjVwXmiQd6V2TnjQR7w3dJIUBpMHpN8BvpOQdArai7YTOu6qB/1U
	QAJakRTTQPcUzej9gk3Q7zjWnaRfP9zfkuVg6ibtZlOyz38a8Ly9YOUrX7zEmobzePGdMbr/IIg
	D2kRXq0Xcmd9cAhQk68aEWrkA+cfdwLjeGWyq7YOOZH65wR2i8ccJANHVwaPEjylI0c8AfMA+Qd
	j2JBLAZZc03HFT62jYYaJ3UAZPVzR49QiSItW3S2xVkW0z4IrlkaZQVmm1iZNcfxqK215H85JS6
	rF98jkdVNfilwRUTSkCCdm4Lke95+N5HnQ==
X-Received: by 2002:a05:600c:34cd:b0:4a1:f377:5c68 with SMTP id 5b1f17b1804b1-4bc0ed594ebmr11437215e9.34.1796764779926;
        Tue, 08 Dec 2026 13:19:39 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bc078c209asm92022115e9.1.2026.12.08.13.19.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 13:19:39 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Hugo Villeneuve <hugo@hugovil.com>
Cc: linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org
Subject: [PATCH v2 2/2] serial: sc16is7xx: Drop unneeded __maybe_unused
Date: Tue,  8 Dec 2026 22:19:22 +0100
Message-ID:  <9f1dc490997ac0af03be7b2b2d703cde8c9e8aa1.1796764294.git.ukleinek@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796764294.git.ukleinek@kernel.org>
References: <cover.1796764294.git.ukleinek@kernel.org>
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Developer-Signature: v=1; a=openpgp-sha256; l=1093; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=sbUf4HaetQKBuHSDptCUmsotryB6GxSyoW8htgiCsmE=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrGHRdQMkfkZta17rZ5YRd+VwTqSSpzB4n5UMHU poe4hDbEPOJATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCaxh0XQAKCRCPgPtYfRL+ TmuPB/0czUBIbEyaryrXI8fym0y53gpt9D6Qfsn18dedOllXE3/i4r0Pyv0Ct1I2M8bR1B/NSw7 kg8NJdfzN4JRPw3N2w9Fey69MNGxzWsgbZ16aLJXS+Zq4j8NYddg8/xfOv+01Mkf9Ri+5FJVTUX 3zlSyJoPNozPZAO01SZ8o78flBC0E+U1wPZoLu/iRNwunfmaVmFp/CwNSf0SOW05p3hlWpodG+3 LYL77cc8a7AcKepieQnCG9bvHUAb2ySQlACMFwPMbq8INcn3BJHbZFv2g7eidmiMBUO1VCEZpA/ a+3O2HYOZTzphTCMuIaecRciKqQ+aLdfvkQP8Toa5itkQ4dV
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

With `MODULE_DEVICE_TABLE(of, sc16is7xx_dt_ids);` the array is used
unconditionally since commit 5ab23c7923a1 ("modpost: Create modalias for
builtin modules"). So the __maybe_unused marker has no relevant effect
here and can be dropped.

Reviewed-by: Hugo Villeneuve <hugo@hugovil.com>
Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/tty/serial/sc16is7xx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/tty/serial/sc16is7xx.c b/drivers/tty/serial/sc16is7xx.c
index dbf38825a78c..afedb89018af 100644
--- a/drivers/tty/serial/sc16is7xx.c
+++ b/drivers/tty/serial/sc16is7xx.c
@@ -1745,7 +1745,7 @@ void sc16is7xx_remove(struct device *dev)
 }
 EXPORT_SYMBOL_GPL(sc16is7xx_remove);
 
-const struct of_device_id __maybe_unused sc16is7xx_dt_ids[] = {
+const struct of_device_id sc16is7xx_dt_ids[] = {
 	{ .compatible = "nxp,sc16is740",	.data = &sc16is74x_devtype, },
 	{ .compatible = "nxp,sc16is741",	.data = &sc16is74x_devtype, },
 	{ .compatible = "nxp,sc16is750",	.data = &sc16is750_devtype, },
-- 
2.56.0.rc1

