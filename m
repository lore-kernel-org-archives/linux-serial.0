Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796569087;
	b=IC5bdXcvZ0xx1Rd3njZfx3XPlT4ikdBZ2iBUucKZ6lmBJRMm79OeuMTl9hdLM3f2HskF
	 WOVirgTGFsSuKQS82aSEnMmFSpt4K+ZiZPzCEufH9BFBlwVOv/c/xF+8VeASJYgHGKGNK
	 XiGCtMt/R1uFJLW9bflHue55yaQekUUB8UYu06R2OhbB0zEcSGXwqIeTqUrjE6WRUIo99
	 5nltXYdIweLM1IIZKIrEG01hV7gbG32FXNfY3Km/F1BL0tvl3jYVGsoZjiRLkmebUgHsJ
	 dSaAuOBwZLYvUlD7Cg8xS1R9hNxG8eV51B4EyMWc7kay13I8qgg1y277Cni7K11eVkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796569087;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=/j7luUkK/CFeNA1q5Wp3iz8fYlC9gVQ8wTIX5M69JXw=;
	b=Z9qph60vcTLSjam6XrkHdk1bAV/sPo8yVTaObn1H9012CrF5LvIfzsFCXchquej/nln0
	 Mn/SeSMiiih+wQCfrukapQE2f4ka9MqLtEPEoWj96GPxM79bji9BDToFI1VIPBtNG1NdX
	 aEWt7eacxMlzbErE3IQXPaPNq9BT/y/jfmqKJmon4SeqrHAcPnVdcpdICfhHJWX9PcfeC
	 yjbtOclYjSXL0PFnZ0U/vA8qO9+kdHJrIQmBOSupShyu6XmrDtT2Jrz3zQ3cDFFNDPoxj
	 v83pwAWqaUQ++5/zEt16bp4PgOlggBmqHsTq3Sy0Y0MREDfAJXecW9Pte50aKop4EZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="pV/AXYEN";
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2565B606A322
	for <linux-serial@vger.kernel.org>; Sun,  6 Dec 2026 14:58:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2565B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pV/AXYEN
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so22349055e9.1
        for <linux-serial@vger.kernel.org>; Sun, 06 Dec 2026 06:58:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796569085; x=1797173885; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/j7luUkK/CFeNA1q5Wp3iz8fYlC9gVQ8wTIX5M69JXw=;
        b=pV/AXYENwnodcs+TDiec5V7Szo/xtitWIPaGE59HTXKInDW2KPyeOfQAdK2yK2wIJl
         3llGABSSVaYrR6F4yhCelHQ/e8n7snH+gOc1FWpOszt8EOq4aSPdP+WiWiKeaaG3AkgJ
         +KJ4/JgBQqsdo5J4NOfFgAOliKqwBMcZKyL2B4sgWjKpLwodH0XKExKqAIY1VVCojLZi
         uO16kCOog9K7+QxFmXd6g2wJKg7Fi2TW7rCdkHbPejQv6TsBKfoJRZIYutmdeM69BDry
         iiotn1mvhVa/FGNf7zr89hD3GFWlenHzkG1VDxys6lVpgSvZz0MbWQ7wWWtxnpj1Y3QF
         X7jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796569085; x=1797173885;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/j7luUkK/CFeNA1q5Wp3iz8fYlC9gVQ8wTIX5M69JXw=;
        b=MGoqIuqOl/9k7uppyKp4Rw2fq7SbqEkPQhVD/dmdpKBSkiP71z9zB1J3ISoM16Nl3L
         hRUKBMa+KPE12wR2uGW0Enutc3MZNKe4odZ+dJKajZ2fTtMCXYYep+AXyI/+7w2kjgD/
         0lZ6q9VikGVCQdyVKJscswLYwj5OZgDiK18Qs3W59yYKRk1SUwJX2lnLuePR9+ZJzpl6
         mA0qemCRp7D0JPGKwhqBxzoq4/pqiipnAgh5drtMskgskN7ATItqLvJfGu1ff4ljABF6
         1rTaA2NpTysF0ZyOjPocVd3WBDcWc1bAp8yn0j2MOnfwOTqT8WNj0aoiSrRtiSx5bWLc
         9OFg==
X-Gm-Message-State: APuU4Z+mVW/9ykjFP4rU4wWR/K63Bv+TAaLjjUsyzKb1RGDvKJt3GJwa
	cOTC3omEHEaCluz7VtwnfR0OVWcoP1bBabCThb3geu7ta6y9q12Ru6TG
X-Gm-Gg: AZFdTZf57q+kQXCHtThfRGUdqCoamNcaVLUJpZ18LFC1rCLpoZts4ZC53iI5ukzJ931
	O5U/uJk4NvtUmvtnMo41pLGLcyvYg+dT1LbUBkk0XybFWNFrtEe5XPRV6HogCd6rjuApng8eLGX
	wS0tOS34PbeNR9l9/Lg9O3cTu1gccOzSORLN0uDGqfKXGMHG0JjrQmK0i0jRoadMeLxBcDCsKSv
	VafR3oRH8MOimCEDp0RbDWfQ9LUbFOzCGjFBrXU2P2uigPDq9mkjbt9p6xzcPJ7amR+h7VDlPhG
	B1xdNvdRuweTd8EleqlrJAPeknMEvDy5kNQJqAjp9HNSeMcQa12lxx8oLyqya6eUI841xWv6jma
	OrOOCjdjcyULfmpECDZYcUbI6uCalmUSpd04k0GpoVPvr5VizBK6+UN+/JnYIoqRmwUslaP9xqa
	/KL3EK/9ZVA8KxHOTbB/J2ghBJkDMTbobOevoWtm5YAVfscP937I6sJy/t4dKPfR/k/Uw1r/Gek
	tgGOTYaHW9YMZaJ4kulmPw8g5EU12WlP+Q/baffnn11NdJJU/HaOc3tzPWHhBeYXKQfkRI9opXC
	hdTDAr/uj57N6aU+knV8FZC8DdfLTVe+8GBZfbFdwBw=
X-Received: by 2002:a05:600c:3488:b0:4bb:6a5a:7839 with SMTP id 5b1f17b1804b1-4bbeb8f992emr151356725e9.34.1796569085410;
        Sun, 06 Dec 2026 06:58:05 -0800 (PST)
Received: from fedora.jkuat.ac.ke ([41.204.187.5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792besm302915015e9.4.2026.12.06.06.58.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 06:58:05 -0800 (PST)
From: Bramuel Barack <bramwelbarack89@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bramuel Barack <bramwelbarack89@gmail.com>
Subject: [PATCH 0/8] serial: remove unused linux/circ_buf.h includes
Date: Sun,  6 Dec 2026 17:57:37 +0300
Message-ID: <20261206145751.25751-1-bramwelbarack89@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Remove leftover <linux/circ_buf.h> inclusions from eight serial drivers
that were previously converted away from struct circ_buf.

All eight drivers were compile-tested across x86_64 (8250_pci1xxxx,
pxa, sdio_uart), sparc64 (sunhv, sunsab, sunsu, sunzilog), and mips
(ip22zilog).

Bramuel Barack (8):
  serial: 8250_pci1xxxx: remove unused linux/circ_buf.h include
  serial: ip22zilog: remove unused linux/circ_buf.h include
  serial: pxa: remove unused linux/circ_buf.h include
  serial: sdio_uart: remove unused linux/circ_buf.h include
  serial: sunhv: remove unused linux/circ_buf.h include
  serial: sunsab: remove unused linux/circ_buf.h include
  serial: sunsu: remove unused linux/circ_buf.h include
  serial: sunzilog: remove unused linux/circ_buf.h include

 drivers/tty/serial/8250/8250_pci1xxxx.c | 1 -
 drivers/tty/serial/ip22zilog.c          | 1 -
 drivers/tty/serial/pxa.c                | 1 -
 drivers/tty/serial/sdio_uart.c          | 1 -
 drivers/tty/serial/sunhv.c              | 1 -
 drivers/tty/serial/sunsab.c             | 1 -
 drivers/tty/serial/sunsu.c              | 1 -
 drivers/tty/serial/sunzilog.c           | 1 -
 8 files changed, 8 deletions(-)

-- 
2.56.1

