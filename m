Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796452548;
	b=RWhXJQM+haHuBNAAto2jtIvsAxc5XniZpO7zqdmwaOgVglKcBPduzjnaKjEBLcTfd4EB
	 7ydqGorHS9c/yuLyB6HWejJJvPm61kjyxmQrQ/v7lgj6QCKiK0zCPIX5KFldITsCyLk1E
	 wwInJyX+N/WhoBh8I+D4Zq57k3rXwfx02GVonGao6s/S/tsj2ogPXae4LCTME9fkC/lWd
	 //WJL6WScBd9meCukrR1mH+CIFBildvuMy6d8ZAMvHXIRB07j8yyUpWdBF3zonQTT3EMY
	 G7I2s4do/5R5pw1ivVGIiM73AH1RxmU0eBjjc/iTQ73MYpGovgasouJssHnirEIXL8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796452548;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sE4DeI0lSpH5tMkVBHO6WJ/+IGDpQI5jbKOLVu8mqzs=;
	b=Em/0x+aX1IFrb1ewrzCQmNItlHzmAZI9nf8Of+8vnga2Xsgiy20x0EZQhW8KvdOgNFnL
	 sMJ+YtCJUCFzYfPb23qWC66lRpGchNc8Nq/G0iW64sFtIiOEOI/IlM7XCOdB16D7KYBDt
	 AAJMYyJqqi/CzmiafJ/h7mvB69ykw2UdMOJ9VqKPNmrnyBmnitT1ZFjP1wjEHgeTA1E6j
	 AiuaffJIFhxnwNRbXlbq0ZQvjzvATKCjtapYzJvOFn3zJDlHASrj3vrlmZRB333uXinW2
	 beam5Syza8kRmHz0oyGCrXNMJQO5xTcHHc2UsvlIiEPXS8OuTE/PZzumuOs2hK8HY1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ner6pFzo;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D51D4606A330
	for <linux-serial@vger.kernel.org>; Sat,  5 Dec 2026 06:35:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D51D4606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ner6pFzo
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-33fb4680717so7742eec.1
        for <linux-serial@vger.kernel.org>; Fri, 04 Dec 2026 22:35:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796452547; x=1797057347; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sE4DeI0lSpH5tMkVBHO6WJ/+IGDpQI5jbKOLVu8mqzs=;
        b=ner6pFzodK/85/66YJFkMyrJhNksRI+HGBrXcaACPC31vBjhP4ooh9J7jz0uQ7LEpC
         9QqYzew9EMcKCrXf4WCBRlaPtwMf/5JQcVaZBZccw2rqBJR3PYTTCafThHC2ODnnS7KR
         cYNELdfamvg+Nz+F89wF7GawRwWTP8T/7RiqJzYC0RLfv7YrgEYi8iIf+4R/5aGDV+LP
         EmQ2LAa9ovNQIuGoJTeMt5oFv6J6M8G04dE+cyhHf2pKU5O0icaPkmCKE7GYYLDzY6hJ
         KlehYvoM/BSB1mVSxiAmT8GU0w/XEfUcu+W8eIfIRH1ZblHEuUYBH8X/7pxHnr4U+Le9
         LwrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796452547; x=1797057347;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sE4DeI0lSpH5tMkVBHO6WJ/+IGDpQI5jbKOLVu8mqzs=;
        b=AfWO95Ov+PnVPJtWAp/uw7hppB1yjpJeC0khaG8x5cwefDP03cmWef2cQJcI4ALMQ3
         yI9DKIYfiRAJSjea1KoEujHy17GfTqxUPqzCeOxzQ3ebxylwCt0xOoEcuxeajGuEdf2g
         nsRay4AMclktKk57AoOe2RH84r/QScNl/zOiNU2Gh4aOGGj9zQ4za0kIBYz4uhdE9eB7
         jbD48108/P1VFx4g1ng6UOzQwCHz5dENTyx6RIG+dMRmMsiNHA0HHuINdWzgP+QpHIjN
         1NUFPDLPwtdGFukTQnN5VQtiExwp7WXSawSb9uMKZOawhtm4neEyJwCDlX5nC3REKTKq
         NRbg==
X-Forwarded-Encrypted: i=1; AL+hErG2DWa5wOe7qB4tQQYqyBUWAXWGf9OVWbg7Sdn2bJWqwZ3D6aSMx7Ak6C8JLcsjV/pBNamkL39b+tr/SaM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEl5bLCFHI6GhLRM+na9E9GBtdQ7H20mk6uGaPLqOkLjipa1emC
	9PEcDhQywZMTCCE+Uj2tjgwFw/+7f2tg6ZWTVGR/PvZEvej5JIrS/wQi
X-Gm-Gg: AZFdTZeHyZ8AIU3QdxKXitD2rILjVKDT3kWgeyeVsCYHtOEdfAKmN+Ze5GP8vVB28eF
	IKgFSn7cYCZDRDNa+FbuN324F7LQ1PBEPwyrnpdJampvVmj5Vn3XRS+d/RqUzYQE2hKArRTvR5q
	Ew/1hcs712ISym9/WuBrLAoOh7020jDgIe/EUA7QjJMMvUhHpSW75WEOcAxBJBW5aNjV60cERB6
	A3zqDbwMXX6ajC4kXzVSlx7aFkcNbOfUpPD2vR7HcyMI4FtgV1HJpv2vWjrXPiqBPg7iLmqmtOZ
	M0j2mWUW68SPSOBcsu2o3Fkk9YxmAw0pF2Vqy5gCHc2wjqGQxUBZUPHOD5J5zadTxiMUpC1orTH
	v8AjhNWtCaEofqNnkiszZiSuUg+ZkCFxUJOMW/RA0t5ATZ1DCSy2u3bF0Alumcn6T6ZcY4QXx6n
	+WmxFXKSPa7Srvf3/uUuycan6JcItTgUovTp1OJdZn6E6Pk9fmZnN8NgVA/9Jbj0YdkSXrOfn/e
	ba0FW96eekP1o7Z0p49NU1CZe4m0Vv5rWIJqSSxWE+lib5XI7EW90Rm/D6hAy7Fuguama1eBAUr
	4sTZWEKktCXrH4tefRJKkzXozfNL+SyX4A1siVJqqUjNmrNoGfAeRD18JjdGcslGfxU=
X-Received: by 2002:a05:7300:d084:b0:369:21a:dcca with SMTP id 5a478bee46e88-387520dbfe2mr4070830eec.10.1796452546997;
        Fri, 04 Dec 2026 22:35:46 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm20884183eec.7.2026.12.04.22.35.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:35:46 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Richard Genoud <richard.genoud@bootlin.com>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>
Cc: Praneeth Balasubramanian <praneethb2002@gmail.com>,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	imx@lists.linux.dev
Subject: [PATCH 0/4] tty: fix a stack overread and missing locking in serial drivers
Date: Fri,  4 Dec 2026 22:35:32 -0800
Message-Id: <20261205063536.2519566-1-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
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

These 4 patches fix bugs that an LLM-based audit found. The audit checks
code against the rules stated in kernel comments, such as "the caller
must hold this lock" or "drop the reference when done". Each changelog
explains the rule and the path that breaks it.

The patches are independent of each other, and each one can be applied
on its own. They are against next-20261204 and also apply to mainline
(007722b8211f).

None of them was runtime-tested. There is no reproducer, and I do not
have the hardware. Each one builds without new warnings with W=1, and
checkpatch.pl is clean. Details are below the --- of each patch.

Tools: GLM-5.3 drafted the fixes and changelogs. Claude Opus 5.5 checked
each one against the source and rewrote parts where needed. I reviewed
every patch.

Praneeth Balasubramanian (4):
  tty: hvsi: fix stack overread in hvsi_version_respond()
  serial: men_z135_uart: do not release an unrequested memory region
  tty: atmel_serial: take the port lock in console write
  mxser: take termios_rwsem in mxser_set_serial_info()

 drivers/tty/hvc/hvsi.c             |  7 +++++--
 drivers/tty/mxser.c                |  1 +
 drivers/tty/serial/atmel_serial.c  | 15 ++++++++++++---
 drivers/tty/serial/men_z135_uart.c |  7 +++++--
 4 files changed, 23 insertions(+), 7 deletions(-)


base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
-- 
2.25.1

