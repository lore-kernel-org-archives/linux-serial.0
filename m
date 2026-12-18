Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797560666;
	b=gfUrspESjHCAi7kmMTrRBEEuU9xg93eZfaBynIvenw+YUn2+qs5PZbbKj5HvIZ5yH4al
	 vhA8JtqXfbfpu956D18FnSx4HHQT4U1vxg4g+YHZRY9ZTW4IXOGxea80Zr8BoNcl4QBs/
	 EdbUFYTuY0FIA5mHs1W7g1ohxotWIq38i4ql7AG+t1eu2uQBPSjVzyYj465UnHO8NqtuZ
	 DpBb7slC3VE1CQCE4PQDCjQjxCH5UEjGDuq/erO9GbxIAp9JIrmyubvZxBFz4/8+8Vqft
	 tnmsNOPPQV+t180IqqLfcXMAr1g06RIstCR2UTRvBNom5+OdcUFq2x5nHe7c4HOHpLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797560666;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=zkF1VVNJ3BmRh/ujU/tisLu36a3r2HFrQu2wMATjlow=;
	b=mxMV7eKXZkR9TCav9E/GdEm7Q4IfIuCGX1Xues1WnG70npsxQIUfWkMvy/VW80y+v/vf
	 8d6KOZtJHSipTuy2e68jviwMELdfpeshm7JsuY8GUOZoi53RL+pFLNzam7e2ZlndgIKJq
	 Nf93o7ma1XVUfz0g24+jwI68F5O7L3W2jSUH5YMb9mITzFfQd8jdKC8y9Ua6N4nC5p8iG
	 35q4kGth1sczLcjRTr67QWsVXEgoZEDDd6Cr8xI7VMcRKmBHGlCF+n0vhD1r5OUhnKe5P
	 /UpSBdoXSWzJM4ZhB0r8E46sApsoBv2EahpHgXWU8HBS6+bCYTIXjajaMgOOK4xeE1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=p5AtjvSf;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93F51606A680;
	Fri, 18 Dec 2026 02:24:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93F51606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=p5AtjvSf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=zk
	F1VVNJ3BmRh/ujU/tisLu36a3r2HFrQu2wMATjlow=; b=p5AtjvSfbh9bbnAuJY
	v4QzAs/YO/zsWJTrGx/DYJngh/zfsZVg7knRJ3f+ZsGdAql0zVDC4geUI7KPAZ+E
	UaBWBHiUMS8iQNr7j36T5ZYibZ5UjIvm1ftjxH+NVo+KG/ZPTar/90RB50u4RBCs
	/iOIZunNc84HHGk3tn235+180=
Received: from atx2 (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgB3ppsJmSRrLTm8MQ--.61708S2;
	Fri, 18 Dec 2026 10:23:25 +0800 (CST)
From: Xionggui Chen <evers_chen@163.com>
To: jason.wessel@windriver.com,
	danielt@kernel.org,
	corbet@lwn.net
Cc: gregkh@linuxfoundation.org,
	jirislaby@kernel.org,
	dianders@chromium.org,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	kgdb-bugreport@lists.sourceforge.net,
	linux-serial@vger.kernel.org,
	linux-doc@vger.kernel.org,
	workflows@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	evers_chen@163.com,
	Xionggui Chen <chenxionggui@lanxincomputing.com>
Subject: [PATCH v2] kgdb: Warn against sharing the console UART with nokgdbroundup
Date: Fri, 18 Dec 2026 10:23:01 +0800
Message-ID: <20261218022301.31414-1-evers_chen@163.com>
In-Reply-To: <20261217073956.16265-1-evers_chen@163.com>
References: <20261217073956.16265-1-evers_chen@163.com>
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
X-CM-TRANSID:QCgvCgB3ppsJmSRrLTm8MQ--.61708S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Aw1kXr1fAw43WryDGw17Wrg_yoW8WFyUp3
	9rKry0vFZxZFn8Xwn7JF17WryUJ398GF42gFyDA34xJFZ0qw1Fgw1Sq34Yqr1jqrWxta4a
	qr15Ar4F9FyqyrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pieMNUUUUUU=
X-CM-SenderInfo: xhyh22pbfkv0i6rwjhhfrp/xtbC6x5RW2skmR5bYwAA3P

From: Xionggui Chen <chenxionggui@lanxincomputing.com>

When debugging CPU roundup problems with nokgdbroundup, other CPUs
continue to run while kgdboc polls the UART. If kgdboc shares the
port with the system console, a UART interrupt handler on another
CPU can consume incoming GDB packets before kgdboc reads them.

On a four-CPU RISC-V QEMU guest with roundup disabled, GDB failed
to connect in seven of eight boots when the UART interrupt and KGDB
ran on different CPUs. With roundup enabled, all eight attempts
succeeded.

Expand the existing warning next to kgdb_do_roundup to mention
this failure mode.

Link: https://lore.kernel.org/r/20261216120825.1396323-1-evers_chen@163.com
Signed-off-by: Xionggui Chen <chenxionggui@lanxincomputing.com>
---
Changes in v2:
- Move the warning from the kgdboc documentation to the existing
  nokgdbroundup comment, as suggested by Doug Anderson.

 kernel/debug/debug_core.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/kernel/debug/debug_core.c b/kernel/debug/debug_core.c
--- a/kernel/debug/debug_core.c
+++ b/kernel/debug/debug_core.c
@@ -132,7 +132,11 @@
  * all other CPUs) is a problem [this should be extremely rare],
  * then use the nokgdbroundup option to avoid roundup. In that case
  * the other CPUs might interfere with your debugging context, so
- * use this with care:
+ * use this with care.
+ *
+ * With nokgdbroundup, avoid sharing a serial port between kgdboc
+ * and the system console. Another CPU may handle receive interrupts
+ * and consume characters intended for kgdboc.
  */
 static int kgdb_do_roundup = 1;
 

