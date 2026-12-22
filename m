Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797901933;
	b=AcumPl9LaA61Ck7YN32wio746HrStwZyy75bKH4nZkSegps7LHmd5A/HF5kd33czLOgl
	 gGglp+DTtCX6BPPPp17SVqg0feuiTwsoly6psZrAS+3wqUHOZYxaEeSrHYJjnCQtMo+Yi
	 EXIsXejlkMHKmo01iumjno1Cues8MzfSVS5V+jTkm6RFxPyfPimx99pWL/dyoi5NDeFRE
	 P+iIwoocBCbtXtSlpUkykC0dops4p0x1teRWEfoBnzmTcs81CoH6s0dwIs02WuCAaWY+X
	 NuEdoIVcQigUoHfVRSq69PJLqzGqFsaPUklobJ+uau+4DVOL4+2r/KuSgK9OE/J37yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797901933;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dti3xPxWTVc0o3wZTWn4A9s7Z2ZY2MLPw9SemGGGP8w=;
	b=SoyoEgfmT1fI7DaAYR8nw4sq2gcqvSk8PJhPWwQbkEEsNXnbMsyaaQVUDuxdAeI0vIzZ
	 uX1KGu+jLixwHqinrtQSE6vElsg6VafGx/s3a3SWZOejo+bL0SnsmITXqnnmg62BIh9Xj
	 V4OdU8FTR9zldjN8aQlvmI2DHp0K9wbh5inPObou81R72UamX9AFSCpuItQqewItuci8a
	 f9eFhSQPZvvZ6RJ+LXzeARiSklvkcbTbVDQOMZNlHwUmBfhYtH/UnpZ8lLBDvK0p+lWIe
	 UjKQCNnptCRBDvQ50i5Szxh4DRC13u20/NvLtGx4ciFlhimklKlRKTVas/EhoRZwz0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XBCV07Jl;
	arc=none smtp.remote-ip=209.85.160.42
Received: from mail-oa1-f42.google.com (mail-oa1-f42.google.com [209.85.160.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA1AC606A333
	for <linux-serial@vger.kernel.org>; Tue, 22 Dec 2026 01:12:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA1AC606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XBCV07Jl
Received: by mail-oa1-f42.google.com with SMTP id 586e51a60fabf-5135e1fcd25so177051fac.3
        for <linux-serial@vger.kernel.org>; Mon, 21 Dec 2026 17:12:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797901932; x=1798506732; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dti3xPxWTVc0o3wZTWn4A9s7Z2ZY2MLPw9SemGGGP8w=;
        b=XBCV07Jl7/LuO/nOUxt1uAGTaY0UdmjYKlPtnT/LPpkMdW9huNSCmc73p4arTaeF7w
         x6aX1QPtKVMDU1o9VxnYggaxSCTm/gJfwFLKvARlIdzhIeEjUVvYiuDFJyvKzB0qhPTm
         dF49E6dFSU8+Oy5qmdaVwuPGY7xHb28DSTXtvvGasSdBINyCJByAQw76WVcqhDjEh0x5
         rU3dwHH1/9QOeCn1xFBvcE9yVA68YTLFOdmirpqFS6iuNEI+BwAIjst78OkydpJZXBFR
         pEHfx74EYgClnnl4X5g+WvdwEcIzrv7ee1mYE26pZQHlRQWy3TFaIscGV0rThBkZJ0HK
         4h3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797901932; x=1798506732;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dti3xPxWTVc0o3wZTWn4A9s7Z2ZY2MLPw9SemGGGP8w=;
        b=RIZft5EV8jFf5fN4pKGL0JdWOTHvh+hc1HOHk3sxnbkRiH4K3T/9Lhy6eJgTKsuXkz
         WYiGZlj9GvKJ0YdoD79x4BVH2ZcZw3EqR3BhliGXBEoG0AuBjLofhX3UVBRmAYpGKWKK
         /M23dTJS/Fw7+HmQJxPdsITdIViHhUCplMeSAOEsS3N5yRle20qrKeI60cJklrSAz2yK
         Ki0HBPAy3Py7E+QB1BjvEt4+oKCDp4orRTYv8wg9hz9nLoTFw3AjDzm0St2UJwlgpwXO
         gGkhd2bnMsBgk+Mfv+e3izmyTEmtMztQZVuP2sJlLxRRs01UMTryCI61Zo/is18GQ5qA
         ngDg==
X-Forwarded-Encrypted: i=1; AL+hErFVdhsrsFBt/PrcPOIKP5TRn7RccFuziTDdzQLzk5106zz2Jpn5zX7id0xzeNbQ7cLqPWCDNBtCtW/GuQY=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5YeZVCbNMvWx1MkQqBIieFAiHrnfVbWLiUya6uly0W8V27wVd
	2ykLjvfpKlOTDyH/3mmOHaneBzcDDrg/rEWr9frjMiz/o/V5YIUXD4SN
X-Gm-Gg: AZFdTZfQ4YUVz0PlFo7A+1BHrfEVF78nyTzkjCopVzKHkIHReLCuk32nD0vfh22wN6z
	u3Va7x4JCdZsf8BhLD4DqO7wOlGjnW8LWoHhswv6F8dz3LKR2wvqOcxurjxyzg/+SNIECo4zUwE
	SuvzwcJWh2D0hFCiwxapBgCeANpkWNvTbPiLzZLq4L52X5Mjb8wHe7VykGKxJFy+jBe4mQ04rhk
	iuzKHxIw/CJ3Rw4GoD9gJJ+YmpjN5VQiTuxVkZakI+W+FSBNFkGpgeAryxgmCefxHly6C6HjBRq
	H3PWni0m+z3hkS+857+T8IUzGoGrW/NjVhSeDbVSA0Jzor2xBQQQ1AKriuhDNzoNAg/q2cBIBtU
	zhQ7spPYSbmfw4dttd/DZMc5/7U3RIn4ODsTWt10moqVC9BYXx++zt/p5dwdZoyb34bgVs66XEg
	AyMRisSr1RSQ+8UCqUpyxSkBpXOcSVqEI9zxDsuYaAjjNgj7Oy4M7xdzfDUize3AKz0CzfcA374
	DCAkdsW85uPgMcqVuVJkps4bIiLOUXvw5iOKI9vnL1yHdytP9YansHjXp0L07Pqcvr1qG7Y/Dap
	R4SMiqK7XRCcLmzj24Urd6LOALqaI9aikTCbSThgGjf75mIykMmx5efwcZAi+Rc1tKBVKPM/qd7
	4YiEeCip3Yg+O8n3M8yREEJTuBi+K/G9zTLipHH1STXyw4JDbZjizm6ehucPG0fYvLieRWc/f/r
	cc3PjuydCTKNA7
X-Received: by 2002:a05:6808:1305:b0:582:e503:915b with SMTP id 5614622812f47-589a3ea2974mr420837b6e.55.1797901931696;
        Mon, 21 Dec 2026 17:12:11 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-587ffecfdc8sm2539684b6e.16.2026.12.21.17.12.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 17:12:11 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Juergen Gross <jgross@suse.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: Stefano Stabellini <sstabellini@kernel.org>,
	Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>,
	xen-devel@lists.xenproject.org,
	linux-serial@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH] hvc/xen: End foreign access to the ring page on disconnect
Date: Tue, 22 Dec 2026 01:10:34 +0000
Message-ID: <20261222011206.1115572-2-oss.patchbox@gmail.com>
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

xencons_disconnect_backend() puts the ring grant reference back on the
free list with gnttab_free_grant_references() but never revokes it. The
backend keeps access to the page after xencons_free() frees it, and a
sysfs unbind frees the page while the backend still has it mapped.

Use gnttab_end_foreign_access(), which revokes the grant and, if the
backend still maps the page, keeps a page reference until it unmaps.

Fixes: 02e19f9c7cac ("hvc_xen: implement multiconsole support")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
An LLM helped write and run the reproduction test.

Tested on mainline f0457033b41d (x86_64, KASAN), HVM guest under
QEMU's KVM Xen emulation with a second xen-console. A test-only QEMU
change maps the old ring grant again 2 s after the frontend closes and,
if that works, writes a marker into the page. The guest unbinds
console-1 via sysfs, then allocates memory. Without the patch, 3/3 runs
crash once the freed page is reused (R13 is "XENCONS-", the marker):
    Oops: general protection fault, probably for non-canonical address 0xdffffc0000000005: 0000 [#1] SMP KASAN PTI
    KASAN: null-ptr-deref in range [0x0000000000000028-0x000000000000002f]
    RIP: 0010:free_percpu+0x42a/0x870
    R13: 2d534e4f434e4558 R14: ffff88802fe39000 R15: ffff8880311da5c0
With the patch, 3/3 runs: the grant can no longer be mapped, no
reports. make W=1 drivers/tty/hvc/hvc_xen.o: no new warnings.

 drivers/tty/hvc/hvc_xen.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/tty/hvc/hvc_xen.c b/drivers/tty/hvc/hvc_xen.c
index c407592442cd..06494274a083 100644
--- a/drivers/tty/hvc/hvc_xen.c
+++ b/drivers/tty/hvc/hvc_xen.c
@@ -410,7 +410,7 @@ static void xencons_disconnect_backend(struct xencons_info *info)
 		xenbus_free_evtchn(info->xbdev, info->evtchn);
 	info->evtchn = 0;
 	if (info->gntref > 0)
-		gnttab_free_grant_references(info->gntref);
+		gnttab_end_foreign_access(info->gntref, NULL);
 	info->gntref = 0;
 }
 

base-commit: f0457033b41dc8e59db6532666f1f9024c1b4418
-- 
2.56.1

