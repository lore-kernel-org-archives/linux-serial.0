Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797708279;
	b=zh2+7VTq5lAF/0KZGA9N9OOvw0oU7H9wTBkj7ZdLuPlwO/s3Y65rwVRAZB0FQrhnqEOn
	 a6HLGyIZzkHOaUTVGbx7ImSjlmSKB1cjdFfLqKdCJrcK2KyRE8dO/YT4IvtSxjooVUpGk
	 2EoI7sJGYD3s6pr200WUKEqqUGm5/iWObNyPwQMQ9NOyr7d9VJHB4g0bO4TvBodM1zWIG
	 2Vq5qWNlsCw2hUx5boBkKuU9m9o4pacrki5bs2fRNpwdo2DN+YOAlpyOSArg1d3R4mm07
	 dkYY2QybYfnYGTQ+pSE586iqI4GW0LPUZfH1dj+Bst08TzxOFa6lJbCERGgjMl6k+JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797708279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=wsl0BTXmpgV/KNLkTcK8NhA3SYT9NxtCiad4phjcAlY=;
	b=zckcfxD32Y6tjE9YDc7YDIIllXvKfd9LXjt7U3PYqmQz0Xxo2XSJsRAJVPm6kJbjWB4Z
	 ZZom0iRf0nhFLJGvc9AiQR4guuIhXYr6kj8HD+iXieMEmUmOc4Lm6xYnB+LfJog6dIEYJ
	 yOqkDZB3SIm1O6Canwm/vjghBui4ygs0NxNYB8/oNG67JosyGK9AMGwdoJxXzCyyGbDSo
	 sAcC3ql7H49iP66yAFvM5h2waDxI1f8xE3M7kRgvxB1X+pqYhV9ihvIenO63B+nlCN4h+
	 pxroIvYCP0/tlIURa4HT2a6WitA41LUWVqq8D6RJ7SRYtE2PWMFZwSWBDvKn64Mx3Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=v-m.hu;
	spf=pass smtp.mailfrom=v-m.hu;
	dkim=pass header.d=v-m.hu header.i=@v-m.hu header.a=rsa-sha256 header.s=google header.b=gQFlzLlH;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CC48606A332
	for <linux-serial@vger.kernel.org>; Sat, 19 Dec 2026 19:24:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CC48606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=v-m.hu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=v-m.hu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=v-m.hu header.i=@v-m.hu header.a=rsa-sha256 header.s=google header.b=gQFlzLlH
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso4334025e9.1
        for <linux-serial@vger.kernel.org>; Sat, 19 Dec 2026 11:24:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=v-m.hu; s=google; t=1797708277; x=1798313077; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wsl0BTXmpgV/KNLkTcK8NhA3SYT9NxtCiad4phjcAlY=;
        b=gQFlzLlHFni+HZ4ZuV8Aqx887eUgSSNlvb0QH6QB60KyV0I/s84n8xjrplFYGSvqfk
         06SRkexGIVW2bBPIFCgLfhzGrLWka+Ym110WatD1Ifh6A+AhAbC7EMuY8nkPKvavG8gk
         iqgIyopVz4uuF14Y24A1YR7CzR4Ox8+SgOkpJ5JE8xees2PiIbLgO8A3o15+f3eOGNpK
         ykhEFUy9KUxcg79i0vuNuyFTghihdKiUKSW4KB68u0pEc6bgSjSnGj2Y4+4a1E2nQn6C
         gOi9Ayjsh2wElCfSy3cTWjSEWyS//adQ+bGGG2WgvQf7bsfey2d0WgETZNvzDT2D3VXW
         2xlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797708277; x=1798313077;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wsl0BTXmpgV/KNLkTcK8NhA3SYT9NxtCiad4phjcAlY=;
        b=im2vHEcWf/txuGl0hpkGA1OcEQcSjIR9/w5s1nf09P7mdiQypoNDe09i5W6viDSyrM
         ypXb37Gj/1KTf1OLyMJEbpoTKt38e7i4zU0tkHBhmaK3lcD2/88VE5ys35m756MiwmdV
         6Lu1EMDNlAy+0IZOmfc9WYC1IzNLj/JB0EJoeXKA9bDzi/9XE0+HtITkteL+A04pYnPE
         jYwBmk3+IxHjNMyZfIdDBc/yULjiIz6oAy7GO9l4QvE5WMGpi78ssdYpSGiYJOKe1jXt
         obthXDsfQZ6uhhaN3D21btg5jQbMwWvfXRD7Cx2NdLwuw3/rWVJ7WPVMpENWzOzmXffl
         ceDg==
X-Gm-Message-State: AB4q+uG2v5SEcrwF5l1pAKQW69+mKffcMJ8Kqbnjkda7L5gAzF9z8DSE
	QcZCidr5Cmq/3bToZye4fZorxvKkx2xlnZf3uCkEFj5tMe42p9xyGWne2r3vLDNupLA=
X-Gm-Gg: AZFdTZdStFZQznHAGIa15vlPsxAaV7iFL/zP2j0ouN7i97CAPiN4qIEvpCR+eKCmrgK
	uNa2JCgqd9OUEfCw7LtcFabSvmjo2pQDQyokLH9AEkSkoSEUQBtN5CSQsgjO1IYDj+pimP0HkG4
	etvhQIFSSQNkCMQV105Iq6/ytJNhBvpDmshk7JC+pjEQFszZetGnIyw2noFCrh8uwkXXivD2iim
	mFWC7EHebLH5IOS+An5ykVUsFAdwyTwOYNyg7KALD0wmEENwKFjHERMHqfgA9Q7HU0Oys/+9sJL
	fZ4E9j0KkuXRxSKGF9sixCm7FA5P0IAJIfdGXDlS0paSPzSHP96n07uwHpbpTC0OfMW2lD0j8Y2
	2bTi4wiyAZskpdBWhEPZjDJc8cRaoxhhBmI4vabYb88POEHDofTGxiJFBJIx3nOKgM3hbqpiy0W
	wUrThT8V/0oon12uxMpkiRopwc+RfK0KXTQcng/egTjs0A19IeL5jHxnlV6Jr4nKenjgiVNi0Vr
	pRob7y1UeAtyZbP+NnvATjzs9F+YWLvtJLLqYNlm28kC03vTV1bG3ln6q3C5G0OeLNXXxZEa47R
	w1qmcZXaf56DHAqUud/D0JNKbPyWHZuw88ig7joXz1BUq7HSdIxTDsk37xi/fJRsHKSORjkN1yw
	tTvqOy+ZyBydD54Jud41FeLrCIGYfoh2vTIdbD1HCr4gJxUUI
X-Received: by 2002:a05:600c:46ce:b0:4a2:59:f568 with SMTP id 5b1f17b1804b1-4bdb28b6f31mr43574495e9.14.1797708276529;
        Sat, 19 Dec 2026 11:24:36 -0800 (PST)
Received: from localhost.localdomain (adslc3e4e722.fixip.t-online.hu. [195.228.231.34])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef44748f1dsm3599496f8f.21.2026.12.19.11.24.35
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 11:24:36 -0800 (PST)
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
Subject: [RFC PATCH v3 0/2] serial: 8250: enable auto flow control for XScale UARTs
Date: Sat, 19 Dec 2026 20:24:31 +0100
Message-ID: <20261219192433.98708-1-varadi@v-m.hu>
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
Patch 2 adds the capability.

Patch 1 is new in v3. The Sashiko AI review of v2 pointed out that
serial8250_set_afe() enables auto flow control even when RTS/CTS are
GPIOs, which can stop the transmitter if the native CTS pin is unused.
This applies to every port with UART_CAP_AFE, not only XScale, so it is
a separate fix that comes first. It was found by reading the code and
was build-tested only.

Changes in v3:
- New patch 1: do not set UART_MCR_AFE when RTS or CTS is a GPIO
  (reported by the Sashiko AI review of v2).
- Patch 2: changelog notes that GPIO-based RTS/CTS ports are not
  affected; code unchanged. Rebased on current tty-next.

Changes in v2:
- Also set UART_CAP_AFE in the XScale branch of autoconfig_16550a()
  (reported by the Sashiko AI review of v1).

v2: https://lore.kernel.org/r/20261214133342.69714-1-varadi@v-m.hu
v1: https://lore.kernel.org/r/20261214095959.40902-1-varadi@v-m.hu

The series was prepared with the help of an AI coding assistant
(Claude, Anthropic); the submitter reviewed the result.

Imre Váradi (2):
  serial: 8250: do not enable auto flow control when RTS/CTS are GPIOs
  serial: 8250: enable auto flow control for XScale UARTs

 drivers/tty/serial/8250/8250_port.c | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)


base-commit: c8b3ebc879ac946457c9c316eec02c249f79c07d
-- 
2.47.3

