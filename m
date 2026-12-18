Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797609823;
	b=BIsJysLCGPoeyO2+mgsk6ZIgHiVdzln/WfJH7F04Y3dAn+e8ugDmnMKpJd2bZ2TWPdA3
	 YAzK3dWY1b+0glwiYIRPhRzwcX1NctXBsoZ8XPSUgBNQ1zxvZVYJLgSR2UvUcXRQUJKvY
	 CtUQr2pl9hqSm9Npwj/abNUzlSft4FmVyo5oyTjWUEOXVXlP/LNTnLnp1icW+7Aw/BARK
	 idt029WRzZIrqId3ofGgqtjFpyzWuEtSZ09dB/khLwKAjLr4mvJ+Xzip1VxYrhbI3hxzX
	 u+k0fb8e9PG93tnvPuVbiE2XK+M1RvWN+q58v5s7CTlx75EaMc2JW7Gq9eLytBQdpMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609823;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ya46c1oB8waPgVcaJ11nIKeSFghDyXn3RYig3gGrAWk=;
	b=sJ/GqGf2dO9rzpHV1j2Yg6e80Y5E314bEH4GhTLL/8snFW228gt8qTvo+0Zvo49j7CyJ
	 qXyd6VamRvCcbFRsT2Iu4el/YjdrJNI7MPlN5dUn7HEZC+v5cYmhcL/C2NwvKTBvm201P
	 dFG3c23FQuBLaZczaVRnzeg43uLSTozmwRH0dhQhFsz5KUfXh8VaMZv60U23OCnifZogA
	 8KtzOTaEx1SHlJcYTPhKdqDOqwWaT/eUo+qf4AVLsH6PLsTUdhZGCkcwTyaWazOzRnduS
	 fiKhKtKIVL5njQle4iM7qMePP/SY0ZAa7YgJsDIl4zvWr8+FSWPSMpm4wGpeVnko4Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uWWvxnqv;
	arc=none smtp.remote-ip=74.125.227.203
Received: from mail-pi2-f11.google.com (mail-pi2-f11.google.com [74.125.227.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F9BA606A684
	for <linux-serial@vger.kernel.org>; Fri, 18 Dec 2026 16:03:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F9BA606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uWWvxnqv
Received: by mail-pi2-f11.google.com with SMTP id 41be03b00d2f7-ce17beaecd3so627209a12.1
        for <linux-serial@vger.kernel.org>; Fri, 18 Dec 2026 08:03:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797609822; x=1798214622; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ya46c1oB8waPgVcaJ11nIKeSFghDyXn3RYig3gGrAWk=;
        b=uWWvxnqvTozXwZB0vCT7u2EamlwDJDGLjAeXPZ3/JZ6ojHY0LAauoxiqY6lCQbH5R7
         FNXnNiLzejbQO7VlGPCGdBnEMTjOzaVzFOCduOXv6BWsSN4BX1lQe0BeH4Ue79IDIQ9V
         VxFMh7mWSYFRLkVwziRyY2rC7N/T1QaPGqys7qqzyeXz/0itdcF1SECCf+6Ej/mnx6tt
         xgQc51lHdyW/0It7Whx+vNOOW1x/EzlyshbF3e0CmajSEmfMt8I5NNUvfU/b5UVkrQan
         Z3nEvf6RkVYhHmBNDOsL7oG7LokOqM2DrkbTdsuADAYZPbn4IN54XL5+wCXqAPBjGzGB
         FbaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797609822; x=1798214622;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ya46c1oB8waPgVcaJ11nIKeSFghDyXn3RYig3gGrAWk=;
        b=iAQczR0L/UsgmjnVNE8AUnEc9MBpH7JpgJJ2HD3m2JiArHG45rDHjuRuHuD6429+Gk
         3KPiiIWRrAKnwe+Cv50YahEaD4sjWODgdJK9xWj3UJ+FMIlHGsKrAKird0u2UaweGo8R
         0tRyoV35hRgzsub6LlgCEDF8KCSOj8kXZhooTViDYTZ2OXjl+GubAPkPqBxbDhwLxquQ
         BY+HCXH/dSq6gYgptBJCb0HtYcOuHNU0R01gNfzATIpP/mAqNZRsp9U1SNTqL+N9c8U5
         CJAhpUG+iY/hBb1hC7ky+dVjwH4aZyHT1A3q56PYyDE1xzecGVBWcR4B55Tvfd+8phYz
         HqeA==
X-Forwarded-Encrypted: i=1; AL+hErE7Lb4Xuvsj6AoiiueG8wKoW4R7HZGoCEFST5qJhpSJk46sW62TWtFN7C22o7UQU+U4ewXz3iwfc1iitrE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmvnEeUEsi7L2fbxDCmzOIfdH21Fx466z+jhDKp4/tYx1lUBqV
	wd25G4vJ05MWP5LHpe/r4phwzui0lEQ+NRtk/sj0wPaA9eZPl49JUSqF
X-Gm-Gg: AZFdTZfjmHOPte+4SxzOzmQD2cnWsalLQ6re/mK1cMX8lax43o9y52lzRCYh9EJ36/s
	iKnDEssqyFCCDkZj2Edrb/X69/pWO12dsg8o9s67CPWzBH5r9oiATNxEFiBNBPpxQhmqJ1AYT03
	I9mByRM/KJuG8oWw2tcTFBx0tBSyjD8LkVMt6uW9o356bY4Xx47EL8z3s4higdMIykOmr9QBK4G
	vVnfYj65EHeNNLFtgGAmnzJgzdrJpvtzZuF+wC2yHnir65sLrodEl7TF4LmtcRe2fi9NQumZofX
	T+1luRhDebKO6RQelh+ZmXM129JAXr0BoWg3FRqWGX0Gy6Vd+Yn6t4rLcJiq4A/Sw28cBpP9uFN
	9m623WrLMST3PeVGeXgKJqeiHDGVCl+8Ud1sNXpqz2bTfSoNP76+a9gd6ADyKQ6goMrxIwcFLKI
	POLOTplV8CI33DJoAD+uNSjxV0YN6v5UH2XZkbLVoEZOU3VtXC02W9UPpyBFYRrIILbdQOOxlgo
	qS8GcXrw73sYLJd7LnubdPH0znLbRSqvBoEN+nug7J4O6FVt5kLxuZt49NVLK1/07LO9OIiGfIN
	qVG/q2/oPx7U5Kb3+Cv7+KJnfYLH4NHyPLwJhMzt8rrwbgJc4rLgjIU/YS0=
X-Received: by 2002:a05:6a00:94fb:b0:8e2:37a3:6bcc with SMTP id d2e1a72fcca58-8f210f00aadmr5132939b3a.53.1797609821714;
        Fri, 18 Dec 2026 08:03:41 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f23ae86f76sm1268046b3a.57.2026.12.18.08.03.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:03:41 -0800 (PST)
From: l1za0.sec@gmail.com
To: davem@davemloft.net,
	gregkh@linuxfoundation.org,
	jirislaby@kernel.org
Cc: yiyang13@huawei.com,
	sparclinux@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] tty: vcc: release machine description on allocation failure
Date: Sat, 19 Dec 2026 00:03:28 +0800
Message-Id: <20261218160328.3859305-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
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

From: Haocheng Yu <l1za0.sec@gmail.com>

vcc_probe() holds a machine description reference while looking up the
port's domain name. If kstrdup() fails, the error path unregisters the
TTY but never releases that reference. As a result, the old machine
description can remain allocated after an update.

Release the reference before jumping to the cleanup path, as the other
error paths after mdesc_grab() already do.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: d81ffb87aaa7 ("tty: vcc: Add check for kstrdup() in vcc_probe()")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---
 drivers/tty/vcc.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/tty/vcc.c b/drivers/tty/vcc.c
index 9adb533..49c03ae 100644
--- a/drivers/tty/vcc.c
+++ b/drivers/tty/vcc.c
@@ -630,6 +630,7 @@ static int vcc_probe(struct vio_dev *vdev, const struct vio_device_id *id)
 	port->domain = kstrdup(domain, GFP_KERNEL);
 	if (!port->domain) {
 		rv = -ENOMEM;
+		mdesc_release(hp);
 		goto unreg_tty;
 	}
 
base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0
