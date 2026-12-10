Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796935659;
	b=TJhWr5QCDXuGc3Bddn6SitaOg+SZ01WImI9YL0DXwV+mPc66xSgfERvruavetOD/cnVb
	 DWH2w41sB6i5TTpl51/HTqpOfgAsnrb8j7neBgEBddjbquLk4ksZEYE5YaPGADPPukyIe
	 LrsKYzb/zooH/LtmS6ymYrd3T43a9Cagwq6c99jx1HYf4++2dGOPD9JiwNAunQ0uUkLLv
	 03Oe2f0zgEyzj+AyJqHYTYCU1oPt+rWPUVvPGOhEQ62HLNuhJ/L3YhZfIHO1b4iTp8JB/
	 X2frJuijdo3ZXD9iulH3YJ8WVGFHAYNFhxMniRTRWyKQfiM0geHaVmyO2x+bIoBz91A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OmPKCwlwGu466axdkx3XZq9mG9WxVKLLVfRIt+xk/TQ=;
	b=DkXQ99qIqksaEQuq5ddMt3AR26RQLLlzmIyuivdroFV0KcWEfsOY4mnBLFxTclWY2oIy
	 yXZOUzpyiFmM3r9yu46GL23x2tmoGKZZ47Yq7CMATFT0Q6GvsvufSFMQpPhB39IMpzmRj
	 um3/FycX/lPsdY+ctEl0A2j9EjoFRPJUxYN0L0sLjQ7hb8FVMR25K00PWd2y4ZJTIFnYS
	 6h3pjq/HCrsThsWuUsB4oHUHGjer6Bj3DNeTAYOC+xOYSz0jKdIDwYyMvC+u5CY8JjbTF
	 aqlshnZmE5NSQelU0gtuBw8kru8WyRCaYdQgqyTTcUPQInAQWN/MLt8cdUDAEd9s1qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sd7Q9Zc7;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53758606A331
	for <linux-serial@vger.kernel.org>; Thu, 10 Dec 2026 20:47:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53758606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sd7Q9Zc7
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-385d8a00598so205947eec.1
        for <linux-serial@vger.kernel.org>; Thu, 10 Dec 2026 12:47:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796935657; x=1797540457; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OmPKCwlwGu466axdkx3XZq9mG9WxVKLLVfRIt+xk/TQ=;
        b=Sd7Q9Zc7lH3dUetsMT6t6cPjJ5n1NoUg+Gd5K9x9bmeILWy7/J3YI5M6le/7plhkDC
         4YKLRcc1wNWC7pmYAAT+j5MN9cWmIeRo1JPkuvvPL0BNLNh1EwyR8/XRNWZoZjloB3Tl
         jAaA/z8eravCjQ88JqdQ2zCt1f0rElFOwSV34Ej6VlTBqxyMX+AmCbxgzRNvbXmlX/qS
         WaNz5NPUEIU+B6U6VtaX5elc18GJa+bszCbFk70lWQo2acnZFk6K6+ureULnpW6f6qAu
         sLNytNOm2PR9OdKmMI9bcH6XSe49q/FkrfBEWrJSlTPRDc8Zu9Ilk98LOOv4KHHPuZzC
         dSeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796935657; x=1797540457;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OmPKCwlwGu466axdkx3XZq9mG9WxVKLLVfRIt+xk/TQ=;
        b=AaQ2kqCzmGMBTmtrulnEIkiAfQB8MEf+16WOuFaZKHSAQWf1InI68zqAGPFBAe8GLQ
         +zZc1I+bSpWln2/nwpt/cHhnspoEMy/zxt6dRiFd89ymvmfKHDTQfnfjP2kcrmMx3f0T
         CCuk07OtP00SYyBLndfNgJDVIcrveeXbUAgkQUWksxXn2lu8+3Ww5G9Nb97YB5OgbfDr
         M+IpMMBU26o8weUK9W2lC1H4wGp1wNyokDRsldWRyJDD1kP8knP8x7NwlQ38nVsktHId
         oKRhtEJ/r4l3T7QDnuVHpbwxdy3bb8qVsrLBw2LHbM7RxvYRUYx3jaLqy+pBc7p/HsK+
         f4fw==
X-Forwarded-Encrypted: i=1; AL+hErEwktAHBxZz2e32weSR4YehXGIUZrpgNjKWqzRrMOoQk/hcUh6Zotkl4iK90WWXmOWlIdfa/BAKoTj+/9g=@vger.kernel.org
X-Gm-Message-State: AB4q+uETtcbFuh9/UMp4/qH6uez+rM0MnfUSheQPwC7agl5kTgreQQcH
	TwPgBT08k3thDDgNnuFVTrtoO9CDIefEWIqigQzBd1V4yTpJqrTj0gIG
X-Gm-Gg: AZFdTZejjhVRUAo+M1IJiyEFRxjMqVOm/jweik5dS0jxEZxcoiCLhbiwrWaHqlx7Yg9
	CTePiuhmurUk53HUUS6vobcfQsZFt0x06bso6j4mLpFVVXh6jpY1dhPOAuMcsi+6EZMFCDNWIDE
	e/TjI8OXDU+rxJaNxEaFELVDrq2gi0gFPVwZNpHBZcYpuL5CRbUE6VquSQpKZ1n2bjnyrK5nArA
	obaZS3rlyLDQczp3beGZJC737huMAa9fq/oA4vPPCtB3FhZ0f9scdDvvNi9FPol8Nj+P8ZjKWsh
	kPTyYSHnTRDtsbPRf1z0ibp+drCphYviopJQgmSHaLWyqyedDhmty8pFTkFNcuYJTbOs1ARmvLy
	tpjElZ2QGGVBMltQvoFtmX3MqBHzdqJMkNn9kUr9VOR2ds5IMrhCopGvIYOnUcqIAgnaY+9PyeR
	0bQ2la5qYAD5IXQWZAb+EeLKOlLi7VxjpaGTCM+s33BGvEeSpiKy95LGPH5KJ6K0H44GJrLVGUn
	6OFSLDnYh2rMNHdzbsDAr4sOPWlX/WiwsM/ERyInj33Ssz+HInw1WhFuD2nEGAMR1UygsJ8VvbF
	2eI6RNmd3rJHkyM/CJkCo6Vwf0LBQU1q2T/Gqpf6r6PIYLLJTQ==
X-Received: by 2002:a05:7300:a49a:b0:387:492c:9c69 with SMTP id 5a478bee46e88-389e36a24f9mr300765eec.36.1796935657124;
        Thu, 10 Dec 2026 12:47:37 -0800 (PST)
Received: from localhost.localdomain ([205.254.168.151])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b6168cbc24sm193185c88.9.2026.12.10.12.47.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:47:36 -0800 (PST)
From: sindhukapuganti@gmail.com
To: gregkh@linuxfoundation.org,
	jirislaby@kernel.org
Cc: krzk@kernel.org,
	peter.griffin@linaro.org,
	alim.akhtar@samsung.com,
	linux-serial@vger.kernel.org,
	linux-samsung-soc@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	sindhu Kapuganti <sindhukapuganti@gmail.com>
Subject: [PATCH] serial: samsung: Fix clock name buffer overflow warning"
Date: Fri, 11 Dec 2026 02:17:18 +0530
Message-Id: <20261210204718.290615-1-sindhukapuganti@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: sindhu Kapuganti <sindhukapuganti@gmail.com>

The clock name is generated using sprintf() with a u8
clock index. The existing buffer size may be insufficient
for clock indices requiring multiple decimal digits.

Increase the buffer size to accommodate the maximum
formatted clock name, including the null terminator.

Signed-off-by: sindhu Kapuganti <sindhukapuganti@gmail.com>
---
 drivers/tty/serial/samsung_tty.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/tty/serial/samsung_tty.c b/drivers/tty/serial/samsung_tty.c
index 7ce8f2f993e2..2578924680b4 100644
--- a/drivers/tty/serial/samsung_tty.c
+++ b/drivers/tty/serial/samsung_tty.c
@@ -1335,7 +1335,7 @@ static void s3c24xx_serial_pm(struct uart_port *port, unsigned int level,
  *
  */
 
-#define MAX_CLK_NAME_LENGTH 15
+#define MAX_CLK_NAME_LENGTH 17
 
 static inline u8 s3c24xx_serial_getsource(struct uart_port *port)
 {
-- 
2.34.1

