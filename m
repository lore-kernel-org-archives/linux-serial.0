Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796569105;
	b=ZaBTUwBTh2H0ey3vd2+ezT2c/L4QAPEuGzozx9fbJL0dgyjx07H6+6NkLbNOhvtyXqEu
	 9NnK/u7Gi/+/Z/Bz2sDPNrj7eguVx3BAMUIFsABdibPU9Us4/qSRsx9E1rOD2UBdBikJd
	 HiMqmSCj4kLc3iKySh1fcPZ+P3fjml7widECQ2oTP/9OVWkJCT/eYvXAWLmUdFmjJAHKL
	 t9BWzjYfteC121BChwVWnZehq2YWPh6bLNyXqWmhW7Lp2umZ9AJSSh76K8r1hfVc1kxo9
	 AO7BkqKm+legGDXv335Of6hPaAqla6LNeSKN3d4lRhjksJlI+BSNfGaunL9Xjv04AIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796569105;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ypT71IJl5GQOFMdC63cwWBk6O23T0vBg9gO3GwdNttM=;
	b=smKYdmIx9r53aLYTkAXMVCrPDURG47fev8qR+Axz7ehkcpOZZshtUZzJ3n+PlYEx33I4
	 t3VsXxePnKruNLJ2sRv8APlwaV7OUPYnmJhPZQSWlbNh3hK9J+ZSONYdmNZfXNW7qIrTo
	 erZfJO68j7UvIDjdsHoBjqK/VuU6g4oAQsM9009gNLl5q+bdjLUxy/M0rXXQmFFChirHq
	 GfcfujAwgnihMeTXzGeYy7SgnUKvl99Cy4CIUOe+5GRmCdgmt7lh/9sncB1zo1XvNhIp7
	 9eB71Vb1WzPM0xoqmYqcWvpDdH5lOdWV8iW2EH3pxrlzLqjND9m7n1Di1TJka0B5lAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="zFbwPI/+";
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EACF2606A32F
	for <linux-serial@vger.kernel.org>; Sun,  6 Dec 2026 14:58:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EACF2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zFbwPI/+
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso1015528f8f.2
        for <linux-serial@vger.kernel.org>; Sun, 06 Dec 2026 06:58:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796569103; x=1797173903; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ypT71IJl5GQOFMdC63cwWBk6O23T0vBg9gO3GwdNttM=;
        b=zFbwPI/+TVPiKyCr+Hx+bU34KeatF54r1HT8heNd8HXQxq7Q65UneTW19VSwGsHCLl
         OFrcrezUaabg6cu52QfAPO5KWkdbSNwYGOHhdP/AVsy5kySBcKJ4ewlQfnDuywj3+UHN
         8lm4eYflbdtIFeD9QRTBJr1YWXKPRCBvaZbC0nXEHhgm4lJKxX7yKQPAzWG2ZLxCuDr7
         KVW/5v1hMU0EySeRBQ+/I19Fm7+PCA8U8rJB+mMDOMKT5siy+YXAcZAYP4P1SnrsBLMy
         PaY2/HOR6iLJEdBPwwSms0tOtbMGtZq21C6Y2QQbJlmXg6bslsXkdvpeVp4mbjMMeuZo
         Neew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796569103; x=1797173903;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ypT71IJl5GQOFMdC63cwWBk6O23T0vBg9gO3GwdNttM=;
        b=YCq8pHJ8WBWScIKDz2G8c6cwiKG3tMV+l+8+Pgt2G95kMLQfHOUv6V3c4hkN6Y7Sz7
         x56rlkfkvX4FgjZNoxMvH7s1M0dykVYID34L2CEpoWR3keBFDKa/G6QR1DfRxhd87m9m
         djc2J9JQJgckQfNKml2CfVGf5RYwZwrdxviSjjkyWMar4D0A/zKH2oDqNF9ae+1EMbFa
         MF5JTLqndj785K+N0GANLTQpTqT4VYUuhOI1snUYMXMzfLqCT4TmTYmYT1sobH2SqbEW
         Ghg3DGJ0h3NpB2VQhQxppCYdpryOV+pUUtbWLgkdelYL3hhij9wZMIuQkPnaO3hL6iKI
         BkWQ==
X-Gm-Message-State: APuU4Z8H8kgO0rw3YkPJnvCvWgK27paG93sbfejVXLv3m0J/2wpiIEXV
	+aTTEK88vjT09e5gP3TLg51HNEdOVQkbeNkhH5aivfHS3uqonK78/AXhQq0g2B2k
X-Gm-Gg: AZFdTZc2xaPztsG64BKENpxsYjH6U/gt7H00hCXt6xXmZFC106Z+uM8Vdm0wY5pvWtU
	44eDrxb3Lk+GoJYXVlLuwpf/09SjmPOxXpwt1TwmpFDY2Iy/JyiL3N+xrOWL8s3N5nStz6b+hZz
	z1nrVLHxYVOmBkI35wXZeHnjx6lMZ9nhqIT5+Z2Kcc2UYkckGYKXGTFFCth34gcy3C3mB7Gzoo0
	LoFZA7uVzc5a3ykmGg8SRaimAoWwEer3w5P5n8zfiEEtChm5dSvAVyiJwMeJPfcPmdpzmckyMmv
	9XDgIKsdDSnIw5/HLlE6/cwk6EWtr9GGdJZUECAOfleB2aFDZR4HXy2YZjHt0gmN7y6pvZQjVjc
	O+chGP1X2R450NQYf/SMWCAKL0I4mYfP/hDevzJTMkf6mUJ6v70QHxQiP/HMPITeKlMvo1BLLEE
	j67PcmAveZwaFLJ+vKwhjByigeNw8NS2UvzyP0y/vrsrocbP1Sco+h1+5cxx/yj52yKweTWydwi
	Zq1j6mVkLzdibCGxvod8fO+A+SxnpKTWsAPJvX715idnEnZJphSpeikROQzgMyBXsCb+RNKM1vA
	E/xjjCn/8e6xu4InUB8/kwE6nF794/CG602jRgzv5Es=
X-Received: by 2002:a05:600c:37ce:b0:4a8:9a2f:d27 with SMTP id 5b1f17b1804b1-4bbeb8e95f1mr161113985e9.25.1796569103326;
        Sun, 06 Dec 2026 06:58:23 -0800 (PST)
Received: from fedora.jkuat.ac.ke ([41.204.187.5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792besm302915015e9.4.2026.12.06.06.58.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 06:58:23 -0800 (PST)
From: Bramuel Barack <bramwelbarack89@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bramuel Barack <bramwelbarack89@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	sparclinux@vger.kernel.org
Subject: [PATCH 5/8] serial: sunhv: remove unused linux/circ_buf.h include
Date: Sun,  6 Dec 2026 17:57:42 +0300
Message-ID: <20261206145751.25751-6-bramwelbarack89@gmail.com>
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

Commit 1788cf6a91d9 ("tty: serial: switch from circ_buf to kfifo")
converted the driver from struct circ_buf to kfifo, leaving the
<linux/circ_buf.h> inclusion unused. Remove it.

Signed-off-by: Bramuel Barack <bramwelbarack89@gmail.com>
---
 drivers/tty/serial/sunhv.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/tty/serial/sunhv.c b/drivers/tty/serial/sunhv.c
index 35301d6d5bc6..ce5ecdcfbe52 100644
--- a/drivers/tty/serial/sunhv.c
+++ b/drivers/tty/serial/sunhv.c
@@ -9,7 +9,6 @@
 #include <linux/tty.h>
 #include <linux/tty_flip.h>
 #include <linux/major.h>
-#include <linux/circ_buf.h>
 #include <linux/serial.h>
 #include <linux/sysrq.h>
 #include <linux/console.h>
-- 
2.56.1

