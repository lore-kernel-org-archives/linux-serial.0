Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797388012;
	b=sQQg9ZqIImFDTchJd0cZkkOLgsQQMtZNWhbSNiAVAozeaDo+QzDzV2QO0stePU40TJBg
	 sBM6EZ/FAxDM8ZITCruYvFZ1NIsrfbiXA7gXRzki94Ecv7VwRO7cKgKUzys7vZ6kGdA91
	 eyGRIrt2Xepefq4WGrwLY1qSiXWni2bZysgfGsp834VEnsNkHJuFgJwjTUnzk8YtO/0VA
	 1TIpTK/aW3lZrJjilnGuumlNnAywc1SKNeXCEBfsSiV1iNF4DUgKDYZfwkwW68xGL99WI
	 Z7bV/t3k/Fp6rkcwFnu8dk7KyhCVL0QQ50GYMsN/ep95m/pCtm78e5OK7O1mixWCDdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388012;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=0BUCM5GG3Uq0S0jAwSm08J9bnURjlfS83j2tLFOaUUY=;
	b=QFHjSOR/PlW4dl6Wi0OPnLeAEhW/V9aDHaMhS8QTsJjUemDWfjmM0TSfw2EdBPx8E2ur
	 fm/1eyyMNm/S/GfY1kudJt7q141lsldKpWkxNIiHvED+s2DyDZWUZfDb6cDxTXPuJ1/hz
	 oYyWL0Zrnfm+aBOGqE8cvxgKXSzDg/xAKJG4ATnvjPLrNuOfcBZSF7+4CZj301d9vXYB5
	 AXxQHxqF1p5raBckUHtoWuOIb9ygBgUWNmXM/xBjj3vcvOXOyg6pK8A3dPfenfWi5PppK
	 B3tA+ge75/2BljIQu7wxjE+g2o3xAZKwzijJRm/SkMlBm6M8TWRCPUdcTau90IUrl1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JsQxkOfF;
	arc=none smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BC44606A33C
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 02:26:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BC44606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JsQxkOfF
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-70059e4dab6so758794eaf.3
        for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 18:26:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797388010; x=1797992810; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0BUCM5GG3Uq0S0jAwSm08J9bnURjlfS83j2tLFOaUUY=;
        b=JsQxkOfFtXQezVlxJ6bct8JqouifZ/HUDCsDc7Ta4w2S4dX6naSYVgU7T1mT5cbcPi
         yQebg4CF2gbLPgIltPYgCHTYat3XRRm0kwqLXsHh69xb5mQgRzm/vsoVc2oucsaqMQJ0
         NeUYTAkG4z/gxZnJcH8IEJSgOD+3M4uLAwfDf9nC8pv5GkCdQcr88SlNqd5BJQ4WFCz9
         +T+ND2Mwa7aFO77ETuIGGnqJVIIpq5zyrVydz7YzqI2iXcecIzM6IQF5K1N5oxwhG2rS
         csAdDdWwODWclwGmqcO0z1oa5F5DeczvEh1AjSIZDNX89kRsOmeZbVBjdlFPZ57WaCG9
         41Jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797388010; x=1797992810;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0BUCM5GG3Uq0S0jAwSm08J9bnURjlfS83j2tLFOaUUY=;
        b=vCLuqcszeYAvmreO5VyduJilWtPGesawnjEbOKJz6UmVp8DIGBcz8vRtoDd+4gLW7G
         eQt5rYlIe4biARdMLiID/gJL6LtJISZnZT/aEPl/WuqKe0fhRbaxWJN/zsulSnCUsMRq
         B7FJEgXJkMQfL7wc1GdokTtLSev1I3NORWSnRY8pGoyxvAPNsKyO7jWBYwbXEMuiWsB0
         RfRJg3+2GFbzZDR8Bg7YDaX2F4Ed74vdW/0kWLGYJKfRcKrQsvL8NMb2thmjJO2U5vho
         A/2lIY0QA1lr2G/8jxs6w3Xdo2vL4674wRrxXeG7UjCl4aHTdbkpPCZAFnffK3OQvgrd
         JmFQ==
X-Gm-Message-State: AB4q+uEcq70GrUqIODFz+GfupLgwr0QZ85tjalOSY7viGDXUBh/TrHHQ
	ICf6aw4b5saee9K9mbS3PagC9/cizCNtqpoWufMIYsRS+3nOF4V9TjZg
X-Gm-Gg: AZFdTZeTZiv04Nbije+z47xxGxDGARbjVuLf8o+7K5rK2heKfwWuMFH9dAlW+Pl8WUD
	zgsubs7HwtLAEv+BuAcctX5vlGYf702BT5El5DsSiCdSFIO81ZPdii9NeztNno/+XmdbLyyoe02
	0XWZ5jQzYMSXB4ZPAHu0oPVGEapcDzrYe/0l6PNUv2sdxK9rYmOBXfrnX/lGzWTP3KrZAspZ4Co
	/sFlwCSnIMLer3DYkZW829/n2rikIE5ZZYVJltDzModZ5YLNGzlYDvxzHMp+ttZo90dKSy+eezF
	azpkQveIvcnYVvvtF44A2qv7tbaJbGWdLtCGmxV3o1Z2IVqikOBmeA4uGwILdoWoa4DnMS62WjY
	wKCQC+rY30quVAY/URvqT8t3rUopzHXTu0xwX9sH2dl6JstygglGlMt+biqzlHR0IWlSl2FkD7F
	Yc/sS9GKnXhdZMyOBZh3H6jTNzLZvJMra7kyHfkYH7rHX6hNVA1sveQt2xpaJMFa3nsvGcDxWiN
	BtMJhwUbO1blp1zpTM/wlGc6rWdvWH88SWgQ/7CCtaiPkaVO0uQY/8gW2U1fyFTbTg7Y03UV5Ju
	jXTFwzd1hwITn8w+tdDi/xRzxTJ90yEoaWlW3sjPyCMaKctVXh4LwcdIJZaNk0SKHpYdOs1Wg2z
	xvg9cL0mO3nbSv3mWGbH5ISPMDRSgbAlx0H68qE57X411YJH9+Azl0B9zfrG1PFh2RHkX22YAj0
	b8NxrqtTMLGlB/w6zW5GR2NLV8pO6+kg7ns9T93x3NbWzeORe52fPoriqVHQggUXVOShi/x1wNt
	C8B
X-Received: by 2002:a05:6820:1345:b0:71b:187f:21c3 with SMTP id 006d021491bc7-71f6abc2b87mr1218562eaf.42.1797388010431;
        Tue, 15 Dec 2026 18:26:50 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8659617c483sm3885920a34.10.2026.12.15.18.26.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 18:26:50 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 19:26:39 -0700
Subject: [PATCH v2 02/16] serial: 8250: replace both divisor callbacks on
 registration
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261215-submit-serial-8250-fixes-v1-v2-2-db317bdfd2f9@gmail.com>
References: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
In-Reply-To: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Jisheng Zhang <jszhang@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>
X-Mailer: b4 0.17-dev

When a driver registers a UART over a matching slot, a baud rate
change can call the previous driver's divisor callbacks with the new
driver's private data.

__serial8250_register_8250_port() removes the old port directly with
uart_remove_one_port(), bypassing serial8250_unregister_port(). It
copies only non-NULL callbacks from the new port. A driver supplying
just a getter can therefore inherit an unrelated setter, or vice versa.

Copy each callback unconditionally so a missing operation selects the
generic implementation.

Fixes: 0238d2b4a4c7 ("serial: 8250: introduce get_divisor() and set_divisor() hook")
Cc: Jisheng Zhang <jszhang@kernel.org>
Cc: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_core.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/8250/8250_core.c
index a3bf906e4c4a..720906c65943 100644
--- a/drivers/tty/serial/8250/8250_core.c
+++ b/drivers/tty/serial/8250/8250_core.c
@@ -831,10 +831,8 @@ static int __serial8250_register_8250_port(struct uart_8250_port *uart,
 		uart->port.get_mctrl = up->port.get_mctrl;
 	if (up->port.set_mctrl)
 		uart->port.set_mctrl = up->port.set_mctrl;
-	if (up->port.get_divisor)
-		uart->port.get_divisor = up->port.get_divisor;
-	if (up->port.set_divisor)
-		uart->port.set_divisor = up->port.set_divisor;
+	uart->port.get_divisor = up->port.get_divisor;
+	uart->port.set_divisor = up->port.set_divisor;
 	if (up->port.get_rxtrig)
 		uart->port.get_rxtrig = up->port.get_rxtrig;
 	if (up->port.set_rxtrig)

-- 
2.53.0

