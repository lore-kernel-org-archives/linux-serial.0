Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662759;
	b=v6Q2V2R5AqKyFKQVLwwJ0OSiXzLdhZ3FOATownxL61LQ2BMdU25XnHhVfGq54BIbdiCN
	 yFEa5oSorSGAdvrkx7AM+pT7ae5/7i5k7gKwWANRZ1IsB0LfCWisq5f+OKWwr8aHjbUFD
	 gCUNxbIX6iobif0zOouqMAkHypGzilkvlpBV10nT6vx2KsQdNR/ERLCnWCC6qpHINkA8x
	 XWukoizxf848tnddABH4bzfg9WxiaN1MaSZBfqhfTsKLOH8Ey4ZxvxxhfjI0UxHYfyyC+
	 +ZF7VUzmrtyVZZ7bM6xxy+Jjk5u7aj/oJs0p8RHmLy6ev5dkJwCcri82/LaJ03xlS7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662759;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=8ljWqDQt2iWp7c2DlonLIPKxdl9r46leqfocjEK4eyA=;
	b=IPQ8fmQGXWZowchbMxVQi2BwkiakXl06Im8ZE5yv2vnCj4at51USF2Fl2Civ5XSkuPfa
	 2/6Gqm+RDQxi7Ycd9AaORgkjmGO+rBtb90L5sL4BuGl0nqRny9FaoOejHN2S7vpuXgNef
	 WYa0n4byKzev9rW2f8uoOf25fNRJVElgB9I9yvO7e3M8Hv3ATmRIY776yVE1Lad47vocV
	 3kq5O21x/gHdhJeERVv2WzAFHzd2wzJqc5INmd0v2f+EdGE8rhdIR1LGdRnnS23pBFcNd
	 vcWKEE6fJXMbYp8CPf0uM9GJZRKnjiNq67PvsDezK2g5oNZidC1fPdgB4+YCIsB3xKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CZEDx2KQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CBC3606A33C;
	Mon,  7 Dec 2026 16:59:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CZEDx2KQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88EBD1F0093B;
	Mon,  7 Dec 2026 16:59:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796662758;
	bh=8ljWqDQt2iWp7c2DlonLIPKxdl9r46leqfocjEK4eyA=;
	h=From:To:Cc:Subject:Date;
	b=CZEDx2KQu0ZbUqQmEsWwO7ZyhnA81DEiIjEIay5NUH04WZXmL/wp+CjBG17IZpZhR
	 JARCRvrqotpN9ydYmg7/LSLiBubwY4ZOIVOluyO/SSY2EEGYGqC9kv6HMm0sDc2gl+
	 Mx5k7xLIcG1+gsSPKqfwcrOhTzevkJyhXPjErjM6q+BqAHPPymiY/TFRkcodFAqciT
	 7iL6EmfMH0BU/QialcUW7EM1ui/Vv8FmmZzcpGEN20llsmPkg2W+85pmlGdmaGqDlx
	 roOWfiw6V6AHxnL6ReLYEu3kDfjwMBZkvXwGnWtseRVuzB7VUYvXmL6uVbtMZM5s1z
	 m22FDsPN3p1lQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>,
	linux-arm-kernel@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Alan Cox <alan@redhat.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Dongliang Mu <dzm91@hust.edu.cn>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Hemanth Selam <hemanth.selam@gmail.com>,
	Ingo Molnar <mingo@elte.hu>,
	Jingchang Lu <b35083@freescale.com>,
	Jiri Slaby <jirislaby@kernel.org>,
	Ke Zhang <m202171830@hust.edu.cn>,
	linux-serial@vger.kernel.org,
	linux-snps-arc@lists.infradead.org,
	Michael Walle <michael@walle.cc>,
	Mika Westerberg <westeri@kernel.org>,
	Stefan Roese <sr@denx.de>,
	Vineet Gupta <vgupta@kernel.org>,
	Yegor Yefremov <yegorslists@googlemail.com>
Subject: [PATCH 00/10] serial: Fix 10 critical and high bugs across serial drivers
Date: Mon,  7 Dec 2026 16:58:17 +0000
Message-ID: <20261207165913.619240-1-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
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

These issues were reported by Sashiko.

This series addresses ten critical and high issues across ma35d1,
8250, fsl_lpuart, and arc_uart, grouped by driver.  The fixes cover
alias bounds, clock validation, IRQ locking and sysrq handling,
console section mismatches, IRQ hash locking, GPIO and DMA pointer
teardown, port array cleanup, and ARC UART removal and error paths.

Cc: "Ilpo Järvinen" <ilpo.jarvinen@linux.intel.com>
Cc: Alan Cox <alan@redhat.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Dongliang Mu <dzm91@hust.edu.cn>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Hemanth Selam <hemanth.selam@gmail.com>
Cc: Ingo Molnar <mingo@elte.hu>
Cc: Jacky Huang <ychuang3@nuvoton.com>
Cc: Jingchang Lu <b35083@freescale.com>
Cc: Jiri Slaby <jirislaby@kernel.org>
Cc: Ke Zhang <m202171830@hust.edu.cn>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-serial@vger.kernel.org
Cc: linux-snps-arc@lists.infradead.org
Cc: Michael Walle <michael@walle.cc>
Cc: Mika Westerberg <westeri@kernel.org>
Cc: Shan-Chun Hung <schung@nuvoton.com>
Cc: Stefan Roese <sr@denx.de>
Cc: Vineet Gupta <vgupta@kernel.org>
Cc: Yegor Yefremov <yegorslists@googlemail.com>

Lee Jones (10):
  serial: ma35d1: Validate serial alias index in ma35d1serial_probe()
  serial: ma35d1: Set and validate uartclk for port 0 in probe
  serial: ma35d1: Hold port lock across IRQ handler and fix sysrq
  serial: ma35d1: Remove __init from ma35d1serial_console_setup()
  serial: 8250: Hold hash_mutex across serial_link_irq_chain()
  serial: 8250: Clear uart->gpios on unregister and registration failure
  serial: fsl_lpuart: Clear DMA channel pointers in
    lpuart_dma_shutdown()
  serial: fsl_lpuart: Clear lpuart_ports entry on probe error and remove
  serial: arc_uart: Implement remove callback and clear membase on
    failure
  serial: arc_uart: Avoid storing ERR_PTR in port->membase

 drivers/tty/serial/8250/8250_core.c |  9 +++++++-
 drivers/tty/serial/arc_uart.c       | 29 +++++++++++++++++++------
 drivers/tty/serial/fsl_lpuart.c     | 10 +++++++--
 drivers/tty/serial/ma35d1_serial.c  | 33 ++++++++++++++++++-----------
 4 files changed, 60 insertions(+), 21 deletions(-)

-- 
2.56.1.915.g69d5ec7298-goog

