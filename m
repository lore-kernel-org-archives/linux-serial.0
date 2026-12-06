Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796569109;
	b=lZbuy7pG03JXra+wELp/rBaIM6tKkjLI3LJUZaNUTPGBkAE6ali+0ZXxcROamKAo0tF8
	 dKzCjCjm+p9iJvZ1WryaP+5C//iz3HJztO648eGCm+70uBKUCG1rtKgE0LUcAWLIpdOu8
	 4gLomkwUu3U2OlpOkowwHllylJCr2PxIk6niD9RRzbwPFg01V25MAUnxT2bn+oSBmFzxd
	 h4U4yZ3msiV40ypOlWf4IWNv7GWcSqVb+iJyOuTfVnP8ax4yaSZ7VhFxI5zcdkWdQAyOA
	 wRu5vXBh871JRI+JQ+OPIupRr9k3DVjHRrbkbI3cVTeGr7pot/MlnO6Q9ZDAwAiEgYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796569109;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fOaKJ9iyXuYfpYH/8aYwjFrANH1lWxvsf7fVbq7kw0w=;
	b=mVERZtwvRrYgH1Dv06Fc8Xo9jj/mtqGnsXy9oLwQ83AqeQ8tIQ40L3bzV/exHlyJ7/sC
	 7lg+mj2zL0v/4BeZnIze9+60lEaVkfbPcGiGHFjLecXQRvFPS9m0U+GlbuQtZtwtpJIAm
	 RyKMr2pReS3FrLhJ9s8N6qNYioNSOeUKGe/NEpgbHwCPzsRrc8EzYlPS7j6qlVt0pGJ9P
	 wEfsobS1V90OmadydT3v1IJWnmnvrBpEuWUncwwKjvD6o2enZIvNo6V1cV5eOZeWJ43rZ
	 0kT+vL/gwLe/iDG+ia8E2yolpViwUBi16pF0kJWaCpMYXntFTT0wP1yqAYbow3NJlig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sqiZCPbr;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6DCA606A32F
	for <linux-serial@vger.kernel.org>; Sun,  6 Dec 2026 14:58:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6DCA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sqiZCPbr
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso28727595e9.1
        for <linux-serial@vger.kernel.org>; Sun, 06 Dec 2026 06:58:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796569107; x=1797173907; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fOaKJ9iyXuYfpYH/8aYwjFrANH1lWxvsf7fVbq7kw0w=;
        b=sqiZCPbrY6wkTHxwadMnnfZ64s6sPHSj5Fq7OaXKpeQUvEQxjwT1Xl3rCKWoKdoxrn
         /C7e12Y0m5Td7afHrJB/nGbkatp+WNyI9do+NyDL21c7Ij0gNaf5EhZb6K7X9Cn97gbg
         vhud1F7YF5yCPE0zDiiOsKTBBiDC8rddPI/Qg3zrY1vLY9Wprw8KoL5mRpwBVy+fmZRS
         VPK6azBZCVVg/xPuGN/wR6E+VL3t5vDLtDOfeWiUyYLCqBaUPQLjwQwuL4QLJniwR0sp
         N4/cSM8iBKISmEQdphmTX8LQpe/F6l/TvS4XKnS/sz2c1E70NA912jw8LfiSmYcSX2mz
         giEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796569107; x=1797173907;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fOaKJ9iyXuYfpYH/8aYwjFrANH1lWxvsf7fVbq7kw0w=;
        b=2x2mnfFc3Ook1qyQO/szC6z//E3g1zi65tSMC0INh5FB/UySCYIeacdHhpsM33mfhB
         ozi2vxPbFnekkI7j0NQuRCh49CwAIYGxrnnsG9J0W5+R3I4sHQDELToaGskAtq0dAdXS
         qhJCBQbBQLp5t9F6zInAEOswZ4APh1EQg7j7GDxTUv8YrmCVDusMYBQjkJTbXR+S5GuY
         kQqL79i2h4Iyw3OpdN8UjY0FLlb24JYKOgCYzTrpFOGfTgNT2R/N0yRn92wlteRbvx3d
         Fgdw/sLi5/ODs2yScKzPS6mBAGcOTJxmYuvn9MvAjishOXScmfpts/XOtxoxDx/xGlHe
         SW3Q==
X-Gm-Message-State: APuU4Z/PLOaskujem2OsN/vqhZzCXmMvPvYe4E47uXyK2NZux6+jZMIk
	wDwrjdMk9IQPwg63WngbMgSMuq6jhvsbm3V6P9Klzn4npFxRKezEu4Zt
X-Gm-Gg: AZFdTZcWSja65jZl5zLt/YfyK1KnYVLjkfbXhMn/OibiFa4NxoG5CIDb9As2bvNFCY3
	kdvIj3/MtnkdQDjTBRqA7af+Fd+TM0qS/qyU4fIotHgU9Upn2pWqv6V99ynOUPf9+gHA578HASV
	91kOvGcl2EQ5MC+sX5b5MiQkgvN3su7pdtCJ8WDXkSeSyXIH74lQn4OZhSQ9T7UZSOqVLa8oeh7
	Ze8YUGEcasNKSxxyKorZJtlRg3oZYI2Q6/Hp+NNpixjc/MQqvChs3a1LU6GzRvk/JDK1qZfXzyY
	CQV8Ssby/muFszPAZUC0TYbdz18RY8oKGd7YYsKtw3LAW18t4If954EXcHq8Hp9al9ctmhQ4H9O
	gDUs9H68ADiKuV+kkzeb+LxWV4WHny94WTWMaR8k6JszJsmeayscN/crd79nmMg5/S8pc03sLio
	cMSrsorU3MbflY1UDwEcQyVvXJqFyKj/KWjGOg2dGoJGmUlkFJgk/hTZeVQbO7F0yYZ0BJMFlCc
	4fPa2xNt77Or3eaG9SOu31WrwLXDFInlSIaaA24zIplN6N2iCc5lXA0UE1FCtAfDqfyfj59XJb0
	+xBDDcAHk9Q1ysMo3QVFu7q+06YejQPqK/HSdM9T5wnBhrdELpq0QoT0ryAT5yul
X-Received: by 2002:a05:600c:a16:b0:4aa:2339:a375 with SMTP id 5b1f17b1804b1-4bbeb879e24mr154589595e9.13.1796569106928;
        Sun, 06 Dec 2026 06:58:26 -0800 (PST)
Received: from fedora.jkuat.ac.ke ([41.204.187.5])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792besm302915015e9.4.2026.12.06.06.58.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 06:58:26 -0800 (PST)
From: Bramuel Barack <bramwelbarack89@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bramuel Barack <bramwelbarack89@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	sparclinux@vger.kernel.org
Subject: [PATCH 6/8] serial: sunsab: remove unused linux/circ_buf.h include
Date: Sun,  6 Dec 2026 17:57:43 +0300
Message-ID: <20261206145751.25751-7-bramwelbarack89@gmail.com>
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
 drivers/tty/serial/sunsab.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/tty/serial/sunsab.c b/drivers/tty/serial/sunsab.c
index d0a070c23704..2c01cc7aa08f 100644
--- a/drivers/tty/serial/sunsab.c
+++ b/drivers/tty/serial/sunsab.c
@@ -25,7 +25,6 @@
 #include <linux/string.h>
 #include <linux/ptrace.h>
 #include <linux/ioport.h>
-#include <linux/circ_buf.h>
 #include <linux/serial.h>
 #include <linux/sysrq.h>
 #include <linux/console.h>
-- 
2.56.1

