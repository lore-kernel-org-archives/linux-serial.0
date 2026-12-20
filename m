Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797791151;
	b=F4OmYDqJ8lEnOga8+ZbkApEpit0eGXKovC5TGmgk9l2PnEvHn/2P6tWxxMswcp0k17aZ
	 W2wbpvKdJtJ5TYdfFtoMQR21lMk7YCOy94lLaEAggxRpOaU5OYxPLh7wqG4sQmUADVL3c
	 w3rwlmiXF2AlVxjXkGyQ0+jHLv4h2av45XR5n/5rpCpnBHkeYMGLxfK76Rm4RrWZeDaDN
	 dj8HI/OwApG2Sb5S0ePNP+c/efPSMz5FRHv2p1TgNo2CJbe3pYMZTZRRAxDILtEoLsxb6
	 LxVd/mvxlS00NNsQqdXjh7x99860XuOenXGNzfJXovExALTn+QEhctkGqmh73I6DrMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797791151;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=um5x1gffhoz7yNYWZZ7Dj9qwGNaftSrK3cksxYDMgD4=;
	b=uTq4wMXDEqLZHNSSfsotG+joBdJPBZtOoKYU17OV+oTnfMLqnkkgBwYTv2/k9nHsnb2M
	 cW/kloWn5jYTLzCrKFn4+s4vgXvnYPiKfdYFalCPvNBlTRzaKYuYMSFjQRqjIH5kdt0Rz
	 CV/IX8js8zqsfiHxgssf18zZGCxKiAX2wXThrQOu6rnSoJAy3R1qQ5H5AOevT10cO3iOQ
	 9jz1M+vvAjux1zCqhxgr+mgOc1Jg7usmPViQ5TkfcgDS0MKQnL7cGvPxppk3aWO8x8Ssp
	 NQsa8DLaHDEA2MDQfYyM8rsO+ALkMWilZzjjghNnz63MJCRiU75xzFhePC17DAtsmIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BUnoGt8g;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D035B606A32F
	for <linux-serial@vger.kernel.org>; Sun, 20 Dec 2026 18:25:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D035B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BUnoGt8g
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so30988705e9.2
        for <linux-serial@vger.kernel.org>; Sun, 20 Dec 2026 10:25:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797791149; x=1798395949; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=um5x1gffhoz7yNYWZZ7Dj9qwGNaftSrK3cksxYDMgD4=;
        b=BUnoGt8goNIc+Iad57dOkDpG1gLaBzh/N/W56ujohCjzPOXfmdtlMyXwXJ+tubTlUw
         NxMCDC4/YaCIsIzbWzloFcZtDmU+vBOm65xxwbZScaf2hTYjjTaTtPt70F33ObHROZFY
         dk0rrHbheoYxrdfsC9PtYHvfoSp1tLQCCnLeGSq97mJn7E6kAmPY/VJXHeCSFF6q4qoZ
         LWbV3lg3pPHM23Moe5kFT97m39lUOyNJ83PDcwkospmG5Hc/EnIDdWAzxqkowYV7FQNr
         7DRTYMGtD9tkWrNpVyABuJTNZhALKKiai1x889SqmoY4HLuo+aplnY27OMDBPsiGy25W
         tPXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797791149; x=1798395949;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=um5x1gffhoz7yNYWZZ7Dj9qwGNaftSrK3cksxYDMgD4=;
        b=0LQ9FuUw2FBRU6+QX2hYa7i5tgX1DZiXY57pX4Ay1GSBoy4UFe/IE43kb+5eB9/TUB
         /SDMh7Y/A4Fc5RufXSFKL4fO3ERKHCmp8bckXeVglVX9uENaFTsZIM2rXCbyoQ5OP5t+
         RBeVGfKvbVs6HGwpVWGsD2n7Zc3NZec4CkhOL6Dkd0lIZv+GoUGGzr5syIOT6rV/vS8L
         9XvBuxSXYGymmGEyY9eAdjCNtmbikNOHC4Z9kYlAzjFNvkLi4KbCwvUcdqMbOgwNlBhl
         f903riu8ro6lgUcChxQOVY5dkeAflc+D7Z7eghmYjjpkhnu4EtKeYkooBoxxYSESJDuu
         yU5Q==
X-Gm-Message-State: AB4q+uEZdT9zLC/ELT8dNP8bGI93wwZ1BbGgSkGChgXwiCCNG53bkWWd
	GGyiG/8+LSl0llC28IDBppHiw7OM7NE3VVOd7IlUktMzkMCy+As7rTbP
X-Gm-Gg: AZFdTZdZs7VTxIqdLkLUWzs49mHSKupbx68+rNyF1lDfdG1aStIZJTS/xt0clSI/B9E
	0ciyt5nYbArq9d+ao9OAYToeJa9gi91PUAh18rAGCMG/frWFKS3tU9qsI6hKme8/h5HwSVjUtQR
	3mGQ1kBEMLlp634knH6AZ/FQLXrxE/n/BmOTs66eDPEwStN0TiPJ5R/U12A5TrEWetdXzUe0P0B
	YbNBILan4RcZnY893QZwzFnB2y9r7QsSV+6eCgqVuWYvPzxCl76EcVzazpeLGQkiFpIT6502uWV
	miiSPx7gsM8YtgAsdcjLsUjTKipSfgLy2tmPQz7ab++tLd0WiRdOhr1PXYh3ByNT77KiP9KDHVn
	HozmJBXVI+KpuaICWTMb0jkJ65l5re5WuwwIz0ad5gybBjJ63WqqlGwCeeeVvjv3dEwGRhM9PJK
	rf3acdDpsKb7+adGob6751q9xincJeQqiaXN5xJA/2yPOVsbME8Ur31zGRrDG7rDMPE4vQllcmJ
	Vwat/5kEgDsdIAA8PFChAjFNwh0Vn+QCnJoHt7seyJeiytdnBsaAmMVeOrC4ha93TSKJ3tB9hww
	9WCrMBgJXNZoSIxh+6On51hTHp0Z+UZ0ocJxuF8myhdJ76VO9Q==
X-Received: by 2002:a05:600c:1f8d:b0:4bb:5c92:ce22 with SMTP id 5b1f17b1804b1-4bdb2545b0amr84697505e9.8.1797791144543;
        Sun, 20 Dec 2026 10:25:44 -0800 (PST)
Received: from fedora ([102.210.29.17])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3a8ccb2sm145804095e9.1.2026.12.20.10.25.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 10:25:44 -0800 (PST)
From: Bramuel Barack <bramwelbarack89@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	John Ogness <john.ogness@linutronix.de>,
	Petr Mladek <pmladek@suse.com>,
	Bramuel Barack <bramwelbarack89@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>
Subject: [PATCH 1/4] serial: imx: touch the watchdogs in write_atomic()
Date: Sun, 20 Dec 2026 21:24:15 +0300
Message-ID: <20261220182422.29287-2-bramwelbarack89@gmail.com>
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

imx_uart_console_write_atomic() busy-waits on the UART while
transmitting characters, so flushing a large backlog over a slow
serial console can outlast the hard lockup threshold and trigger a
false hard lockup report or panic.

Follow commit 687b9af7fc3f ("serial: amba-pl011: touch the watchdogs
in write_atomic()") and call touch_nmi_watchdog() at the end of
imx_uart_console_write_atomic().

Signed-off-by: Bramuel Barack <bramwelbarack89@gmail.com>
---
 drivers/tty/serial/imx.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/tty/serial/imx.c b/drivers/tty/serial/imx.c
index 4955f88187f1..3c7fb3bed6fd 100644
--- a/drivers/tty/serial/imx.c
+++ b/drivers/tty/serial/imx.c
@@ -23,6 +23,7 @@
 #include <linux/delay.h>
 #include <linux/ktime.h>
 #include <linux/mutex.h>
+#include <linux/nmi.h>
 #include <linux/pinctrl/consumer.h>
 #include <linux/pm_qos.h>
 #include <linux/rational.h>
@@ -2183,6 +2184,8 @@ static void imx_uart_console_write_atomic(struct console *co,
 	imx_uart_ucrs_restore(sport, &old_ucr);
 
 	nbcon_exit_unsafe(wctxt);
+
+	touch_nmi_watchdog();
 }
 
 static void imx_uart_console_write_thread(struct console *co,
-- 
2.56.1

