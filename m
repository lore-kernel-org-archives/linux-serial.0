Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796569111;
	b=WfHLCgujuWdJaqbE1s+rlQcunpSAfbdsNYYO4f7hug31kINA7KDdPbFc3i40a+94iVkN
	 YpqC6RPVhiZqfWK82neis/zcRazxdrQoTteDFhj6STQNK84rR14g8bEpF905xeS6o4iG1
	 ygvifa/3nokJRHmkFT8ThYC9ZQ0xL5lKZjCOwylYaWkVAM9QgpIgSM3l5MVwfqKnMRxjo
	 h4YWGY1IifzETCxJ6dx67pmjRBXMeEsZbQNQ+adgOh4ZhHW0leJqGgPK1X34GJoD5iTjA
	 AYP7OIi8LJBVtfv3EXeFVJLF1JyWlqFoz7taBKhO2RO4+CcTLib8xgTPwQ6buvFN7FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796569111;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qUeNvpMabjBsKO+DQQqqmN+f0SfpLty8etPH7G3seq0=;
	b=KpuVLlT4/ntua3JSk/jj5oboyiEuHnXRVQHTj4MnAVDtmSQnfc5+3D7WXnSBOkm3vA3i
	 UUXsxLmXn2ivBmOY8AixKlKyz6FL4aH7UenEvl/YQcVBO7eRyUqqj45YEDA3Cd8JeyBig
	 CUzv+snBcbnrQHzxvtnoROFsPVK7cppuk67LkWEGobVKu5F5GmGRKlhftzKH71E8Bt85P
	 sfBi9mUxQlQrF+xQBEqvSXQQ2EckXH1Bk2B8rLM19Zv+JY32LPMMXVE+ENWT16ZpqWi3C
	 uBnjxX0dHUgsFYkpVPvlufx8TSioPlK9PZCPdz1up6wZlJb4qZ7e9klLYw1Cbz7K7MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kbdexolm;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90900606A335
	for <linux-serial@vger.kernel.org>; Sun,  6 Dec 2026 14:58:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90900606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kbdexolm
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-49d05d51553so16524545e9.2
        for <linux-serial@vger.kernel.org>; Sun, 06 Dec 2026 06:58:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796569110; x=1797173910; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qUeNvpMabjBsKO+DQQqqmN+f0SfpLty8etPH7G3seq0=;
        b=Kbdexolm1JKOatwCdGxdmUlq7J9fJvpNUHJpxBlYB8YymDvIRZXsQLlFpr32zYyAAO
         LqGYbAGpUpKNZQ/gWbJJTpW7h60NrhbQDeKq9pnyqMO+JUBRXkW+b3b7pPJNA9cPBq75
         YYmAgEFBkzNhM/ckEMgaYt7setJY34uhD1x/9TByZKO26se7kQPoz1sM+KzoqVRAEQQx
         fXudzrPJbYlaqFgFG5dIHA+QqfIotXFhJcdjM2ztMKRYYeW1n3WMkCHqIKbBhotRA3UY
         vPXzUoiTtQg3fcBmegBEpXCt4sODnSWvwoGdxphyGLsj/chbR/f1kDKCfyDMAkOXRLJ4
         jk5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796569110; x=1797173910;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qUeNvpMabjBsKO+DQQqqmN+f0SfpLty8etPH7G3seq0=;
        b=plZFcSpgPHKVDUCm8abgmlNV2cQu4+nsGymLEcX6ACMGHE5v4zVdYsfItiskRd92KU
         PJJsM1FbnCJQjokbWb10ngot/IM/p4mNeRYIXyT1MprZvhjFA3M5fJiwrfWleQmUwdX8
         66khH/xOsjSPrYwqSWTC52gU8gLkM3/zwS7XdtWksewAtPul9Dd4MkBZ9vEzGqnYeTWw
         6OsCBM9kRMF/Sd6WejailmV13DuoVDVaJb/DTPhXIPcBws7I5sukTsHvs2fMXyUj87K2
         bl2KAyS0d4JNSuKymQRqDhGr/Fcc4QqbJtvDw/ss8oKHaxJNfjEGUUGZ9guu85syls+h
         V2LQ==
X-Gm-Message-State: APuU4Z/P7JAurq5vBlJpOV05FFAfUKJ1OpzhU+CFLz3wSaP6buLdbSbx
	wFV+jJDHmcKumSP5HPlVFGlvr6eI9DK4fHuqGIWLaQUfoKvpl3mPtD3h
X-Gm-Gg: AZFdTZfPKylvqVANLHtbM+6S8Rp36IonyTC3QtcZY/ImYn+L5d48Cv5PxaBnImfeAn5
	kO48lBJoEIP50CRF+e++LmNL+ByVLshI4RMMB4jMZlY4lQCbDtRZvdw/Y4jPuaIq4Nq+QycoGK7
	nWVrnjJ8bP5jStuNLpxTH/Mnxh04qoWDr7bG1kgzokndG/pDTGydhzbMDla8j/J/yWzXOi6PTh2
	3MH13zyHxk5t+L9x5V/0c9RSRtIXtZXl/zihYVJLI5cPzu1NkZknqkBkpX/kDSM6y46Ey+SaDUw
	KmTI2iQ83+dgQLVBGH/xHpuAfvb9lWVvBktvwErkeC6AUIYaAdSjKgZt6U6oOJTAzM9VHPXlFV8
	u4VgjE2weM512JukvCSPOrB8Fy2rquMlmx7YJYeH+OkQkQJRrV4CPhxix4S2z/LZkYJi1kE1h+1
	3ak6Nlb3TnG+B2ki5ne0ukOkgFJvPUdsNSkEfeym39LJE+b5bK6gJ7TErvbRZgs1O5mnVil38pj
	0Nak1l1SLP65oYPL5dsRo11oO/kfZjAsDxaxraQUfbTkpFQREgenX3ivb3pvLtF4xNWIz13c5Oe
	cl5k0Aecx4SktoFx6Rpb8yTqRbmiPG8rZRUhpl/YYp8=
X-Received: by 2002:a05:600c:1988:b0:4bb:fb6e:bb1a with SMTP id 5b1f17b1804b1-4bbfb6ebb72mr28558595e9.24.1796569109981;
        Sun, 06 Dec 2026 06:58:29 -0800 (PST)
Received: from fedora.jkuat.ac.ke ([41.204.187.5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792besm302915015e9.4.2026.12.06.06.58.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 06:58:29 -0800 (PST)
From: Bramuel Barack <bramwelbarack89@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bramuel Barack <bramwelbarack89@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	sparclinux@vger.kernel.org
Subject: [PATCH 7/8] serial: sunsu: remove unused linux/circ_buf.h include
Date: Sun,  6 Dec 2026 17:57:44 +0300
Message-ID: <20261206145751.25751-8-bramwelbarack89@gmail.com>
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
 drivers/tty/serial/sunsu.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/tty/serial/sunsu.c b/drivers/tty/serial/sunsu.c
index 33e2b11f9d69..e15f36f01ec9 100644
--- a/drivers/tty/serial/sunsu.c
+++ b/drivers/tty/serial/sunsu.c
@@ -26,7 +26,6 @@
 #include <linux/string.h>
 #include <linux/ptrace.h>
 #include <linux/ioport.h>
-#include <linux/circ_buf.h>
 #include <linux/serial.h>
 #include <linux/sysrq.h>
 #include <linux/console.h>
-- 
2.56.1

