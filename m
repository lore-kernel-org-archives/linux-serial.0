Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798553998;
	b=DOSK6aSoVCMzWzBHR5khgvyQjY2/RJp2rPehUEEeYKDjyznUzZnli+Egg/5ANMFCa/hX
	 1YJw97D92Dit+/zpV/En/CQzwO118taHu2PAM/gRoVBG+1/Yt9aaebBVkHJ2dG/sLxfKg
	 Gb5w53B+stOGzy8WeBmGKv+wQ6bG3RtP2XfTEZl7s9CgAyXJn55AZXRzXk3ILR5nKQM6T
	 7pf2w/9ozAWK01SZFgHCFRaiBlNE4/vgalz7UNTUWvTK6m7UVhDo9ZHpw6lytV8UBwiDP
	 SRaIhvxFiuyp1htlhJWaTP65aseNo37mE7IPp0D6YINRy0xkoOetQVrTCdG1UaXtnsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798553998;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=MP5V2FJmIK4ByFNyXCSb7OrgM4bnXgqlZ0eLcBalIm8=;
	b=eYSahkkbiJ/1kkbZ6cRUdZsgzA86JZR5Z02iMoJzC0AnKeEq2BrUTeFBDaIoVV7M2H4m
	 y//cHWxekRHV4ONrpPQkCGj0TKM1jmK/e0y0FpHWl+T9hWgFxWYUOdf8MbcWTx/FlM6Tv
	 gk3oGponKfy7lw1D4ZdKjHnz2MhgEz07ddoL3UfrPM5egaxVIaB6Y7ypY4TXQwiX4T0Dx
	 jNGI0bbfrlYrlrtvAJ+9wNAq0Cv2kLu545Rg8GbvRA+T55tw2UTxVIB/oOT8mtW4WAAX3
	 Npu3giJzm8weD4pz1NAhbyWtIKvAoOjr0vPEgppGyENoFLupaRrbCkKuM7ll2efy4/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PM1pXboI;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 115F9606A31F
	for <linux-serial@vger.kernel.org>; Tue, 29 Dec 2026 14:19:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 115F9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PM1pXboI
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so41561685e9.1
        for <linux-serial@vger.kernel.org>; Tue, 29 Dec 2026 06:19:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798553995; x=1799158795; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MP5V2FJmIK4ByFNyXCSb7OrgM4bnXgqlZ0eLcBalIm8=;
        b=PM1pXboIHON/aqjWmpASKn3d7VCw46ZeFoxnyDBBpzBevXfCx2b68BXxU4O8NzOPXE
         rEhMIgy91KMU3noARZVc/aQfm0IE0np4V4g3uhJ4Ex4IKB1b4BDcMbcchsN9vXy0Mir5
         iS1f7MB+bexL3a4v3CzK5Y5d+SY9SVhH1F1u+48D7aFTABO9cauEFrAcR6UMY0mCridh
         Vu99p7XdUM1DgxgheioJGg+sX/OI11FqYI01hvxEoilp51/W8on2jl7hPyFLfRyh+C9f
         eYmWjp8vthRoHOohhJ1P8Yrgth/67SbfOz83xH3ov9Y/+NXO3wdRJAmySCUZhV6f+x7B
         7dfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798553995; x=1799158795;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MP5V2FJmIK4ByFNyXCSb7OrgM4bnXgqlZ0eLcBalIm8=;
        b=e2kA68fvzReg7+1Nrxf24Tlm3DIhnLvYVwQDkIDszPxTh/qya9MFEucvb3dQNPtFOy
         iAX7Am5pekgPVXovt7pNkg6BsolV/KZ0WSKtSE8xTmSflwmwv9NJNzCcyWlxFz37Y4Hr
         0o6biGPKvoMQn4p7iatWSxIT1FNz+jhUOi9R/U/AEJhhqwGLg8oYuoPMphBYOHB6M7Ke
         XDkZsW+2AIjUb8grYkYd9Jo4W6AgYa8mcIwkxHKl/7JOJYaCtq2WNfPjUu10cbRWMvlv
         S4DLrEbfPOiKMuXGhd6NnW4+ye+MXDvwB/Q2C2geYLBjtaLi7TdWMgQUlMRcxmeusqyY
         lOPQ==
X-Gm-Message-State: AB4q+uG3rnKXtHIvvuasaV1K7GuYJ8JogrDGE4llly0GBrmWiFAhQefL
	aJbxDHxtjRfI20MXDehT5I9/0fe557gUg1DY1Mne4aoKfm2tliDL7k+G
X-Gm-Gg: AZFdTZdm5wkJRGpTBsZPjWedbfqhF0h2hexDsdO6NIk3a0I/briaPhn3TMBAR24enVL
	CRNwQj4bVQXRVfNJXYMn9gcszhdWtH1YtGbsev1a1DABfczc6qM6g/f6R+Z5XACQwjKtnKcmKFL
	smGbrkdlTOd0TC1kr/t4xxJzdxAMGMj6fL7fUA/ntq6RbstoNEiWGpNCPtJ22aqoIFklmep04Tv
	9DFCca8kWYfalLxqCmBUx3i11CBjFIUsv8y86oWD8chkKKIDz0lxysJ8hcqMbc/C2zjGasg7EJx
	BDNeDN+FMR10LWR/oXaZNwG6pdHhwQ5ylN9gIFQNefYhW901RGmeTj1Aik7/7jmsky3y4/6Do2o
	755NjL9ZFMTpy936g46fWgOq1jI2Rhdm2RxMhImR4CSMFVKOCYJoQOPTzVBl3WuOe/xEhdSdc/l
	2d11Txm15UNRUPBQ8EDOp8ZMm6FEP8mDAr6vf78fVJHYmkAWfodPioJyzonkj37Ls2rSXzZvWSR
	H0lSIKTYrcnr4TKKV3C+2OPESat3X69jFRaUZR862kcuGtJhBrLpA/AOeaPLCaNMjVc/s5g6u5f
	jss8+o1jm2jjk342kJGuaFYKKD2TF8sflhOv/MpPL39un2BCvCDaaHe/epgqFEiVDBkuaunabGR
	lqbMMEG5tCst6jd95QD9EvhTSmBZZbNMMYFXOjnRCHRzBljprAHzhNRDlKZtoE/iw49t/GDwSAs
	c2k9nLBDmVRWSLF0v3l2gcJbC8W4QHdfC6H0dl
X-Received: by 2002:a05:600d:8492:b0:4bd:cccd:44f with SMTP id 5b1f17b1804b1-4bdcf8b8a7amr241635915e9.28.1798553995242;
        Tue, 29 Dec 2026 06:19:55 -0800 (PST)
Received: from MYL150-3871.blob.core.windows.net (57.11.28.93.rev.sfr.net. [93.28.11.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2a5171sm953391565e9.2.2026.12.29.06.19.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:19:54 -0800 (PST)
From: Nicolas Thibert <nithibert@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Heiko Schocher <hs@denx.de>,
	stable@vger.kernel.org,
	Michael Uray <code@uray.io>
Subject: [PATCH v5 0/2] serial: 8250_of: set UART_CAP_NOTEMT for the RS485 emulation
Date: Tue, 29 Dec 2026 15:19:44 +0100
Message-Id: <20261229141946.941129-1-nithibert@gmail.com>
X-Mailer: git-send-email 2.34.1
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

8250_of uses the software RS485 emulation, but a 16550 has no interrupt
on TEMT, so the RS485 direction line can stay asserted after a
transmission. Patch 2 sets UART_CAP_NOTEMT, as 8250_dw does.

v4 set the flag from the rs485_config callback, which writes
up->capabilities on a live port on every TIOCSRS485, while
serial8250_rpm_get() reads it without the port lock (from the em485 stop
timer, for example): a data race reported by the Sashiko review. v5 sets
the flag in the probe, before the port is registered. To keep the port
type defaults (UART_CAP_FIFO on a 16550A without a fifo-size property),
patch 1 adds a helper that returns them.

Michael Uray tested v4 on another QCA9531 board [1] and tried a
probe-time variant that sets UART_CAP_FIFO | UART_CAP_NOTEMT for
PORT_16550A. v5 follows the same idea for every port type handled by
8250_of, through the helper. As the code changed, I did not carry his
Tested-by.

Michael also saw 2 missed 180 ms deadlines out of 300 when a console
shared the UART, with one write plus tcdrain() taking 256 ms. I could not
reproduce it with the console on ttynull: 15000 requests out of 15000 at
9600 8N1 were answered within 180 ms, the longest write plus tcdrain()
took 31 ms, and the direction GPIO was low after every transaction.

v5:
- Set UART_CAP_NOTEMT in the probe, before the port is registered,
  instead of from the rs485_config callback, which changed the
  capabilities of a live port (reported by the Sashiko review).
- Add serial8250_type_capabilities() to start from the port type
  defaults when the device tree set no capability.
- TIOCSERCONFIG resets the capabilities, as it already does for
  UART_CAP_FIFO and UART_CAP_AFE set from the device tree.

v4: https://lore.kernel.org/r/20261208152059.1280771-1-nithibert@gmail.com
v3: https://lore.kernel.org/r/20261207155924.1192573-1-nithibert@gmail.com
v2: https://lore.kernel.org/r/20261202111032.981532-1-nithibert@gmail.com

[1] https://lore.kernel.org/r/20261220212704.5dc4517e43a9@uray.io

Nicolas Thibert (2):
  serial: 8250: add serial8250_type_capabilities()
  serial: 8250_of: set UART_CAP_NOTEMT for the RS485 emulation

 drivers/tty/serial/8250/8250.h      |  1 +
 drivers/tty/serial/8250/8250_of.c   | 10 ++++++++++
 drivers/tty/serial/8250/8250_port.c | 17 +++++++++++++++++
 3 files changed, 28 insertions(+)


base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
-- 
2.34.1

