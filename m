Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796569099;
	b=vkS1s81N/MkKvARmgo6VoYBAY4KiZ5cJqDQhhoq4NjGb7YDQddgWtIgmreXE+GEPGCHX
	 2tGxCC/UCIoeyCAN70NF4rGY0QDZd+gF9TVBtMi05cBYS7agfGaToRjZcmWX0xuBcCOl2
	 SQK2b7ZkbbESvdOu+L+1dhrIdc9V4TRlpEHL/Dx43c/ygwqItCUqQ3CNFNi+TGHcThvtv
	 Kr0hzt3X1oY8Q2Zqc+RfcUVkCLCB/OnRj412q3T14r+2Jr7bbIvOcIYeRGwa4INhuhir9
	 tcnRh1sr2K+1zvWETKfWKRT30zI4esr8mM7QqD3otQNrnQIKw0KAXkE1pJ65Tui2pLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796569099;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Lcl22UiSvNC49BKD2Vkqn2+ZXQSk8m7DUdQJmeNB82g=;
	b=zDFv50BuRbnFc7KmgXYnsiIt7XGMT8fIwr5lPwtsEHgF4XCm46kYwDaSwdr4vjDEwL9B
	 sJ9bhiORwB3RSG67ZoaLjwGesAs5YmY2R8QqmllziTOX5r67aLHTxG5HYXZNMh9q/4aCU
	 QK3KSm1PDCmRGUWrILWTlkvHtQTdZGnxEp0pbTmRaQAXhYnPb+31YZJETCGW0TSMxw443
	 XMLcahKimLxktKgF9tnvRqAglLhTWyk9jnTM/aJ5yh4gcpvVoyAj2Iuc29LdlA/4Si9S9
	 +BWH/C3NCagKR3ZKil+Cr7/4rByZazdX0stUlWi6SjuB9nEoVK9fC3pD6jq0yFaSSWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cEmQY0WN;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31EF0606A332
	for <linux-serial@vger.kernel.org>; Sun,  6 Dec 2026 14:58:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31EF0606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cEmQY0WN
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso20662495e9.1
        for <linux-serial@vger.kernel.org>; Sun, 06 Dec 2026 06:58:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796569097; x=1797173897; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lcl22UiSvNC49BKD2Vkqn2+ZXQSk8m7DUdQJmeNB82g=;
        b=cEmQY0WNRQl4QtL8VLjEPBrK8o49zwNIHm2U+oKru33Os7IZpxwzAIXUg/Y4fZFKS/
         M8SPKkEEIUORsP8CD0DqeW9IhpUTWE4NcaY/yyNQ9Fm33BNl7s2Tgro0l8aX9hKcfo9i
         2RbcZePquddnzQ1OZ+jzNf1uRc0RAqjEtkxbid86Hi/r58eehzGNgE1T7q95IX/8ehvV
         Zn0d1/iYdcZQon5d0SBcYs6ON9GZvevMs5TmxsxFnoUHOOJiD5MZQoZlkZqDHtv1Dm5s
         G5rWFeVh5zPfgaJjUh4m70G4wXOOOLwPp8W2n+HwKSK2DaIh6zyuDIyTAngsgQC6vEAi
         W0cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796569097; x=1797173897;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lcl22UiSvNC49BKD2Vkqn2+ZXQSk8m7DUdQJmeNB82g=;
        b=s8PYQHsLuS2EBmFeoAdzyZScEullCYRVS/gVv74i9qIw2oq+xFiho7VOTzMAQLtaTl
         GsPvNF4eH0S3bzjJ1BksD5Sx51K6mlTvKf7l1kr0w3fgXUVO05Bex2VJn3JgGIi8w3QJ
         34JbEknvo2vg2dsa9tPlAIZrUqFEmA33S9Ai+SVX3zqgg1svq7JyQMmh7SsNSeH9PuVp
         Ho9xBUBmK2d1vY0bQJH8SAiKtqAdmKSG59E5zwhK9F4d7vOBZjug4wS1XQvm+N5MIle2
         +DQWCod1zy57SuSa+OVym+ucc6+mHfWFXdOfQgMD5xfV+vl8RIMZlvcyknE8Ryzdep3f
         9GOA==
X-Gm-Message-State: APuU4Z8IeTCcyvL8SnCvK/+noI3f50xPBSVID/b6t9Juy2NdIQC52//+
	AGue82d58MTzplErjde6aTry/YADF/tSGoERCLGPWPjON8BPb6ZZ/Sr5
X-Gm-Gg: AZFdTZfGIheXqyzKCAK4GgdloKI9Y0A/wcgfTSS5DQBhdVWan0vWp+BXs2rEymCl/r8
	URlFxSOrySEYnmyIyGwF80WENdgYZZVwLfia1tS3QK9HtShG6zR/4nVHT4DLJei/yhf2D6jLm4p
	omdqQA56YDRVxuXBwiwfWWbTdp5x79JWfI+Q6+ewcuX24xSxT6fa++kFfG9taGTx/k64J5fxHbe
	cFGcIlR23Xot7Xp4COPo7/aWDsS111jNXlPtkw76L7Sl1h3y7TjL/eDh9NbZqjw2X/uBNLWubHn
	zO6ei1ca1c80DalVjOyIrwG10tbWEZnC9a0a7ZzCt7kDvAp6idw5sbWyeZ5pskWzPsc6BdyJkE4
	+Y5+SUafaUlzJRUDoh5eqf/tPIvZSUZlE+BEoxPmRo4jp+HXehyrBcvoUqvcYvKXecGXmdKYcnq
	663CSmYHSUGk+vpmq8bUQlP24I5od1FMrtZ2BKGdkzfERWbHCh6KI41cggokJ4Z5RfQGGVv2af3
	wyVAn2+HanR5aO4o5qNLLOGEyfF4NG3rk1hBomYyPlQjCC+iGiDs9i/fconazlEnXL3qYcbSlIR
	sg5F6/b99BJxg1t5FxALfWiKNcKsWPrM2FWqnmvOI68=
X-Received: by 2002:a05:600c:628b:b0:4a1:811c:8078 with SMTP id 5b1f17b1804b1-4bbeb8e110amr161072825e9.26.1796569097385;
        Sun, 06 Dec 2026 06:58:17 -0800 (PST)
Received: from fedora.jkuat.ac.ke ([41.204.187.5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792besm302915015e9.4.2026.12.06.06.58.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 06:58:17 -0800 (PST)
From: Bramuel Barack <bramwelbarack89@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bramuel Barack <bramwelbarack89@gmail.com>
Subject: [PATCH 3/8] serial: pxa: remove unused linux/circ_buf.h include
Date: Sun,  6 Dec 2026 17:57:40 +0300
Message-ID: <20261206145751.25751-4-bramwelbarack89@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206145751.25751-1-bramwelbarack89@gmail.com>
References: <20261206145751.25751-1-bramwelbarack89@gmail.com>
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

Commit d11cc8c3c4b6 ("tty: serial: use uart_port_tx_limited()")
removed the remaining circ_buf usage from the driver, leaving
<linux/circ_buf.h> unused. Remove it.

Signed-off-by: Bramuel Barack <bramwelbarack89@gmail.com>
---
 drivers/tty/serial/pxa.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/tty/serial/pxa.c b/drivers/tty/serial/pxa.c
index 10fc8990579b..581048a930fd 100644
--- a/drivers/tty/serial/pxa.c
+++ b/drivers/tty/serial/pxa.c
@@ -25,7 +25,6 @@
 #include <linux/sysrq.h>
 #include <linux/serial.h>
 #include <linux/serial_reg.h>
-#include <linux/circ_buf.h>
 #include <linux/delay.h>
 #include <linux/interrupt.h>
 #include <linux/of.h>
-- 
2.56.1

