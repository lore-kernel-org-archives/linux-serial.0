Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797791167;
	b=kC+1I/nz+IJpA4wJWJVeWPpi6981SyawL6P3ir2dKP2XtYTv2u3/zKxx/4sknhQE6OKt
	 o2PfOIA+kFJlUYiC4Qs8KgfVxXTMefbbm8Sn9Pz/3xgEEJhM9hyzBbegHfdW1FAhjP4o6
	 FRwVPJB7KcXrOK3H6NEjrepwEF1Gkjixk9zv+3KcRpp3nc1sNsl3+luPTHTfWKWXzwcph
	 ESHrYt6ODI+fxvkWoMcojK1mjreY/Rdg7+89w8JnB5j8rjhyjyWmOV/WIoIXO/+sY6kqb
	 qFU/bvtWw6soFCSlJMOcTMzZ6+si16nspPHCzWGZJwqbY6iMvVN9XarF1qYeoJVyhkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797791167;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ov6VxXyAnCs42SEtd69Ho9Bt3gGXATwU2lYPkmdlSJk=;
	b=X2tcrrD2XjHHdx+bfZknu/XQW+D9ZqG0lVhP78tN+Al+nc75aSgph3SLyBUXBh8nOudQ
	 6jIDB1YqBrnpsXGpmX+XmKBE2uPrIUK9hINwx3Jgw/Vh37Fxb5U68Y2GXR/cMpx6Q5Za3
	 8+uF/2JLoRg+rhyPSlRMLu/6dXyXY8+fO1WGIq29fRgl59vp9x9/emfdsMG9SiBRayAVt
	 O7P5EffEDsDk8zsg9U4Uok6pqA2zTMQQ3b86+XStl5pAWxEHjcrK4Fm/ioGCKuSeod11R
	 LMiGaA20WtRNCfAKtqaHSwTVMHBISDwegEHLIdaPNmx5O0ELi2jrlao6F4IkzwE2mrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z6+HBiWE;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 114C2606A334
	for <linux-serial@vger.kernel.org>; Sun, 20 Dec 2026 18:26:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 114C2606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z6+HBiWE
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so21132405e9.3
        for <linux-serial@vger.kernel.org>; Sun, 20 Dec 2026 10:26:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797791164; x=1798395964; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ov6VxXyAnCs42SEtd69Ho9Bt3gGXATwU2lYPkmdlSJk=;
        b=z6+HBiWEYKUoZRLSLLdqdckQ27ScsevqRSNywmRB6/+Du/FXoay5SdSxJ14Aj7WgTk
         UxMJk9whA/zxz6+IjYoi9X35DcHZCKf19uC7Q/xBul8PitlKJn0SXQBTJ8+8soirDr6U
         pJfKYEblCsNkxEys+0myHwK2ZKggPwH3SaL8+E+cDCLspO03pgjy5mbX1CF92SbDnxyu
         nkZExaNA8QCUvrUgTaQPKp+Rh87CqWhwcuhKqXwYkVSHx7ywSjgHy8tn8ee7GnVaragL
         XtGzG/FvBudfjhKARnk75TpMUybmnyOT9BFehrwdsnyg6QtwqTY0Wveu0rPdb/8apigM
         Sovw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797791164; x=1798395964;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ov6VxXyAnCs42SEtd69Ho9Bt3gGXATwU2lYPkmdlSJk=;
        b=aifzxQPzWv1jMf4UskrsjO4CXoSxgfKH215unGucZi++Ufq6pBFBz4/iue6zQJVpbx
         6QbX9np8oJ/415bpC33NYvYXDaYE4dCdeeTzvMMIxT9xqSLJTiLoR8K1nfcGS3AKMfbT
         uMCnqzE0s0PqeqAdfWZJb+Ya0ETQa1EDczLYrLNvdfMzwuM96B2NWSicqSEpwKae+9ib
         5fOdKLMl+D6VZUvzJ+CdDNSthjP1ya+NC48DilAggz9C6kwFZTLCQWPBzgg2P+O4wh4w
         cC4euX/zXAAOvQl+FWJ13zXVJvZoUuAf1h8ckxgTerdhpcLSA1O+/B+/OM/ZJ3Mm1gEW
         VW2A==
X-Gm-Message-State: AB4q+uFRaKuWEVCxi5DGpqbXoG0JpnfiN0841AuWQ68U9qHG64lI0MU/
	CgUMt8PpNxA4DrL+uVT8c2TvNVVQPEi08GoKG9s1V5wBGzRzHyMKTdi0
X-Gm-Gg: AZFdTZebD4MnW9axPfDA+PsF/6ebYgYWO+TJomF0sC5tgLVglwAi1TffMSSM+PiNZks
	0Qz+kwS2yMONBc4B/iNhC3mUvifS6F0LE/UChosM2mLN0DzfXsBYD23y6xAOizvHXyucVZZ1CpW
	aIabUjRx6oXXR3t+CufvwTS1jEjYkSwTHONv6hP7lNpZerdVvvGe7kOD7ooomLbBYPm6QSCdSRc
	uod0IB+aI5MaB17c5kDv7IUnyZkSaumY/zP0XVFBhJFSzpdqBw43Cau9dc4MxBQqFGGFGOwInU6
	oM5gOMe/bZpj6uJqakQBz1wg69C+WbPA6Fy+IZlN9rRZSwOTy8UVA9z0SoUQ4sRUW8yBEMHIVKD
	D4YVmzAUQl/7s9Y71+Nhi/vI4xrWIPKdWJNXnJhG4DE6K2Q1hXuaSxHEymgdAVA9kP4jYFDkaRk
	JmPiGE3sYY8U3E36VLLg9cyqiUVQD0Mgj6lkaE1GEkUKR+7y8jQkSpyoBo4Ss3GaN2FrTSDR9Z8
	YPNxzIsg9fYNN44Feyyw0OI/5beZLhWG/vMQZGsiUdYdlampPZjP5tVAU4LRfrxyWDUS0tgN6ri
	l+8eh+GSXbvU2EuAxY6CkkCB1yRdNDHH1Yp8vjp8yephc9tTnQ==
X-Received: by 2002:a05:600c:8284:b0:4bc:1564:93f6 with SMTP id 5b1f17b1804b1-4bdb28d35a8mr69801205e9.35.1797791164492;
        Sun, 20 Dec 2026 10:26:04 -0800 (PST)
Received: from fedora ([102.210.29.17])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3a8ccb2sm145804095e9.1.2026.12.20.10.25.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 10:26:04 -0800 (PST)
From: Bramuel Barack <bramwelbarack89@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	John Ogness <john.ogness@linutronix.de>,
	Petr Mladek <pmladek@suse.com>,
	Bramuel Barack <bramwelbarack89@gmail.com>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>
Subject: [PATCH 3/4] serial: tegra-utc: touch the watchdogs in write_atomic()
Date: Sun, 20 Dec 2026 21:24:17 +0300
Message-ID: <20261220182422.29287-4-bramwelbarack89@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220182422.29287-1-bramwelbarack89@gmail.com>
References: <20261220182422.29287-1-bramwelbarack89@gmail.com>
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

In emergency context, such as WARN(), nbcon prints pending records
through write_atomic() with preemption disabled, and on arm64
potentially with IRQs masked for the entire backlog.

tegra_utc_console_write_atomic() busy-waits on the UART FIFO while
transmitting characters, so flushing a large backlog over a slow
serial console can outlast the hard lockup threshold and trigger a
false hard lockup report or panic.

Follow commit 687b9af7fc3f ("serial: amba-pl011: touch the watchdogs
in write_atomic()") and call touch_nmi_watchdog() at the end of
tegra_utc_console_write_atomic().

Signed-off-by: Bramuel Barack <bramwelbarack89@gmail.com>
---
 drivers/tty/serial/tegra-utc.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/tty/serial/tegra-utc.c b/drivers/tty/serial/tegra-utc.c
index 8b38f4f18554..9e6ea57d2fb9 100644
--- a/drivers/tty/serial/tegra-utc.c
+++ b/drivers/tty/serial/tegra-utc.c
@@ -10,6 +10,7 @@
 #include <linux/iopoll.h>
 #include <linux/kfifo.h>
 #include <linux/module.h>
+#include <linux/nmi.h>
 #include <linux/property.h>
 #include <linux/platform_device.h>
 #include <linux/serial.h>
@@ -436,6 +437,8 @@ static void tegra_utc_console_write_atomic(struct console *cons, struct nbcon_wr
 	}
 
 	nbcon_exit_unsafe(wctxt);
+
+	touch_nmi_watchdog();
 }
 
 static void tegra_utc_console_write_thread(struct console *cons, struct nbcon_write_context *wctxt)
-- 
2.56.1

