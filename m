Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979821;
	b=kWlGmSGGD8hOGSALgOorDfxsMT92ZnPZaLy2HMYig1G4n4B0J1lc2m0xS2/ws4QNPAl4
	 Mo8+irZffFAoxRbNTfTAFWbhzGCGYceowwX2fmlNe/vmJz1dOdzM74LLuoKsBYt9invJ7
	 BRZG6oe5NEfTx3+Z7vA83o0ktYhtH9vyp7YUUdWeDoBkhZCmRulfQ8ZtcI8qUbVzicmxV
	 xLq7XnzIY+cSo45Yh1zBkjINrMav/dKGZKKup2PKxA3gd50YG1vjiJW7o1wE1jOxO1T6w
	 hWJw0IWFJ9m+mfqzvNvIb89rsHhC0Rm3A/aAyOuMKjwzrDQRwffhZ6WNZ4IGfWMfdlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979821;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=jvBR13O8TV2KlzxKBYU5kZJR8ljSOh1Pt5XOelcaxdE=;
	b=s+XpA96mV6AqTtuW4reNoLrj7W2UE7lwEmD2L8BibTIzmpcBNPu/LS0uUO2KtPsLA2da
	 qwuvKltXFKz4qIOkCUPPCA9NhYOgIsvfBiSMrWPoJ/hCZ1aGVbmm4hlsvQ/+HVHO5uvih
	 q2W/3EwCmK8mrwSkDsEf2mJ6SxD/zFDHOiByyyxqevQelS0Oi7Syrj1hg8TsWRRh2MwWD
	 RqKhhs/gpFRzqk+1ylRBA/Z5crQbL+pLnkdi619DgMhSxIGWqsnmhqfLC/orb5i1a9HPO
	 bWGLMiY9A1qn3C6vc2ygvi6P284KOaq4TUnbUD2f36UfAiaW+Xt+PAUwJoSI7LxaWQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NMSlqAzX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA21C606A680
	for <linux-serial@vger.kernel.org>; Fri, 11 Dec 2026 09:03:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NMSlqAzX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA68A1F00A06;
	Fri, 11 Dec 2026 09:03:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796979820;
	bh=jvBR13O8TV2KlzxKBYU5kZJR8ljSOh1Pt5XOelcaxdE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NMSlqAzXMytxHomuK0TKf0T1c2WKky3Oa5S+ZwQmA2X00dKnkc0v+9KEPdV/9N4YQ
	 LHu9MPnPacl+zuYg6yML+HjlUJM4zovSckAaes4J2eZAJSsSO/cTCa5SE8CyJKr2XV
	 SGULscFcj7tSj17An40Ykvl8MjT9r4T2JVsg8Ld68Nh8R1H9J9bLhM7fn+SQzy7a3z
	 O8ZJu8/qAsDpMj8l5OU7J+W9S/ymE8fBfKsY2x/fOjkbM460uRAWbm220sQjRsqLPp
	 FDv29T6iviAX0MRqCGHBPsB3pkl+zQG1DAzm+M6Mzec/rmj2V7g/Lcf8r0kLX5LP3L
	 ZOBNE8W8rO5jQ==
From: "Jiri Slaby (SUSE)" <jirislaby@kernel.org>
To: gregkh@linuxfoundation.org
Cc: linux-serial@vger.kernel.org,
	"Jiri Slaby (SUSE)" <jirislaby@kernel.org>
Subject: [PATCH v3 03/11] tty: tty_mutex: drop unneeded includes
Date: Fri, 11 Dec 2026 10:03:23 +0100
Message-ID: <eec311d3c126a7b909d04bb32f50b98ddc354287.1796975541.git.jirislaby@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796975541.git.jirislaby@kernel.org>
References: <cover.1796975541.git.jirislaby@kernel.org>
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

