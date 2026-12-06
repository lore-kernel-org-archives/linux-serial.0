Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796569116;
	b=Blo8PXtJlCQsnsog94NyizcMIRYQoQ3DvtQF94E85470dGw81Ej3FIIkE+Je9JEF9j+t
	 1NyEQ/mKEW3VfClCYb6yUwAUCaMTiEZnxALpC4HZPhYCd7wGMzfshg2ZMwtmNMK4KSX8H
	 J8gaOpyHalUlErlqmcnrIgkHgn9k4DUbo2d6NWj+B1+oasIt9QsI+iCFXsL2zWYOKVMot
	 zMa5xZQAXM1b6rqqsOKRo3B69+U4LmKBrbV6uiq7OqDtx4czkASIiR4xSpdZwKxMk/V9c
	 vHlBARq6t8nOFZnllXbzJFUgNS5jlLGbv5FkyUY3XX3dweQMNiigB733UJtiI032mhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796569116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GHRxitgvd8HcGQR/ouIePPmxzSay10h8JHwS/E6Vb00=;
	b=nWzsftdE1mOhE3WpAZETFmQSJr8rwr2Q41kAOJRufST32qmWn8uCZR8RraeZPaLm5x4i
	 6/fxDvWT7yOtINXSwCDjyTuzQMBXUfU9Gc/u6TO8ju+xhcUC9PDZHsfO2G0NLRXuuU3Aq
	 G2Y3qZWJhP7d3Xr0K9FU1FrdF0Keuwdd6M61hvx8o7xYA96TVs0/AD8MLRHNPPj4kG7YY
	 4EuBtnAct9mrdndjW+yCb2mouqV+KBTfizCCqkTpBVp3sHjGAQYvP9dwGWl1UvYJZls5p
	 LaJjdvulik2G3I/JNib70BVaIW6eMWyYbHyJYiwlVeX/1OK+Hcjap2V7fGlKBoeB+Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E5ksiuZm;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADF9E606A322
	for <linux-serial@vger.kernel.org>; Sun,  6 Dec 2026 14:58:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADF9E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E5ksiuZm
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so22351445e9.1
        for <linux-serial@vger.kernel.org>; Sun, 06 Dec 2026 06:58:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796569114; x=1797173914; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GHRxitgvd8HcGQR/ouIePPmxzSay10h8JHwS/E6Vb00=;
        b=E5ksiuZmN6AUiL9w0ZOJa8EyRjgcqwBLtpjBxHohfQcQxqLhr4/XoV0gIb39LJEOnn
         7rruDcpXU77XflHSnyA365cefEmHrC/DCZ96E4cdnzzcx4994adyPxHG/jFlBZ9nKzfx
         KVHGpYYtdEMsmW2+l1Npf7eseowkNOZP6TfUZone/Upcy0WJyOrEvHQrGzRweJOmjgg1
         IzV8F2af+4jfws0A4aLQ6l+AVYQ/HSlYzvtsPxAl3opic6/Og6DIqhRHvPow2Uazbmie
         8DMPWQCo5TKOTxIRxm47vS0mz1NXEHDmpdos8yBiTZgYIQquYGGwa6zY6PwopFrboFgU
         nPtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796569114; x=1797173914;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GHRxitgvd8HcGQR/ouIePPmxzSay10h8JHwS/E6Vb00=;
        b=oFlECpNfAX+/ZZa4Ge+baLhPSpirWbPA8HLCJgNAas3xce4z0tk6qxMB72k4+ReVpw
         u4ydko6bNxemNor4GEoU/Rwh48HYyHHHkfblUwFeUiCeDmsxLRJANTltTaT7ejjRx9Ka
         E7zhtlNPbti1g33OQ/Td7aOBRwTgHhp4G+fWQI9BPJPoEgNC1Y3a/5mvdsyvxvKeiJ9D
         WdegXQWcY3ONhLhnxIVL48kZqbWfE4oPmO8je+/+QA57sctXgIQxl4a/hhlVgvlFBhpH
         OVze9hNh/stUqZnv/xlJ7TDnmCdPmXshi0MJKUqh0l2wsHfpxsFgq1L2SHVS94odj+QN
         7Q8Q==
X-Gm-Message-State: APuU4Z/3/IZeiKDdaHZNlqL4C+TWVtiFeqK8Pg4oXtsLMnDvFMKRkso/
	ZxhAkSDQx6/0L/DNO/BXfjGO0EOfreu3YK2SCdDEC8EsY4YS7B4aIboW
X-Gm-Gg: AZFdTZe7EgRBEkfhJOtIT6+DTfR4WbF7/W2YCmDEEeioBUMQIBiG3m+rTUi1sGCplvX
	cHL5u2aTWvTtgtobDd7KGQn5dBeJaxzPKta/QupLgZC+U5Wcg/1B0b89o8nfnXYj9aaU9W56KW0
	OEn2fJ399D5wYnmk3UhO3Lmn0/kDusBpcnT/P5IU8crJmZo2KcLqRdalj2zQYn4GMzlvfGm0g7q
	+ABDE+TOsnivy+FGkg5XS5qC2NE+2it562mO0zXTQgJ4DxuuzNTcGWIiCgPqhw3V7W+dXynO2j6
	jwYRnzbAEMVBH+px2fnU5iJKOcz1e8qpExX4uF7O/s551B3dJ3CExTelcMVAagII+jadXGgrRgf
	vLbPJ5EaLWtxXwR5vTNOaX6yetRGFEBqGO7zsfSsJYYxMJWB3WHYqdGCHH7RRqEm+xidK7nWPBH
	vqH8AChD+i2J5ujYHt1DuCSbFmiG7+NYz4QI3WKcma1GbB5zW5eUTJudlM4Wp3YW9v+6riK6Lkx
	3lvIIDKE1Uub+1J/FMYGLHrakDGiwySVwTfhv9w2yt+CIRHDScoMnP+387PBQsq8VteCMJeVVLK
	UEu+pWlGs7+X3xd2V/Y4D3v0egz1rz7ROArdU9T7idc=
X-Received: by 2002:a05:600c:1d15:b0:4bb:a60e:a316 with SMTP id 5b1f17b1804b1-4bbeb8cf8c3mr168178335e9.12.1796569113979;
        Sun, 06 Dec 2026 06:58:33 -0800 (PST)
Received: from fedora.jkuat.ac.ke ([41.204.187.5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792besm302915015e9.4.2026.12.06.06.58.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 06:58:33 -0800 (PST)
From: Bramuel Barack <bramwelbarack89@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bramuel Barack <bramwelbarack89@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	sparclinux@vger.kernel.org
Subject: [PATCH 8/8] serial: sunzilog: remove unused linux/circ_buf.h include
Date: Sun,  6 Dec 2026 17:57:45 +0300
Message-ID: <20261206145751.25751-9-bramwelbarack89@gmail.com>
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
 drivers/tty/serial/sunzilog.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/tty/serial/sunzilog.c b/drivers/tty/serial/sunzilog.c
index 0551c24c06f5..8807b2864f41 100644
--- a/drivers/tty/serial/sunzilog.c
+++ b/drivers/tty/serial/sunzilog.c
@@ -24,7 +24,6 @@
 #include <linux/ptrace.h>
 #include <linux/ioport.h>
 #include <linux/slab.h>
-#include <linux/circ_buf.h>
 #include <linux/serial.h>
 #include <linux/sysrq.h>
 #include <linux/console.h>
-- 
2.56.1

