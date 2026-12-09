Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810327;
	b=pCXYGjPltS/AhSVQ76h2tO8PTbBCVTTrpIWH181q2bZ5Teha2p9KDMtRAqsVDdkUmjPj
	 s3mIIB+Mi8mW78YBojn/Lj/aU7N50LKy9Y1uJ25cPeFOQno8F7sFd7kLLl/0PXUj7jTz6
	 SNojxDBt6ArH2B3hFbCakKHoieRUeESZqy2HyTKQZsi33Em46HWIhDoq6OpapUl/7SpDI
	 Gr1CuY51L2/V9/Y8VuDtLjz1GpHPBlRUlAS174lUGEv+K0J6CLaWwaB4N6LPeVfUQkfNN
	 XWssltkz5JFXc7MDvJl4cc4YdCDsaNRdx+awBXhjZibBuQXNJym9A6xm5Sxs1pf2ISg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810327;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=jvBR13O8TV2KlzxKBYU5kZJR8ljSOh1Pt5XOelcaxdE=;
	b=e/R7wBuEyVETEM5DP1Aryu9a0H9fQZh0KkCcf6ifwpXGhVHB60juJ6yumQoLD5pqjWDm
	 ioycfnHpIH+bMWuW40WZUp3YuuFM5tMGSDLDHC/h7SPJp9aEDum1Ljq74+cfUdB2oRax4
	 xPJlnLO4rFH9q75PyKDpDkKpy3SrblmH3Hu9KSt0kgos6PYbTsOv8qwMtDQIzr0ECiWKa
	 LNlNmGYLTLim4SxN75Cs3zmt5tFoxIWZ9OG40KZrLr4wFGT6hUzaQJv06DigaOA2FJdi6
	 5p0z+U0YLzVzLfu/PZKDi6Wfc5h7w9QwSxEMI/QGvAHhBTSrtCV7YGwa5EZrEd8JgvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gsrtGnQg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB46F606A32F
	for <linux-serial@vger.kernel.org>; Wed,  9 Dec 2026 09:58:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gsrtGnQg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 89EF81F00A06;
	Wed,  9 Dec 2026 09:58:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796810327;
	bh=jvBR13O8TV2KlzxKBYU5kZJR8ljSOh1Pt5XOelcaxdE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gsrtGnQgLs8UbX8uQrWzBBa/bFxdh6X4PtWS5deopQ8BsGiMuh5xj3yU9gel3dGTp
	 v27Ps6wXDxJWA2AWscAKLspkqk6/TrsJNE0I8eiVJSoavW9slhN5vFXgCrvJxasTTs
	 7/HHayAkaWQxmCXEtDU0PsSs4oHLPvvFJNN9XRiwgBVRL2tOocOn9Ab3xbNBnnTB6m
	 bLKhGXcl2msZQG+zzTG4mxax+dbYjTTVFUKyW9ta28LmirLFfrHr6ZE7FhbfHG8eUL
	 AM0niwi+hEnNLgMVw83ju5IBwZZUQ+d6l5dwEv7/GXaSoJcZsoWGxxYhzyc65NiJd7
	 QYx9gwCMiuA1g==
From: "Jiri Slaby (SUSE)" <jirislaby@kernel.org>
To: gregkh@linuxfoundation.org
Cc: linux-serial@vger.kernel.org,
	"Jiri Slaby (SUSE)" <jirislaby@kernel.org>
Subject: [PATCH 02/10] tty: tty_mutex: drop unneeded includes
Date: Wed,  9 Dec 2026 10:58:31 +0100
Message-ID: <ec6aacba598e3654e29039340a7a86adeaf51f80.1796810085.git.jirislaby@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796810085.git.jirislaby@kernel.org>
References: <cover.1796810085.git.jirislaby@kernel.org>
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

