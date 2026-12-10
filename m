Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890853;
	b=dc1N3qVowtEf7mAFUdMIiWOJGEQCaDmi/aCDPe5Wv0sjo0FTAf94zHDJwxQn6e+4EZSr
	 5RBxyY72oie8lPqAjyOvOuV8xZEjR4dTiistfammQgvoCWvVeGpv5+Ddj+M5imUag211y
	 CZx+uHFAtZQ5MuK/80+ZsKwMZy8Z6bneblmwGWrOmjWldrhTSECNNWliINRJb7cXnpUd8
	 7URoZmhKmeTQ3dZcGNY1Nv+Vn2kryjEsI0EYdwN/GIeuODV9IjU76Oe91AMFzFEFwHLla
	 Q69UNezV7EHfxTnD/Q9+yWE0Aos/FOatYOQsuUDKnD0H0gHdAluEADnHJXojgeD0BkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890853;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=jvBR13O8TV2KlzxKBYU5kZJR8ljSOh1Pt5XOelcaxdE=;
	b=ZZQIu9bv4HZVzXVVH2B+A0rh9HUDR2blZ3Xj6zTQaFP4AuxG7Xt/Ih0vr2dk0QqC839y
	 sp/brK0g6eQoPv2u4trguFAQSwElOz0s9NuFdRF3dPgK5YE5wuURxJdSEShyuFxGRDY+7
	 LZ/YHtJ/ZjtfelRSr3fPatOE7CU7HFtOHH8r0qfw9WUQ8urlltdICnYkdO7XgQ/iysCD8
	 Fl65gcOOygwSvnm6tfDonYrFu6bpda7tcYXIYlNVuZSIyu83Nx39ORyWV8y/JQy+tqCqn
	 fLc5x7gjBI84CB3hU2mGAZ8F1lKZOf6fSVF2TiHq/Y5iJE3HWoqTupX2PeWrur62tvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JJ+5AneF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8491A606A325
	for <linux-serial@vger.kernel.org>; Thu, 10 Dec 2026 08:20:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JJ+5AneF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69CEA1F0092B;
	Thu, 10 Dec 2026 08:20:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796890853;
	bh=jvBR13O8TV2KlzxKBYU5kZJR8ljSOh1Pt5XOelcaxdE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JJ+5AneF+lUEtcoMr71jHmOeJPCApxlqBWtg9j+aCyquGG3B9mioLcfqgfdfB/San
	 zSpwl/hi/KlJf2DP7HxgAsLyQG8m0hUDMgzRzEGuhm1WLOuoDlG4UvQU09RH5elOTg
	 kTZii1hqZ3Hn01e1rcIstHBK8P/9cg11gRumVdoqaMJt/rY2umc8mS+LUMS0b60USk
	 3QUrISR/igMb2WYXUvqxe/HFW5nYlax3W6QgkmR+99y5ZJAn/z8nR/ASt/EyAiSNec
	 6fFUXWnyLHngOmS9iTutjRRbeSVg7JyAPq4u1lUhhXeB75Q76Zuf8+OBZCZmJ0381y
	 Hr6SletXZrcGA==
From: "Jiri Slaby (SUSE)" <jirislaby@kernel.org>
To: gregkh@linuxfoundation.org
Cc: linux-serial@vger.kernel.org,
	"Jiri Slaby (SUSE)" <jirislaby@kernel.org>
Subject: [PATCH v2 03/11] tty: tty_mutex: drop unneeded includes
Date: Thu, 10 Dec 2026 09:20:36 +0100
Message-ID: <8d13f9de37c3beca5546a7215e4928bf0bef0314.1796890694.git.jirislaby@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796890694.git.jirislaby@kernel.org>
References: <cover.1796890694.git.jirislaby@kernel.org>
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

tty_mutex.c needs neither <linux/kallsyms.h>, <linux/semaphore.h>, nor
<linux/sched.h>. And it includes <linux/module.h> only for
EXPORT_SYMBOL(), for which <linux/export.h> is the proper header.

So drop the former three and replace the latter.

Assisted-by: LLM
Signed-off-by: Jiri Slaby (SUSE) <jirislaby@kernel.org>
---
 drivers/tty/tty_mutex.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/drivers/tty/tty_mutex.c b/drivers/tty/tty_mutex.c
index 784e46a0a3b1..cf28c0ea3be7 100644
--- a/drivers/tty/tty_mutex.c
+++ b/drivers/tty/tty_mutex.c
@@ -1,9 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0
 #include <linux/tty.h>
-#include <linux/module.h>
-#include <linux/kallsyms.h>
-#include <linux/semaphore.h>
-#include <linux/sched.h>
+#include <linux/export.h>
 #include "tty.h"
 
 /* Legacy tty mutex glue */
-- 
2.56.1

