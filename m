Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662787;
	b=DHDz9CU2CUZgvK8xUIofLCkJdzcsF6PMqt9WL0BtPi6vqQTxdK6yfQ7TqRgf4X2B5z31
	 veuIrcOr73NAzQ6vVCorLIcuhyV0RUPJ+byTyEau6wAWfIuCMynQOMwwcqMxUBK/QUvAQ
	 MqJMxhO7mOBms98Bwu65+k41+evURZ5TAl1yv18MNtSa7cC/6bn0pvHJybOSGCvKfi06I
	 yaeQWAB+CXqYUU7GNvLp85VRGMxCpSWxQpzGv1CGI4Mwk3BwOZF6pj5PX6+8dUhfXNQHX
	 BHOQgo6jqb2JrexdM6VaTlVgrZbci68zTYl1hjrnv4Q5+vhiUw8lmpI8iUXJOJae/Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662787;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=rtiPkiHyPXBIxhC6W/eEdWFIfM+pM/rrdX6nTmSX8OU=;
	b=JOvbrOZTDzojmotAtQTd1DvxqcEFT7Slt+gZ908fVv+OP0UyjSV2KSJTiG3yI92l4+bP
	 g3VLL/X4PIHXV8FUnuZknzVkOxS8abknhrsOKHegDEqsua1VGhP+dUaEllQwPNgxZNEkG
	 C7JBWFNua5GmHuP45pjfcHwhwv9Put+L1pZFcuVBHc2PygjvbmC8dqhK0JOg4J/iHc/Qo
	 P8UTLUtAZfip4hljAmse+UC3IjT6Yk6y/M1IKkJlACH8SKWMRZmDiYSwzbngeZ+TY4TM0
	 vW/i3719pdy+EwsNmcLAyB/px6bXr3tQ3HbeGSV/QIG8ZsC9KL6EdgmIaO8NfqSq02A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hf6c+dht;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E766606A31F;
	Mon,  7 Dec 2026 16:59:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hf6c+dht
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6318D1F00A10;
	Mon,  7 Dec 2026 16:59:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796662787;
	bh=rtiPkiHyPXBIxhC6W/eEdWFIfM+pM/rrdX6nTmSX8OU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hf6c+dhtRiAilW+moXn6XiV7l4lVyLcnqCVzdeDCG9kgPpTvdwWMn53Ga5TxVUBlN
	 Yqrtu/Y7FsXkO2dwHMvfD+cgvdvBFaQkffkLRZu89rYsoCWIREECRHHfxLIdEwakdF
	 Ly6at3C1kJx7B1sWqhP+a0sE5k5rs5aQY9GXF728aNayMNHKkb63CJtoK8VRH1fd3R
	 W0BC4OisfDJKISq7FbaQcJB/7mRvqJkg8b2OARajS0KVLSi8tlhSbpCFiV5ZCBEQ6Z
	 T7CFJbuKd+LH0oyH8GW+HqY+n6ru7TvUkW2fFDlQIBrB/fF8Dmyfiq3wvUcdZc+OWB
	 GIILP1sRiIMXg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH 04/10] serial: ma35d1: Remove __init from ma35d1serial_console_setup()
Date: Mon,  7 Dec 2026 16:58:21 +0000
Message-ID: <20261207165913.619240-5-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261207165913.619240-1-lee@kernel.org>
References: <20261207165913.619240-1-lee@kernel.org>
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

ma35d1serial_console_setup() is referenced by the non-init
ma35d1serial_console structure and can be called after init memory has
been freed (for example on deferred probe or device rebind), resulting
in a section mismatch and potential crash.

Drop the __init annotation from ma35d1serial_console_setup().

Fixes: 930cbf92db01 ("tty: serial: Add Nuvoton ma35d1 serial driver support")
Closes: https://sashiko.dev/#/bug/linux-c90758b8-244f-47ff-b04c-05ddd653c1be
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/tty/serial/ma35d1_serial.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/tty/serial/ma35d1_serial.c b/drivers/tty/serial/ma35d1_serial.c
index b6af75ebe1b5..7625c89ad727 100644
--- a/drivers/tty/serial/ma35d1_serial.c
+++ b/drivers/tty/serial/ma35d1_serial.c
@@ -588,7 +588,7 @@ static void ma35d1serial_console_write(struct console *co, const char *s, u32 co
 		uart_port_unlock_irqrestore(&up->port, flags);
 }
 
-static int __init ma35d1serial_console_setup(struct console *co, char *options)
+static int ma35d1serial_console_setup(struct console *co, char *options)
 {
 	struct device_node *np;
 	struct uart_ma35d1_port *p;
-- 
2.56.1.915.g69d5ec7298-goog

