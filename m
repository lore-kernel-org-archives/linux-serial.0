Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796569093;
	b=Na8y4GkHFrb+p8piZYjNxGsJeAUNZKfSsRnTtg96q/gU2CfTvmSeugRj0AyPgmH3TCFf
	 A+TSkMegsnaSjvbuXWDxijxvoRkRihVtRbnyc7E5vUMTHNzct0UNkCodK8YzhnQrj/+YB
	 pB/JHV7/yVv2U0m497bxtTOcfwERur9IhC11uxfpXTu697i1aH5N04NdvugaCCuLKtvK3
	 DwZbu1xE4ukYJa5yjOJDT1NwAn/gmXtklfPdjUUzoO3Nt26pXxgqU9n28pzmN3OUp+5sW
	 JdXRNKr+eOK3zfd+X8H1AjBgfwnWc9FtGsrL24lJ/vA7lzDJlt2ojm+GYVRdDOy/tjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796569093;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SITZV9Ww883wn2A69Z3I8DJxo3Ty+dxixcxH0Xsgm7M=;
	b=fgeIZQzNb/JOkKCYT5i92JymfybenW24gNsoE2OOT9BPidCpcYsVAsrYq9XwBPQVPGeM
	 5Ww8qllg+jmWqe/GG5aivHlkR2Dfab6vubuIgAF3V8co0ANNf+l5+lzwKLpUur9CL4m4I
	 soJvOG/WdoCK9lZ0MGLeEjZdSCweJp3udfnZo7hliAan3LI1RtbE7H3JbQaMSYVzDqJGx
	 wZWoYUTKVRsEvlVHt9HAFvn21sUOrkJlkEKzLBjyfBWdeWmscYt51ZXMlkKKxb37Odvfs
	 HSzB09v2d1XlQAocra02AlAImxQt7W5BjFeRy47C5RE6RUPJlAw509ogCIasTjcKxpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EnsFdO9s;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1370B606A322
	for <linux-serial@vger.kernel.org>; Sun,  6 Dec 2026 14:58:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1370B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EnsFdO9s
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a35ac4475dso16187705e9.2
        for <linux-serial@vger.kernel.org>; Sun, 06 Dec 2026 06:58:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796569091; x=1797173891; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SITZV9Ww883wn2A69Z3I8DJxo3Ty+dxixcxH0Xsgm7M=;
        b=EnsFdO9sk6d3uijlMoB9KCo9C/hal+iIAk66Gj8HctjhQahF23dsWbUfvWFNLOZPUQ
         wt7GDIIibm3V8EJj/YOqY1LdF39ewYYFELYL7FJk1gip0EZNBYojkM1e67+hRU6zgcm1
         gGiLLIdLyy7w4gfclDvtTB4VOsRKwRrlef8aAj1zxe7DOQUhOWPX13QW+ar8uL0GdZ8D
         4DW/XTYKN2IfUFxISvXfdGP+JGdS41f+pd7sSV7m4vDWfP3Ir2okeh4hdzDx+5BBV3it
         oaBGyits1V6uFSDyTlMgq+685lS5dEancd+WtYeAzXh657mWbpYcVZisNSYaw49PgzoB
         kOgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796569091; x=1797173891;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SITZV9Ww883wn2A69Z3I8DJxo3Ty+dxixcxH0Xsgm7M=;
        b=u4WNMdyFfDNf5X7PvBltNuQtynnLf7Pm+8vh7oZTlCyj36RNUIL5AdII5PJl4QKyn1
         fedfWY+OrAaZnV6kFlWU/SYBtMpabQN+JsqECyu9ElLAWOsh0sJNMbaMagPy6Wb2Nd41
         Zb+WY8sJTSUWwcnkIANQhZeKsvwztk0XSOxj7TqieJbxoZ9acEy9C5G71DeRD46jNR8o
         32PI5NcvIRGbXMhiYB9kNK2xsoJXBWxn3QHH1OTax1v9WrZka9w92xUyJgQpP/fLZJdm
         KLkmniqCOJ3uNVJL4y/2Fr38625pDXO1BXWfC32x8QrKzIiT716iv+69/LS5fQnhGyep
         d4Pw==
X-Gm-Message-State: APuU4Z+Un4C2sw+PFkq66jpGiTlxOZCt8wXGJjT4/8SuKZ+ImvppOa7u
	MDMjJO3EJTmiGY8arn0ZmPx6nhNMKWYtiI9zvWwtmX1Odcfvsv918OtO
X-Gm-Gg: AZFdTZemdzCxL1/bB/TuPrI0MYlTgK+Et5kjVv3HUgi3CrH3DYAeSj6S4ckvWGRqn8/
	gJHkr0TIFntUw2kyoJvf6CDH3yluDSHlHSiZsQRq6GQNvq4/B88O8G0rjr99gbBhAue0giluBhD
	Nk5/YDzr5zSMWWODMrLWt5u6R6rXY/zivrGlDLd8/KRv7OCUW4PANkOf71iOiFmduJ5v2j5NNWn
	3QUKSkKKL5kCIeSLXNlNGiyFF+g1+2ix2FpClvuJWQ+LCLbuavetjQrVpoyt8V1ybSk8VPpEjl/
	we+hyA60FReVmG0vLv+ERUaLztv7MSLEp4aqnueea+FI07sPU+uZpmNriZLrPE0KMNcenEr2BQ8
	z9AU23f20HPRE6Fsb2QFK6jSKrR28yTrs8o8DbmbBg2aOYmNqqa0B9RqkQTQLPsvDSz/K2QRL/w
	bKSd958FQP5VW0gvp1dnU2s1PBaCdceD57G7l0Dxt92DeImG0B5Y05N/fhjnfYHmh3gb3RAgcqc
	hL1iiqrscWGanseEWZ83G2DqcQyYa4+1U7xyEG9hSd1lViwqHp9EXgDyVXX1CHvvvkrLKiDn+jA
	HI5NCtJ4CaytiLyBciyZSKDavejcUfhdc1QsfY6EpybWckidL83ozrqhQyymIdUe
X-Received: by 2002:a05:600c:6219:b0:4bb:d58e:eaa8 with SMTP id 5b1f17b1804b1-4bbeb6fced4mr147427205e9.1.1796569091506;
        Sun, 06 Dec 2026 06:58:11 -0800 (PST)
Received: from fedora.jkuat.ac.ke ([41.204.187.5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792besm302915015e9.4.2026.12.06.06.58.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 06:58:11 -0800 (PST)
From: Bramuel Barack <bramwelbarack89@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bramuel Barack <bramwelbarack89@gmail.com>,
	Kumaravel Thiagarajan <kumaravel.thiagarajan@microchip.com>
Subject: [PATCH 1/8] serial: 8250_pci1xxxx: remove unused linux/circ_buf.h include
Date: Sun,  6 Dec 2026 17:57:38 +0300
Message-ID: <20261206145751.25751-2-bramwelbarack89@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206145751.25751-1-bramwelbarack89@gmail.com>
References: <20261206145751.25751-1-bramwelbarack89@gmail.com>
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

Commit 1788cf6a91d9 ("tty: serial: switch from circ_buf to kfifo")
converted the driver from struct circ_buf to kfifo, leaving the
<linux/circ_buf.h> inclusion unused. Remove it.

Signed-off-by: Bramuel Barack <bramwelbarack89@gmail.com>
---
 drivers/tty/serial/8250/8250_pci1xxxx.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_pci1xxxx.c b/drivers/tty/serial/8250/8250_pci1xxxx.c
index 72fdb1bac2eb..607245041509 100644
--- a/drivers/tty/serial/8250/8250_pci1xxxx.c
+++ b/drivers/tty/serial/8250/8250_pci1xxxx.c
@@ -10,7 +10,6 @@
 #include <linux/array_size.h>
 #include <linux/bitfield.h>
 #include <linux/bits.h>
-#include <linux/circ_buf.h>
 #include <linux/device.h>
 #include <linux/err.h>
 #include <linux/errno.h>
-- 
2.56.1

