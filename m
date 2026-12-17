Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493295;
	b=hcNjxlbVlsxSJUHf7veWifJLe4wPw6BWfcmXN5kpdme/vRGKEUVePMMVj+7esORg6KCB
	 y9no4TeXZVKRqUV3TR+YA0B9vrxazHLm9rlsjdwRlPreTLlBt4kkyTwt3PvcdrEH9MQkI
	 7Fp+lV73HXnoT08hXx12LPpor/lQQALFh/RLFyHMue+mSXRHG++ruoXuCft/h+eGWsowm
	 VARkXXXfpVp/oTxYp9UskA/0OAXnWW4CZn+q+4C+8KBce316zgJd7LMO+PDD3Nvb5nPYA
	 PyOyVxDF97d1zyBXGalxH4IBTK9vafakXNW1UdiQwl+fMCqjo54rJ9IXWeKVftaOcZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493295;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=PcOhnZFj2jrGj4F0Ct8Y4shcOUcrjNA0e4Q4e+t1RIY=;
	b=OxIvhJCF6FFtQuV92eAIfUqfSY3KKZjAsl7yofObxICuZi47MxNTiq9wFKHB7ltYbI7k
	 eUwKPLElq46MynqyMJmn8Jbookp3i6SzhU4uAcsSQG6Dg6AW+nF//Y//wGu6pi9lgCtmp
	 qNOFDwRbuQhq2uidlxG4lozkPl6IaLPG1IFHzJ/umXIIY/Cc8llZk+XJY3zWOqvtZnt1F
	 rb8YxZd9GuLw9Rvk/rkSDwIQ849JqGZYX+woNA7DsGcBS3WUcflFojGSgaYP0v6JqOymq
	 qOfsCPtzIHpDXTjGwt0MiCj9xCFd7S556NLXPnEqy7wTfXNStX1uU1+RfBsi3L8CTQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="LD9oKC/W";
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7E57606A31D;
	Thu, 17 Dec 2026 07:41:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7E57606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=LD9oKC/W
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Pc
	OhnZFj2jrGj4F0Ct8Y4shcOUcrjNA0e4Q4e+t1RIY=; b=LD9oKC/W7j2SNp2CiZ
	Ks1dBzDl7/ja7M/oqDdjyy6njmU+uKQA3C4jNnzw9hCgRLFRnSjP8LaMxSVfaKJ/
	OW2KrxUciDIewS3xZtVIAogjrpA7tnxrRGL1dnPfua3Ob9kKnbhbguO9RrNP3j8d
	t0TFIhpM6H/Eqq/cpRyCt3EzE=
Received: from atx2 (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD335XSkSNrrbSQPg--.10086S2;
	Thu, 17 Dec 2026 15:40:13 +0800 (CST)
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
Subject: [PATCH] docs: kgdb: Recommend a dedicated port with nokgdbroundup
Date: Thu, 17 Dec 2026 15:39:56 +0800
Message-ID: <20261217073956.16265-1-evers_chen@163.com>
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
X-CM-TRANSID:_____wD335XSkSNrrbSQPg--.10086S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Zr18CF4UXr47XFy8Xr45GFg_yoW8ArW3pa
	yqkr1fK3sxt3WUC3s7Z3W8Jry3ZF95Ga17Kw1qk3WrZ3Z0v34S9r1ftw1aqFW8WrWIyay8
	ZFZ8ZFyj9F17Aw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pir-PUUUUUU=
X-CM-SenderInfo: xhyh22pbfkv0i6rwjhhfrp/xtbC7B8-SWsjkd-ZXwAA3F

From: Xionggui Chen <chenxionggui@lanxincomputing.com>

The kgdboc documentation describes how to share a serial port with
the system console. With nokgdbroundup, other CPUs keep running and
can service receive interrupts on that port while kgdboc polls it.

On a four-CPU RISC-V QEMU guest, GDB failed to connect in seven of
eight boots when the UART interrupt and KGDB ran on different CPUs
with roundup disabled. All eight attempts with roundup enabled
succeeded.

Recommend a dedicated serial port next to the description of console
sharing so users can take this into account when configuring kgdboc.

Link: https://lore.kernel.org/r/20261216120825.1396323-1-evers_chen@163.com
Signed-off-by: Xionggui Chen <chenxionggui@lanxincomputing.com>
---
 Documentation/process/debugging/kgdb.rst | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/Documentation/process/debugging/kgdb.rst b/Documentation/process/debugging/kgdb.rst
--- a/Documentation/process/debugging/kgdb.rst
+++ b/Documentation/process/debugging/kgdb.rst
@@ -145,6 +145,13 @@ built-in or a kernel loadable module. You can only make use of
 ``kgdbwait`` and early debugging if you build kgdboc into the kernel as
 a built-in.
 
+.. note::
+
+   With ``nokgdbroundup``, use a dedicated serial port for kgdboc.
+   If you share the port with the system console, another CPU may
+   handle receive interrupts and read characters intended for kgdboc.
+   This can disrupt communication with GDB.
+
 Optionally you can elect to activate kms (Kernel Mode Setting)
 integration. When you use kms with kgdboc and you have a video driver
 that has atomic mode setting hooks, it is possible to enter the debugger
-- 
2.53.0

