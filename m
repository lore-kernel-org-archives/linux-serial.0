Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847830;
	b=VQ8ztOPKk6xiMJX69l3UoT05wH43zKUg4PMCsRjs4fvuMXKboNTnYocZKmDN+S0JBvjS
	 ygv2cl1Ce9FN7aMNFQxVwJ8KxojtH1oo6Id5zQdPoLCJWbcqPSr8rUZS/UW8dRG2VxBPP
	 C5kok/Zs4BnRMZsYCCqweQxl0PkjH66hDokIlEXUwOTQ84jnnH5L+PAL4jI5XbFcaepUL
	 aK1Yl8uND1cTlOpHJi/ylD6bAwO3sYLIiK6fzemnf9RQparLlZB2idThsPS5gm4C2HNVk
	 TXaLuCeD5Z2vajNzbnIL1LZTFOAO6gJkiUEuZDDkIOrKMxlURZUNx/EGsF3Lp7Jl0nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847830;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=7SxrenVhd7rHHQ6B4Y3YEcL3oSPl/D7u2PmJcSYystA=;
	b=umt2KoE0ou4iY/r/mTV8Xx+jewJhItF3gdvSMBQBbK33BwkK57rAzwXTEh2Dciohv5n6
	 QiN9OhnWTqWSu7i8aij0PP25za4gXgLsHrUSvl30BJjfRgRhYMfckX9Sbldu1DHfAyVYh
	 HwlgsddkSPbng+G8TL45RAghiyQLc1JnbcBSDRVDrwRCCHQ58qRsZXb4xeEfXMswBwtPi
	 ptYr8n0lFO+1HwJ3Yz77SA+T7wEZ81r+FRFYTHXNWL311hBTxCGKgPhsuMADeKTFSj8YB
	 MbPNQKFvIyRMcAJa+SOnFxXUxCMeBAGa/ot12If1MLAZ+wDoYpM6rUWtT1jf/j+PhCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=hMvo4rFG;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D089606A33B;
	Mon, 21 Dec 2026 10:10:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D089606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=hMvo4rFG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=7S
	xrenVhd7rHHQ6B4Y3YEcL3oSPl/D7u2PmJcSYystA=; b=hMvo4rFGA213coy1lV
	Cc7zs1G728ECWQvM4J6nyPDq2BUgzlupMxNxsBIYf+6zAx5B5C7mblcBYBB7AEZH
	/A4tXlDrFzhc5IdfHdwOf1mYmDmQ0BQjo/EDtCqsBGG1QM9ve1+KEX07v9hj9sv9
	bpIsPuUms2EkZiSzhJpFQIBy4=
Received: from atx2 (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wAX9xLJ+ihrtmIKQQ--.29301S2;
	Mon, 21 Dec 2026 18:09:24 +0800 (CST)
From: Xionggui Chen <evers_chen@163.com>
To: jason.wessel@windriver.com,
	danielt@kernel.org,
	corbet@lwn.net
Cc: daniel@riscstar.com,
	gregkh@linuxfoundation.org,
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
Subject: [PATCH v3] kgdb: Warn against sharing the console UART with nokgdbroundup
Date: Mon, 21 Dec 2026 18:09:13 +0800
Message-ID: <20261221100913.10712-1-evers_chen@163.com>
X-Mailer: git-send-email 2.53.0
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
X-CM-TRANSID:_____wAX9xLJ+ihrtmIKQQ--.29301S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Ww4DKr13Ar15Kr1DXw1xAFb_yoW8Aw15p3
	4DKr109FZ2qF98J34vy3W7WryUt34kKF47Kry8Z34fJan0gw1Fgw4Sq34YqF1UWrWxta4Y
	qrs0yF4F9FyjyaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pidWrAUUUUU=
X-CM-SenderInfo: xhyh22pbfkv0i6rwjhhfrp/xtbC7BXY4mso+tVMlAAA33

From: Xionggui Chen <chenxionggui@lanxincomputing.com>

With nokgdbroundup, other CPUs continue to run and may interfere
with the debugger. In particular, sharing a serial port between
kgdboc and the system console can make debugger communication
unreliable.

On a four-CPU RISC-V QEMU guest with roundup disabled, GDB failed
to connect in seven of eight boots when the UART interrupt and KGDB
ran on different CPUs. With roundup enabled, all eight attempts
succeeded.

Extend the existing warning to highlight this limitation.

Link: https://lore.kernel.org/r/20261216120825.1396323-1-evers_chen@163.com
Signed-off-by: Xionggui Chen <chenxionggui@lanxincomputing.com>
---
Changes in v3:
- Integrate the serial port warning into the existing paragraph
  and omit the specific failure mechanism, as suggested by
  Daniel Thompson.

Changes in v2:
- Move the warning from the kgdboc documentation to the existing
  nokgdbroundup comment, as suggested by Doug Anderson.

 kernel/debug/debug_core.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/kernel/debug/debug_core.c b/kernel/debug/debug_core.c
--- a/kernel/debug/debug_core.c
+++ b/kernel/debug/debug_core.c
@@ -131,8 +131,10 @@
  * If you are debugging a problem where roundup (the collection of
  * all other CPUs) is a problem [this should be extremely rare],
  * then use the nokgdbroundup option to avoid roundup. In that case
- * the other CPUs might interfere with your debugging context, so
- * use this with care:
+ * the other CPUs might interfere with your debugging context.
+ * In particular, sharing a serial port between kgdboc and the
+ * system console will almost certainly be unreliable or broken.
+ * Use this with care:
  */
 static int kgdb_do_roundup = 1;
 

