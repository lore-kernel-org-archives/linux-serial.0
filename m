Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720928;
	b=U9JL92lKhcQzw1AsYhgohvft7E7SDvVaWadesEw5Xn/FwaHWpWb2WI6dV+3N3rm5L3wC
	 CedaWxHNWREWYruaSRz8gdXAHhgbNB2UYpg56bfq61tDk89St83m5n0YYlg3beQedEXrg
	 66BZwThmQhG8LhTb8dsd7A2QihbFfjOeI3IPHq5QT08is7qdzqr7ou6iRQ5HJLd0VK/qx
	 ArwM/liY9yj1TuukWBTkGOV1D1Nl7FNhHoT5Vf4ySDmmmcEng5CqSU3zr90O2at7C4hrZ
	 S3X2baeGTikfd9yp094iWEXt+JMBWhkTRYciZx59TUpWeu8elZr8Ipq3GEqWzXIXhuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720928;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=XidhviJ8FCsgO1+C1FKVhkJLeGgU5qW5zykH29FaZ5s=;
	b=WCfxXMpe/u9s/zkkvivb/8e7Nx92nFiNVJnc+9bTstQM+EwkPXhBuw6ckk9Ci01aoltO
	 5ofFrqiyIT3EnhwsCVEl4EoboWeYd45iSg+p94vdXkSxcYFmSUsvDWDvoFL0ADrnotnai
	 IPe2YUyfrbMU793G0eiohKQTT3rfsSzkl4BjZrXw/0qBd6SmiTmQc7+LiW+ZJItTniZjZ
	 Trg/ViHAWXwWebo7fMansFI9qG0nEY96rYlpVX3A8XuDcLx0WiNsfIjG1imWGhHt+cZZU
	 PLDMPg4pdmxNuKsx7rkgoFYt1nlplcUcudcQOPLHG/nRxGa0fA+gd6Cpt5RBexUJR4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=v-m.hu;
	spf=pass smtp.mailfrom=v-m.hu;
	dkim=pass header.d=v-m.hu header.i=@v-m.hu header.a=rsa-sha256 header.s=google header.b=LF+i9Z6U;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 045A3606A333
	for <linux-serial@vger.kernel.org>; Sat, 19 Dec 2026 22:55:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 045A3606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=v-m.hu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=v-m.hu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=v-m.hu header.i=@v-m.hu header.a=rsa-sha256 header.s=google header.b=LF+i9Z6U
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd8494aa62so27118745e9.2
        for <linux-serial@vger.kernel.org>; Sat, 19 Dec 2026 14:55:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=v-m.hu; s=google; t=1797720926; x=1798325726; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XidhviJ8FCsgO1+C1FKVhkJLeGgU5qW5zykH29FaZ5s=;
        b=LF+i9Z6U54ZbROzqgTW4jcLpzuJv3rMJ2LaP/GOGjFyYa1aqBtaugUkEtvPB2uwTbr
         l/9NTGd4NLGjsgfTWok6DZKzk4vSORzjkzrcLZ8DCaxEJe40DP2MOlmxEIzc7tekwbZw
         cCCd0bM50/grTJZZCf3cJIycm89LkxePnFe9Gcr+lsZJ++FBARG0qgW21o2MqFMzIi5Q
         vr/Cnv/+mRag6EUzF4Ukn23WKJdeCxFtxL1qoznwgbkSsRqYLhv/pII4Lg8OKwxNsYW4
         av7sPKgrttNhpRWsgcsuv5CaQTf0B+2XQXfPBRDWNVyC4UiMasaCNKL7/onMWtTbdLL1
         1SYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720926; x=1798325726;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XidhviJ8FCsgO1+C1FKVhkJLeGgU5qW5zykH29FaZ5s=;
        b=z3irua8U9AeBs+m4Yip43U8Fokuhod/Wtn0aKxrFs761AQUuXFwVJR+0VQjHeJOj/Z
         2HCvxwWiRSPBL4Pdprh33yWaqCyFrxvk4OHJpJqJ7FW4dCwjd5GlVAXvrOe3Fo0D/W9/
         SuB4nFXbL0ResetFbWcxXTH6Fk6l/FUctZPhjeH2Vs1jiVGLJYYH9nbj9I0iVjW8po59
         v+iPkBY3R39e/VjDv9LOShJx8DY2qIGumqDQ2zbbGqHd8ZTjT9eT/CnuIbFadsRJFI29
         Bp5DSsq1JViLLPt2g6aDEwYu60ZiaI+2oD7a68RVPYOGDQjxewceiOCjdYDjYSo3uRYq
         jPkw==
X-Gm-Message-State: AB4q+uF250cEHnsNjzhMUwd5ItXeBvZPMQA4HvRa5h/rmULTIwfw8vpG
	hWJ1iuBPKEoIAm2V29hdSaxqSm2yE4pdzXuXXt3282H8WbRxiMWjPiCEtUvRCY3YlJ8DZ/r7480
	agXfmMUawPA==
X-Gm-Gg: AZFdTZe0keiiRR+DtfBN+fS7wEJGmftoQHwxxfvCXT7ryLODdj4coZ1/Si9K+W3SUxG
	SvyJy+eNi2KDQ6wkxuJ4gpPsqS1Kg5doGMv3d9CHrpNC8B6OEHFxeYEtIOLL2hFxqcrXcH0Bkc8
	AIp6r7nxYRuciajVblqb5e59RZVIjDEtfO8ZV0sdX4MQDvp5+O5p9rEVxXgCeZHahzsfLOQ+XsU
	c+dhwCXGSy3a0zjRqp0DVisI0yFyrDQrVskVzO2Lc+urFWR77zfOsuF74aRJFqJycPSHGyVTsmX
	I0Shmyy6v7bEmudnZeBEHeXSc1qtcnWwwtBeIuZuZKWmkYbMIiSsWa99tuewZU11bn00sROJyhG
	UX0Dgb3i0nkf1SjeVcpgn334PQTcMTOtuNQzdPd4974JFzNSsLTHicquKdXK9H/67/+Q1QerzG4
	QHvQSueRy3/HOjOmGAKAxPvYwXQB3l+K2Ja4prScaOL650P2ZIcwskHmieqdF3n73aui6rN5G86
	z8RAlcnb8KU21ch5u3QSpYMj2b7YICU2DroRC4dKF0HZEHZ8s45QcIFBsh2jm6NYDLCJZ2gSNQ2
	01DboP7vIf+LFH9fNLzkrmtVkhP7v3tGzf0u72YdZTlehewUeriA+MuACBQsJAAG/mYc0F4cXFK
	a1MZ3Wi0RH/stMTv4qRA3gYYSCILqvOCHFcQNR7yEFx+7JN8mk50QS+CYcTb/AByn3G4EOQ==
X-Received: by 2002:a05:600c:1992:b0:4bd:84ee:f6c7 with SMTP id 5b1f17b1804b1-4bdb256baa0mr50124675e9.29.1797720926159;
        Sat, 19 Dec 2026 14:55:26 -0800 (PST)
Received: from localhost.localdomain (adslc3e4e722.fixip.t-online.hu. [195.228.231.34])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e934bsm97714425e9.3.2026.12.19.14.55.25
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 14:55:25 -0800 (PST)
From: =?UTF-8?q?Imre=20V=C3=A1radi?= <varadi@v-m.hu>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Yegor Yefremov <yegorslists@googlemail.com>,
	Stefan Roese <sr@denx.de>,
	Yixun Lan <dlan@kernel.org>,
	spacemit@lists.linux.dev
Subject: [RFC PATCH v4 0/3] serial: 8250: enable auto flow control for XScale UARTs
Date: Sat, 19 Dec 2026 23:55:19 +0100
Message-ID: <20261219225522.14866-1-varadi@v-m.hu>
X-Mailer: git-send-email 2.54.0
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

The 8250 core never enables MCR-based auto flow control on XScale-type
UARTs (PXA, MMP, SpacemiT K1), because uart_config[PORT_XSCALE] lacks
UART_CAP_AFE. On an Orange Pi RV2 (SpacemiT K1) this causes RX overruns
on the Bluetooth UART and a failed Bluetooth setup (10 of 36 boots).
Patch 3 adds the capability.

Patches 1 and 2 are fixes that patch 3 depends on, found by the Sashiko
AI review of v2 and v3:

- Patch 2 (new in v3) leaves UART_MCR_AFE clear when RTS or CTS is a
  GPIO, because hardware auto-CTS on an unused native CTS pin can stop
  the transmitter.
- Patch 1 (new in v4) makes the DesignWare driver set UPSTAT_AUTOCTS
  only when UART_MCR_AFE is set. Before, it set the flag for every
  CRTSCTS request, so with AFE off the serial core skipped software CTS
  flow control too. That already affects DesignWare ports without
  UART_CAP_AFE, and patch 2 would extend it to DesignWare ports with GPIO
  modem lines.

Both were found by reading the code and were build-tested only.

Other users of UPSTAT_AUTOCTS/UPSTAT_AUTORTS and UART_MCR_AFE in
drivers/tty/serial/8250/ were checked. 8250_omap, 8250_mxpcie and
8250_bcm2835aux manage the flags together with their own flow control
setup. 8250_lpss and the sunxi variant of 8250_dw go through
dw8250_do_set_termios() and are covered by patch 1. 8250_bcm7271 sets
UPSTAT_AUTOCTS when UART_MCR_AFE is set but never clears it; this series
does not change that.

Question for reviewers: patch 2 also turns AFE off when only RTS is a
GPIO and CTS is the native pin (e.g. uart2 of rk3399-puma-haikou has
rts-gpios only). CTS is then handled in software through the modem
status interrupt instead of by hardware auto-CTS. Keeping AFE in that
case would only need the CTS check, as auto-RTS would then drive only
the unused native RTS pin. I followed omap_8250_set_termios(), which
checks both lines, but can switch to a CTS-only check if that is
preferred.

Changes in v4:
- New patch 1: set UPSTAT_AUTOCTS in dw8250_do_set_termios() only when
  UART_MCR_AFE is set (reported by the Sashiko AI review of v3).
- Patch 2: changelog notes the dependency on patch 1 and the RTS-only
  case; code unchanged.
- Patch 3: unchanged.

Changes in v3:
- New patch (now 2): do not set UART_MCR_AFE when RTS or CTS is a GPIO
  (reported by the Sashiko AI review of v2).
- XScale patch: changelog notes that GPIO-based RTS/CTS ports are not
  affected; code unchanged. Rebased on current tty-next.

Changes in v2:
- Also set UART_CAP_AFE in the XScale branch of autoconfig_16550a()
  (reported by the Sashiko AI review of v1).

v3: https://lore.kernel.org/r/20261219192433.98708-1-varadi@v-m.hu
v2: https://lore.kernel.org/r/20261214133342.69714-1-varadi@v-m.hu
v1: https://lore.kernel.org/r/20261214095959.40902-1-varadi@v-m.hu

The series was prepared with the help of an AI coding assistant
(Claude, Anthropic); the submitter reviewed the result.

Imre Váradi (3):
  serial: 8250_dw: set UPSTAT_AUTOCTS only when auto flow control is on
  serial: 8250: do not enable auto flow control when RTS/CTS are GPIOs
  serial: 8250: enable auto flow control for XScale UARTs

 drivers/tty/serial/8250/8250_dwlib.c | 17 ++++++++++++++---
 drivers/tty/serial/8250/8250_port.c  | 16 +++++++++++++---
 2 files changed, 27 insertions(+), 6 deletions(-)


base-commit: c8b3ebc879ac946457c9c316eec02c249f79c07d
-- 
2.47.3

