Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677189;
	b=VXTJxWKnF4KX6JVNoxlGJnH4+mIPRWQvkJWmZpUy40v+B1Y9LakXt6NJfprOTIOqRCPX
	 vfFsAWXySZ9IYr1HOz9fpLATM2qb8WeFnK1ecoEW3X4SYYyivsCAIf4upam8H82WniFFu
	 S0TZLtT+Hg+aiRoX3VOVZYGEvLSZhyaShQ1M61iyUO0xMCWe0nyd26J2yxVw/8BS3uSTM
	 GJH1tW46yGoNAlLNf3HINe5TMZIP1J/RNofr+Pry97fKcOCp/r6PFhZMl2frNSnIiZpar
	 lQs5HTMp1ujBdK14ymhLh4adkOh/nCM4ePW1m+pWGl5+hKODX6Lzs7NkK5tskq/SMlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677189;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=TiLtuiOhF/xbhbQ6F7IH53DNIdse9kukV6sz6nwpGmY=;
	b=4FY6BJbGJa5hdS9NvhG1x0Ly1CWnIWjgdHaeT+SNbTBhxcllvWucrvrv/YEvN0TBWsmX
	 /PkreejiJWoJFUm8XQRdDkeQDN5+nB2IBqqkDSSQSFqG0uS+BFBU8Q5xDu9cXc0zI8Yqm
	 kOnxXaw3PFg1/Vc7fNRHO1ZlWnX+eKup6ScEa30G9UxtqsL0/eRQhVtcNFFSjS7Vahg7/
	 tIYm1sPjUwaplxKJk+EWdSeZ8D6tnv+q3x74a0/+rfwfL6xMrKrHQTPJ4PJgjH41IB7f1
	 qtJN+pex8Jnp/58+wNOLUY6LqIQ5wbZap9wmS+j+nRMiSYRPPGK8JPMSteht/+PeS4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dr8CNcbc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC14C606A31D;
	Mon,  7 Dec 2026 20:59:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dr8CNcbc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90F2B1F0093B;
	Mon,  7 Dec 2026 20:59:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796677188;
	bh=TiLtuiOhF/xbhbQ6F7IH53DNIdse9kukV6sz6nwpGmY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Dr8CNcbcRKHJO5u/IauOaaCFO4iQMiOVCe2mm1E7WL3GpMGg3/NYZ4rGNV1Bklx1a
	 gNduPqWkNF84cJQt4sKmThGfmNbwYsW0apfo+01HID3R5DbYtQXczZba2jHTl8jOJz
	 nvjbbZGYrhH44sph5f4QKGP0GQjmgjo23xiXXgSTi49+Fc/XWQYyKfs25TnJOSAth/
	 QJ0zOGwssk8fImuSYnIuKdqSqX5yZW4NcZTbAin6fMcxuOi0vUovsN8iukhmvfr2JA
	 i1vkRQL3lwYqG2QbnRGWNfR80ZVMsN5dKbCGLTpd0jBO1fyMJ5loSpC61W33kL21UC
	 OFwUm8MrCTFsQ==
From: Sasha Levin <sashal@kernel.org>
To: Mark Brown <broonie@kernel.org>
Cc: ChunAn Wu <an.wu@canonical.com>,
	Greg KH <greg@kroah.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	linux-serial@vger.kernel.org,
	linux-kbuild@vger.kernel.org,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>
Subject: Re: linux-next: build failure after merge of the tty tree
Date: Mon,  7 Dec 2026 15:59:46 -0500
Message-ID: <20261207205946.962696-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <axbnubwZEwq3UnyG@sirena.org.uk>
References: <axbnubwZEwq3UnyG@sirena.org.uk>
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, Dec 07, 2026 at 05:07:05PM +0000, Mark Brown wrote:
> Caused by commit
>
>    d3b245616fff4 (serdev: handle devices without an ACPI or device tree node)
>
> I have used the tree from next-20261204 instead.

This is a semantic conflict with the kbuild tree. Since 3727d0f61858
("devicetable-offsets: Include the needed device-id headers instead of
the catch-all") and the matching file2alias change, scripts/mod lists
the device-id headers one by one, and the new serdev.h isn't on the
list.

Adding it in the merge fixes arm64 allnoconfig here:

Signed-off-by: Sasha Levin <sashal@kernel.org>

diff --git a/scripts/mod/devicetable-offsets.c b/scripts/mod/devicetable-offsets.c
index 1ff2fdac71eb3..8aa00a2cd32ed 100644
--- a/scripts/mod/devicetable-offsets.c
+++ b/scripts/mod/devicetable-offsets.c
@@ -43,6 +43,7 @@
 #include <linux/device-id/scmi.h>
 #include <linux/device-id/sdio.h>
 #include <linux/device-id/sdw.h>
+#include <linux/device-id/serdev.h>
 #include <linux/device-id/serio.h>
 #include <linux/device-id/slim.h>
 #include <linux/device-id/spi.h>
diff --git a/scripts/mod/file2alias.c b/scripts/mod/file2alias.c
index 0f1c93e8cfe80..fbebd441f275a 100644
--- a/scripts/mod/file2alias.c
+++ b/scripts/mod/file2alias.c
@@ -162,6 +162,7 @@ typedef struct {
 #include "../../include/linux/device-id/scmi.h"
 #include "../../include/linux/device-id/sdio.h"
 #include "../../include/linux/device-id/sdw.h"
+#include "../../include/linux/device-id/serdev.h"
 #include "../../include/linux/device-id/serio.h"
 #include "../../include/linux/device-id/slim.h"
 #include "../../include/linux/device-id/spi.h"

-- 
Thanks,
Sasha
