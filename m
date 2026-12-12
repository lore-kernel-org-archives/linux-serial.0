Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797114621;
	b=ePK1pCOiyl1ZCIoutMGhyhKnVHynE/S0J/gq5uegRJi21j1Q/PsxISUE9fWeZwUT+EFU
	 8wsWU+r4OUWj4rR5trtF3tvlIcXPN6/aol+KIQ2Vyty7TxlPK+Qv0auGtfrR/7ewNXlir
	 t3MdGZB32yGZ+U1cLBdIh3pqzOZc49kW49RUfcG0blEM0D/BuRqB8C5l3axVqKIJctHyK
	 wobELd25w1phNf3gScLBSqUZ/3jNrGfODvcbT9wGPkjBsDxm8cOyrqk0aUNJT3XwCJ9dm
	 06VvKj6H7lxM7ZWcYANBbfwKitrZfJmulvqNi2uo6TN3khyD/x3PJXYr4Qf3CpXW1Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797114621;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZeGptbkZt0W2ffdI5N+ZeqqPUUtpqNu4LdxFA3mG7Aw=;
	b=hha0E68vQI2nWOlwSFLIlWQRyDwTPDZyU++wkFg26HwFf6AXclTI18vbfSkK1EQeLHzO
	 KZ6fDiYsE1Kr1706NG/gi5Q5LaeMTOqYSQalTYwplkO4Mfo+Uh0d/lDxK/Zo3O9HdsHyV
	 txsHyyVQSj9EzQFP7javbfN3Eg9v4gNz6aXCu4/K4H4BN+Lflj+SEWhWuTYbR0SLxZSUk
	 aGhbnGVCDI+tSFO1T5dLajobt+K/Cztd7INoT9Xd7aAqcB82Mr6M9csNCwJ4QrkNRKsLK
	 zxgamBZSbtSO/333DGonWzpJFryZ2UkNdBrwHRUHPhFU0rafX1f88erJjfhDSnx1KnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="GClRmu/V";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AA6C606A336
	for <linux-serial@vger.kernel.org>; Sat, 12 Dec 2026 22:30:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GClRmu/V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DCF51F00936;
	Sat, 12 Dec 2026 22:30:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797114620;
	bh=ZeGptbkZt0W2ffdI5N+ZeqqPUUtpqNu4LdxFA3mG7Aw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GClRmu/VBg0hGpjqtusaXBS31tGaivohCD4N/Y9S4h3dmZOQAsypD7AAHVnMqWYMM
	 VtWKnJ19YYSpv4eORKpsN/s7GuM0IFoH6uZODm3n7D+OhhrbfRpyYfeTjRulUufYv1
	 c+rlW9thIpgBCIjlLjCvCTJUH/3qsK53xPhsV5F9hQK/wjMzI2wJDuYG07j5CAC0mG
	 nEfux6tUzO7u1jo+NZEzQDld1xiFkTMIi20DHOwU4oqxqv3omAk27Psy7PA3L3DQ7K
	 uEI3Ci7NnHdeMf5s4Tbdo9rBpvDuYy/3fLqlIZ7gDfpGYfMiIX5YVGBQ5TqHkHMH8L
	 Fpv4bdQOCgC3w==
Message-ID: <sashiko-outbox-266091@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 00/16] HID: ft260: add UART and GPIO support, plus
 I2C fixes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michael Zaidman" <michael.zaidman@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261212220222.26874-1-michael.zaidman@gmail.com>
References: <20261212220222.26874-1-michael.zaidman@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 12 Dec 2026 22:30:20 +0000

Sashiko has finished reviewing this 16-patch series:

- Patches 6, 10, 14, and 16: no issues found.
- Patch 1 ("HID: ft260: add serial driver"): 3 potential issues (2
  Medium, 1 Low)
- Patch 2 ("HID: ft260: uart: fix serial driver"): 7 potential issues (1
  High, 5 Medium, 1 Low)
- Patch 3 ("HID: ft260: add GPIO support"): 5 potential issues (2
  Medium, 3 Low)
- Patch 4 ("HID: ft260: i2c: reduce driver module loading time"): 2
  potential issues (1 High, 1 Medium)
- Patch 5 ("HID: ft260: fix sysfs store failure notice for big n..."): 1
  potential issue (1 Low)
- Patch 7 ("HID: ft260: uart: enable flow control"): 6 potential issues
  (1 High, 2 Medium, 3 Low)
- Patch 8 ("HID: ft260: uart: add modem pins control via ioctl"): 4
  potential issues (1 High, 1 Medium, 2 Low)
- Patch 9 ("HID: ft260: group sysfs attrs per HID interface"): 2
  potential issues (1 High, 1 Medium)
- Patch 11 ("HID: ft260: workaround for TN_189 errata endpoint ST..."):
  9 potential issues (6 Medium, 3 Low)
- Patch 12 ("HID: ft260: i2c: abort in-flight transfers with STOP..."):
  2 potential issues (1 Medium, 1 Low)
- Patch 13 ("HID: ft260: i2c: reject an I2C clock outside the sup..."):
  1 potential issue (1 Low)
- Patch 15 ("HID: ft260: i2c: recover a bus held by a slave"): 4
  potential issues (3 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 1-5, 7-9,
11-13, and 15.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212220222.2687=
4-1-michael.zaidman@gmail.com
