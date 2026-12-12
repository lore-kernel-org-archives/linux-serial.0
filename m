Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797112968;
	b=JNTe4GGyo73tRHtXY6LornRHyhrRCag7dmFDKfOQJy8lXQc/Mtxu5eX2QE/XZ35FaLu/
	 8UEEscScZ1JXiS/sv2FOjEUdht3WxlNO6tas84Mho70Uu5D8Vw3zX99dRUZuWH1J+N/fe
	 EGHr5ZdcKVn168Oat3oeDTuJy/1In9uWaIcwoRVa8cHKBzfKm0QFYTPRtZn6Z5dYUrDut
	 KADlnPCQY6xPvzhf5z3Pp8s6hqviXYjt3mnMxWUihDxGCKU/zs6OhRsy8+5cMWBITkF9U
	 wmHlZ5mCe+sTtw1oW+LfO6qwS1jzihFRlrArnpb16QhYexNJ43i5cstGUS2SS0qQoWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797112968;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0e2Cb37sgMDOJTevOMsrLKapJyEluBO3TXvyweDv4LQ=;
	b=eOZoreiOeWvBM9QVrJzOZw5oH8dCjOlY4MIyNPLGNYYZjhrpDE/rafxlU8/HsS9mW7s+
	 46Sgn4+4orXx4ttuuMVJR6V+mFx8s0L7zg2wgJhPYfX485XulSUpGV4+Wnummk7VZBcZ7
	 TmiWtHW+dwSZO0Vb9KiujZSE6iaG6O0WLOYKjtLelbGGgADaKoFTOOCz7QuPKng5DRNkg
	 AStqEEngGYsZAoYoB6l8eSQLpLJil4ck+pjWxL4+f6G3oe2XQiPP7fBA6IOyXlzAu6ZYB
	 rVq/HH4YI29YEFf/nWCX4oyg85e6cwKtk102wohIWOXM2SbEu8mokdSuSFftWG16McQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pa+DnBGp;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 213D8606A31A
	for <linux-serial@vger.kernel.org>; Sat, 12 Dec 2026 22:02:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 213D8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pa+DnBGp
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc31b98c91so8307475e9.2
        for <linux-serial@vger.kernel.org>; Sat, 12 Dec 2026 14:02:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797112967; x=1797717767; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0e2Cb37sgMDOJTevOMsrLKapJyEluBO3TXvyweDv4LQ=;
        b=Pa+DnBGpg3lVMpgW5zMDaz41u50bIB8Y8rbF1brMf8jkzvjlT4YLkzjiBbjPc76aDA
         iSMyfJ2MlyJUyUwCiaNV5JHlDBszU3JI2eSNUFtzGL5PfXeaxs1oZx5X54nfb2aNzcCR
         80/1kzy111chQd9jznyUVqn1nxSDG/IO/BqD+38pWXnBit6Z+40ok8fu2L3pScPalUt3
         9iYJB9vKt8Y+sCTbEfIlv6qKh2HI75pTm+10R6Vwn0Sm9sCPGh/aVXR3Ee96A4fZqpAD
         OqW/0IEsIOIkr0WQJ4vQv01TLBx06j8orO5UUb6u2shUl8dqwKG+JplvIj2VAOmIAtDl
         nFrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797112967; x=1797717767;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0e2Cb37sgMDOJTevOMsrLKapJyEluBO3TXvyweDv4LQ=;
        b=WYiKf/iPpLCBLbgafVHZlLp+hwnLCaK3oEpiEw7F3VGNtXY8lGzyee769R/mQdeqUD
         YUqTME07hU8lGpyN3gYhJwCq/QS51h/leexSUY2XX2iL0QHjASdJmAt+W1fr9NwQV87C
         EQpY6DNPifuBbUYVtMO/y8l/5TQvtOMPBbXcTkAmglE5KzYeYf/zzuoIYxAHhcZJpmgi
         eWJmFMVdL+WPn+1+KR7ulzuGDdlrMCJx2oJuU9QhHHoDkrvmT2vwDY1grw/wh0+XBK9g
         jBmc9m5FAMG55V3S0/Qrjsh3MF6Xj0LS8HI+WHiQpuUGBXT2HVBuoHJIJAHtF2JaFaLg
         qhvg==
X-Forwarded-Encrypted: i=1; AL+hErGUf2r25pbOEz945MkOTyXNKxWQ36jHu44sj8W7pXZL43FEdJTw/CNzlXB+A3QUyZoNaJj4ddfwVB8tpt8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8cZknoBDVMPCMorDvdmfNloTsV7Jj1MJXO469SbmwYZb99WgWu
	VLcHLhzlRlRtgMtxn0asEtGnCr3IDjuHwOSxavWyuqnUrehMuHcsoNnG
X-Gm-Gg: AZFdTZfw04J6mU/ziEuTjNShAzGr/weswn2k8aVtBn4KpDuMkcyzCbdACrTpS3HYfnd
	LKPRAtyElWOe8stc7Wnu3qltOpTF0sNB8KmGUk3ue/B0Pc5eaTWa1168/82NgCF/Q9hnIWSp+YJ
	NVo7X5UN58zBndPt31dDLg0rPNpNL6o0q95GQSgWlaYffxM3WwK2av0ntxXKpTvgr1LB9smj43a
	F0qqL1NIGl7ep0SAb9MYhuAChR1QliNX/lw9fEjwapfP1Hol0MTbKXvebi2uSlvft5I5db+BVBB
	m/6Dx4bBsQ4xSyxfoUpCWMWzCKsbwRzX9pRpOHDBapa9mvQB5p3rCR8TkIALyGvxOeiYIM7FZrc
	4yjpExNO1lasn9HL0SLUNlf3VoafHF2zjxSbm94nsZdvCdsqeWiw+5eTGdyjmdLvXDtLVq28lP2
	EagZcQTay+t/pbAbQVa719EyxxyTZVxYdpuPaiK3kJO0XP10OUsIpkw2ojTofBoEmOInqWBFfCZ
	64OPmpfawDVKnmqhCamKQDGyxh/XbwupaNbjbngvmWivh4h849z1oXm9Jp0mNCt0xwZYlg5bXyy
	IZaT+0tXCbCYab1XA8D8PQq4b/hMgoWJKK/KCMmf98Vr8Uahww==
X-Received: by 2002:a05:600c:1989:b0:4bc:1525:74a7 with SMTP id 5b1f17b1804b1-4bc3507fd98mr46240945e9.35.1797112966581;
        Sat, 12 Dec 2026 14:02:46 -0800 (PST)
Received: from m2.. ([37.142.157.219])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e64c6d92a3sm32466f8f.21.2026.12.12.14.02.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 14:02:46 -0800 (PST)
From: Michael Zaidman <michael.zaidman@gmail.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Raman Varabets <kernel-linux-20260610-80b7ab08@raman.v1.sg>,
	Germain Hebert <germain.hebert@ca.abb.com>,
	Christina Quast <contact@christina-quast.de>,
	Rio Liu <rio@r26.me>,
	Bruno Giacomazzi <brunoceg1@gmail.com>,
	linux-input@vger.kernel.org,
	linux-serial@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-i2c@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Michael Zaidman <michael.zaidman@gmail.com>
Subject: [PATCH v5 07/16] HID: ft260: uart: enable flow control
Date: Sun, 13 Dec 2026 00:02:13 +0200
Message-ID: <20261212220222.26874-8-michael.zaidman@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212220222.26874-1-michael.zaidman@gmail.com>
References: <20261212220222.26874-1-michael.zaidman@gmail.com>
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

The FT260 is a full-speed USB device. Interrupt transfers poll at 1 ms
with a 64-byte max packet size, so the theoretical UART payload ceiling
is about 60 kB/s (~600 kbaud in 8N1). The chip advertises baud rates
above 1M and small transfers can work there, but large transfers are not
reliable above 460800 baud without flow control.

Stop forcing FT260_UART_CFG_FLOW_CTRL_NONE after termios setup. Honor
CRTSCTS (RTS/CTS) and IXON/IXOFF (XON/XOFF) when configuring the UART.

Tested at 1500000 baud both directions against an FT2232H with XON/XOFF
and with RTS/CTS (~2.9 MB transfers, no data corruption).

Signed-off-by: Michael Zaidman <michael.zaidman@gmail.com>
---
 drivers/hid/hid-ft260.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/hid/hid-ft260.c b/drivers/hid/hid-ft260.c
index 7c3245a76b89..412efa4ca84b 100644
--- a/drivers/hid/hid-ft260.c
+++ b/drivers/hid/hid-ft260.c
@@ -1860,8 +1860,12 @@ static int ft260_uart_change_speed(struct ft260_device *port,
 
 	if (termios->c_cflag & CRTSCTS)
 		req.flow_ctrl = FT260_UART_CFG_FLOW_CTRL_RTS_CTS;
+	else if (termios->c_iflag & (IXON | IXOFF))
+		req.flow_ctrl = FT260_UART_CFG_FLOW_CTRL_XON_XOFF;
 	else
-		req.flow_ctrl = FT260_UART_CFG_FLOW_CTRL_OFF;
+		req.flow_ctrl = FT260_UART_CFG_FLOW_CTRL_NONE;
+
+	req.breaking = FT260_UART_CFG_BREAKING_NO;
 
 	ft260_dbg("configured termios: flow control: %d, baudrate: %d, ",
 		  req.flow_ctrl, baud);
@@ -1869,9 +1873,6 @@ static int ft260_uart_change_speed(struct ft260_device *port,
 		  req.data_bit, req.parity,
 		  req.stop_bit, req.breaking);
 
-	req.flow_ctrl = FT260_UART_CFG_FLOW_CTRL_NONE;
-	req.breaking = FT260_UART_CFG_BREAKING_NO;
-
 	ret = ft260_hid_feature_report_set(hdev, (u8 *)&req, sizeof(req));
 	if (ret < 0)
 		hid_err(hdev, "failed to change termios: %d\n", ret);
-- 
2.43.0

