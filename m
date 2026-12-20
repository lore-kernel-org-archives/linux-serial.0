Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797759248;
	b=xaWPz6REjLlfbq5V4LEpLyp3kTFTvZwV+gtPf9PmW6gYV01+hMSnFvHkYdscxJuJz2Cj
	 ZDACO6MFDmaGfEtE7Fi6BSNkUcuUHgymoVAd9LgpN5WqboTqCaKdZWOb4+GtppobNWWwE
	 xR1RK7I8DDvrDxrO/WdA+Glmno0mx4LTy44n4XNXNDYqAqKaiE8xmZ+vlXqffw3+Rw56p
	 e+GbKY/tNvQPbREXrtiTwBEzMTx6R99aLkYYct5f9FvPkSbTN6u4Bb8CvcXb64lyBi2Cz
	 VqmTf7CW1FGzs1ciAIm+swdK6YN/SDd7nWmJ0iby2Ko6QkJ52yQpBODNzoHcsWLCzVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797759248;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=n/9/7GvPOiVElj4ydDtr9iGNWc9UicsW46zxmNIlcFY=;
	b=a7w2gGRkoL5/syrCmeJhRu0WkhQwdVSA+o8aRXhn8W7wvSKlaU/68RmsTQjQb7EzX9x+
	 5ud+oj+k1bQAtibWrf5R2aa5ns9YeklCAlNtJFHIPaWP0tnlxs1s2MAWFog31uJlZVxfj
	 z8bgnpT+mJee/+eXj7yOjTGOB/XOUT/Jk0Y7sT7pKj7e2QKQJY50BPx3xszd+Xx/xAcik
	 QlKR77Mj6nDTQca9zttDlNBHW0uU7cVVd+d24iZmqstDFppm//PVaVxFWvHCcL0NSW3ns
	 Mo3Tl78cZTgLT3r8xa8qQndQNbYeGM1Z5DO1cFrsVFe7/W7gGzn33LVd2wXmsroP9jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=IxEPgLUS;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBE88606A31A;
	Sun, 20 Dec 2026 09:34:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBE88606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=IxEPgLUS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=n/
	9/7GvPOiVElj4ydDtr9iGNWc9UicsW46zxmNIlcFY=; b=IxEPgLUSZJUiDJD1LD
	BxH31GhsMmgZ+GXioJ4wBd82KsRNpg/XfK1vEl8OQUQT3taGLzYMa2j844e83gmZ
	98czkssK2qj48IIWoxJPTgWn1dfdmYyDeTzb7c3mjE/SDKCxVBjQSjft/WG83Ur8
	cu+QB5D8HEMNJADu+97f56Tsg=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgB3vIH5oCdrW0u4Mw--.815S2;
	Sun, 20 Dec 2026 17:33:46 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] serial: sh-sci: free IRQ name on request_irq fail
Date: Sun, 20 Dec 2026 17:33:45 +0800
Message-ID: <20261220093345.183251-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:PygvCgB3vIH5oCdrW0u4Mw--.815S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7uF18GFWUJw1fKF1UGF47twb_yoW8Ary5pa
	1qqa90yrWrJF1xCa4DAw18ZFW0vayktry7Kr18t3Waya1FvFna9F1S9ryq9ryqvrs5Ja4j
	kFyDKF9rZr1jkFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07Uv9aQUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7RoLW2snoPqJ9AAA3M

sci_request_irq() allocates port->irqstr[j] and then calls
request_irq(). If request_irq() fails, the error path jumps to
out_noirq and then out_nomem, which frees irqstr with
while (--j >= 0). That unwind starts at the previous index, so the
string allocated for the failed request is leaked.

sci_startup() does not call sci_free_irq() when sci_request_irq()
fails, so the leaked string is not recovered later.

Free port->irqstr[j] before unwinding the earlier IRQs.

Fixes: 9174fc8f1119 ("serial: sh-sci: Fix up pretty name printing for port IRQs.")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
Found by LLM-assisted static analysis. Compile-tested on x86_64 (W=1).
Not tested on real Renesas/SuperH hardware; runtime-tested in QEMU
(x86_64, KASAN + lockdep) with a temporary in-module selftest calling
sci_request_irq() with an invalid IRQ to trigger request_irq() failure:
unpatched returned with port->irqstr[0] still allocated (leaked);
patched freed it and cleared port->irqstr[0] to NULL with zero warnings.

 drivers/tty/serial/sh-sci.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/tty/serial/sh-sci.c b/drivers/tty/serial/sh-sci.c
index abaab62971b0..81fa45300ef6 100644
--- a/drivers/tty/serial/sh-sci.c
+++ b/drivers/tty/serial/sh-sci.c
@@ -2226,6 +2226,8 @@ static int sci_request_irq(struct sci_port *port)
 				  port->irqstr[j], port);
 		if (unlikely(ret)) {
 			dev_err(up->dev, "Can't allocate %s IRQ\n", desc->desc);
+			kfree(port->irqstr[j]);
+			port->irqstr[j] = NULL;
 			goto out_noirq;
 		}
 	}
-- 
2.54.0 (Apple Git-157)

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24

