Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797996759;
	b=0DaJL0SDBBsWxHJjjF9vqGXxSXPL+m8R2SZ+yxcrlW66K9FEJ0MUjMkWEttGDPsBmDH+
	 bAefP2CbUjRlqUzTewOFOYiUf/pn9Yey6f0OteBZjLu7QPP4i5Xha2nH8UucZDlL51kG/
	 Cq7mY4/pzbB+5XIAsDxxD/YRrHlPmvKhIBLSPtPBcB7zkjstjajmStU7kkXCeRmoGBTXz
	 JTaV5MV4tuHY79p3VKXEBwF6HR4Fj5mcycHedy/HO5+ofvkgOm5EvYJtxWnlKXQaU1+Gw
	 ZR1pbgYd6m7B0f6SrMriW+K3GaAqj1YKq8KiiSM4anBhRYLFrYi5omgkqTRSeffpjcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=hbXaFvzh1o4zcSa3cSw9PqZJZ5Z9JoDJ0qzrGAGKsOw=;
	b=TB+E+eIoQyeR+OuaT6cN83rghn+Yt/H+XcPkXExzTHJRt4RYkMmfksRuHaR1VvxX+R/+
	 ccpEi+4GbncsIXQaIrqoZBRrm6Fe07Vzbj2/d+NlvpxF7lDf6v/3JkRwr1hxo2VigXBiB
	 M1q042dCA+eJWcLeUprsVspNqa1Ni5Z+NEfxaG0ymIT0uR0fc3ZH0rL9IAhRjLBi/xihQ
	 sIE3J7xJGdIt3V6EF2w16e8O1yx9HkIuWmecVeqOeo+kEqhwCOPkmrpUpy0vIegv4OXLM
	 9tTbTFRQhtVbkAo6T3cfmQVSespJhyahBkRD3jenHLRce37LA6Kgj9klGrmi58nc1zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wjJ1mEuD;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A71F7606B9C4
	for <linux-serial@vger.kernel.org>; Wed, 23 Dec 2026 03:32:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A71F7606B9C4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wjJ1mEuD
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-86672d0af34so639369a34.3
        for <linux-serial@vger.kernel.org>; Tue, 22 Dec 2026 19:32:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797996756; x=1798601556; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hbXaFvzh1o4zcSa3cSw9PqZJZ5Z9JoDJ0qzrGAGKsOw=;
        b=wjJ1mEuDJYwydiNXBhE7c5nQRP2N+M8Uc6lbrdxBKNC0YOdcW382+tluMh3iI0jMrr
         ojQPmQzBaBYBBM63PPKVC38Czu03Zvr0q9Tnc9ytdab2Wq8/tC/055jzqk6NySqMLcCG
         vq622pbeo00xlCOrbMtWd0TnsBjiH3EzHGylMUnIVqhWBRmANDGij3aCtqX3Lx8TCiM4
         cXMQJfj3h5TqsFbY+TR77ZIeGNT0qkgzsU3JYiK0tX7hwrg7Td75gEHf2LAitkZyt74o
         /lY4SCGRTjBwNlkpAU8K9xfa6E7Q2EgXSFFTGT4Po3I/POza37G5TEQRMkgmPzJTe/iv
         6nMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797996756; x=1798601556;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hbXaFvzh1o4zcSa3cSw9PqZJZ5Z9JoDJ0qzrGAGKsOw=;
        b=t5bBI1lMBogBELDc2Cszl6OHEHjMbqMpOk/yAAur91jIRz/Cgw4kwilc42TIAOsW4R
         lIZMLucQKLKe3KgrWtVzyY0HNRzWlFgczxMCAOa8Z5Llpv8ejVi3N6PgiXxKS8nf1EWQ
         7aPtOCGVzrFcZ/QL8czAFVC9eLTYEUbTYsTh3Xa7xdAl5Pjbd7ku970VAO+8a+8D1iCa
         B9yYtFa4x37K1UUH7vkqxSJL+g2oxR63Ve5Wiys9cMLrGHFhu4UGrQ9ouTzxUj1cM20f
         E1ozwHPyHe1M9vTJdLfhBNq2rb16bxJJkGPNSOSPsKMcdZb+RKVF09TRSC9hegFSvNXL
         srJw==
X-Gm-Message-State: AB4q+uH6WR80SMfAsG8GE7WPraAldZSa0yDlN8AmZQpzetf9m38KdpMX
	hXtPkbCGBF/UaW6HyWdtao9qR/EXJXbK53O/FK4KsXkhKsjnivBXFHzt
X-Gm-Gg: AZFdTZduHZcMSPYQthDJuTOuIx8dkxp+fSXPm+SV70mJhBQT+zP+bM0HkGQmIamnApf
	vKnrAdy4Cd/BIfYDt4Y32v/5mmAsvHQjKXVcdiUs+DTUP+6UvmLs3RjXNWsIVpAv5szVwhdISyW
	IHo13CcjHJe06PH4W3QGdRYPQi/FC0hI4tvDE3aMbYEqxppyTXzIQ1069jooBDBaObYJfh2WXJP
	jUbeHoaYh887UprA03RZwMUzh6Z9lLxsgwp8cIm5xu1DJpyLwVN19aKp8cjKhdPZM6ZHZhcATlb
	+e6dLJ/07icnRjeCDICb3coV7i3kvkYSkFJGjYBNhkTSNBerAXfuLUVBBBzS6ljkPO/I7vlru5L
	HRyTo8lrGXvmeGM5E0UTbshbQrGJM/Wr8kAjdFN1j72FwGG+GdAlLQintD9Et3PnacY1D5+q2sb
	bJdW+VeesGveOIDZ1z72wcVy/INsfmPCRTkkbbFGWIxmCe0Bkx/cpqGglVE8c8cuwFiCQj25XyF
	JLXue5oQOgLolDowKvp6yc0K21BP+isjioBw4UNkEHqAvxVaqx3kMWVzKzf7Vu2xJ0I3ZNLkHL9
	JpD0kSuVLqp6rJiUrcvOdFV5jCw8HeBtqQ1vE3Ts+dn+LWYO4+wea2pZVP9dUBclCStUd232a5M
	K1SiKgHdK9sd3xXYAJ0InWGofn5mB9koySoPOw9y0E7fxxu4+B/K6rgzL75f0HIwVgKkAZw12Ob
	naY1CBR/l53RjQBtxxfPvx4+TPjRlxzFpwgwA2+14nDY2ZL81DzxduhgIwrKCPEERd28c6/R+g4
	/U=
X-Received: by 2002:a05:6830:2646:b0:866:5e6a:95bc with SMTP id 46e09a7af769-8668408d43dmr3733297a34.22.1797996756436;
        Tue, 22 Dec 2026 19:32:36 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1ab624sm12978470a34.4.2026.12.22.19.32.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:32:35 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 22 Dec 2026 20:32:07 -0700
Subject: [PATCH v19 25/26] serial: 8250: propagate suspend errors across
 bus and platform drivers
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261222-submit-serial-8250-dma-cancel-v1-v19-25-40097e38d7bc@gmail.com>
References: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
In-Reply-To: <20261222-submit-serial-8250-dma-cancel-v1-v19-0-40097e38d7bc@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Ray Jui <ray.jui@broadcom.com>, Scott Branden <scott.branden@broadcom.com>, 
 Al Cooper <alcooperx@gmail.com>, Thierry Reding <thierry.reding@gmail.com>, 
 Jonathan Hunter <jonathanh@nvidia.com>, 
 Kunihiko Hayashi <hayashi.kunihiko@socionext.com>, 
 Masami Hiramatsu <mhiramat@kernel.org>, 
 Kumaravel Thiagarajan <kumaravel.thiagarajan@microchip.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 linux-rpi-kernel@lists.infradead.org, linux-tegra@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Tony Lindgren <tony@atomide.com>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>
X-Mailer: b4 0.17-dev

serial8250_suspend_port() and pciserial_suspend_ports() currently
discard the return value of uart_suspend_port(). If a port rejects
suspend, multiport PCI, PCMCIA and 8250_platform drivers still suspend
the remaining ports and tear down the device, and platform drivers
still disable clocks and sleep pinctrl. In addition, a PCI, PNP,
PCMCIA or 8250_platform slot reassigned after TIOCSSERIAL can be
suspended or removed by its old driver.

Return the error from serial8250_suspend_port() (restoring console
canary and modem-status irq_work on failure) and from
pciserial_suspend_ports(). Add owned-port helpers for suspend, resume
and unregister under serial8250_slot_mutex so PCI, Exar, PCI1xxxx,
PNP, PCMCIA and 8250_platform verify slot ownership before acting on a
port, resume earlier ports in reverse order and skip board teardown or
wake-register updates if any port rejects suspend.

Propagate serial8250_suspend_port() errors in the 8250 platform
drivers before disabling clocks or switching pinctrl states, and
restore saved RTS state in 8250_bcm7271 on error.

Cc: "Ilpo Järvinen" <ilpo.jarvinen@linux.intel.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Ray Jui <ray.jui@broadcom.com>
Cc: Scott Branden <scott.branden@broadcom.com>
Cc: Al Cooper <alcooperx@gmail.com>
Cc: Thierry Reding <thierry.reding@gmail.com>
Cc: Jonathan Hunter <jonathanh@nvidia.com>
Cc: Kunihiko Hayashi <hayashi.kunihiko@socionext.com>
Cc: Masami Hiramatsu <mhiramat@kernel.org>
Cc: Kumaravel Thiagarajan <kumaravel.thiagarajan@microchip.com>
Cc: Matthias Brugger <matthias.bgg@gmail.com>
Cc: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-rpi-kernel@lists.infradead.org
Cc: linux-tegra@vger.kernel.org
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-mediatek@lists.infradead.org
Cc: Tony Lindgren <tony@atomide.com>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250.h            |  3 ++
 drivers/tty/serial/8250/8250_bcm2835aux.c |  5 ++-
 drivers/tty/serial/8250/8250_bcm7271.c    |  8 +++-
 drivers/tty/serial/8250/8250_core.c       | 65 +++++++++++++++++++++++--------
 drivers/tty/serial/8250/8250_dw.c         |  4 +-
 drivers/tty/serial/8250/8250_exar.c       | 15 +++++--
 drivers/tty/serial/8250/8250_loongson.c   |  5 ++-
 drivers/tty/serial/8250/8250_mtk.c        |  4 +-
 drivers/tty/serial/8250/8250_of.c         |  5 ++-
 drivers/tty/serial/8250/8250_omap.c       |  6 ++-
 drivers/tty/serial/8250/8250_pci.c        | 30 +++++++-------
 drivers/tty/serial/8250/8250_pci1xxxx.c   | 44 ++++++++++++++-------
 drivers/tty/serial/8250/8250_platform.c   | 35 ++++++++---------
 drivers/tty/serial/8250/8250_pnp.c        |  7 ++--
 drivers/tty/serial/8250/8250_pxa.c        |  4 +-
 drivers/tty/serial/8250/8250_tegra.c      |  5 ++-
 drivers/tty/serial/8250/8250_uniphier.c   |  5 ++-
 drivers/tty/serial/8250/serial_cs.c       | 19 ++++++---
 include/linux/8250_pci.h                  |  2 +-
 include/linux/serial_8250.h               |  4 +-
 20 files changed, 182 insertions(+), 93 deletions(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 4b438dd06bd5..f6fec46cd1d8 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -368,6 +368,9 @@ static inline bool serial8250_clear_THRI(struct uart_8250_port *up)
 
 struct uart_8250_port *serial8250_setup_port(int index);
 struct uart_8250_port *serial8250_get_port(int line);
+int serial8250_suspend_owned_port(struct uart_8250_port *up, struct device *dev);
+void serial8250_resume_owned_port(struct uart_8250_port *up, struct device *dev);
+void serial8250_unregister_owned_port(struct uart_8250_port *up, struct device *dev);
 
 int serial8250_em485_config(struct uart_port *port, struct ktermios *termios,
 			    struct serial_rs485 *rs485);
diff --git a/drivers/tty/serial/8250/8250_bcm2835aux.c b/drivers/tty/serial/8250/8250_bcm2835aux.c
index 68701544093f..3ded3d38e8a7 100644
--- a/drivers/tty/serial/8250/8250_bcm2835aux.c
+++ b/drivers/tty/serial/8250/8250_bcm2835aux.c
@@ -392,8 +392,11 @@ static bool bcm2835aux_can_disable_clock(struct device *dev)
 static int bcm2835aux_suspend(struct device *dev)
 {
 	struct bcm2835aux_data *data = dev_get_drvdata(dev);
+	int ret;
 
-	serial8250_suspend_port(data->uport);
+	ret = serial8250_suspend_port(data->uport);
+	if (ret)
+		return ret;
 
 	if (!bcm2835aux_can_disable_clock(dev))
 		return 0;
diff --git a/drivers/tty/serial/8250/8250_bcm7271.c b/drivers/tty/serial/8250/8250_bcm7271.c
index 65df87a65a46..05877f11454a 100644
--- a/drivers/tty/serial/8250/8250_bcm7271.c
+++ b/drivers/tty/serial/8250/8250_bcm7271.c
@@ -1130,6 +1130,7 @@ static int __maybe_unused brcmuart_suspend(struct device *dev)
 	struct uart_8250_port *up = priv->uport;
 	struct uart_port *port = &up->port;
 	unsigned long flags;
+	int ret;
 
 	/*
 	 * This will prevent resume from enabling RTS before the
@@ -1140,7 +1141,12 @@ static int __maybe_unused brcmuart_suspend(struct device *dev)
 	port->mctrl &= ~TIOCM_RTS;
 	uart_port_unlock_irqrestore(port, flags);
 
-	serial8250_suspend_port(up);
+	ret = serial8250_suspend_port(up);
+	if (ret) {
+		guard(uart_port_lock_irqsave)(port);
+		port->mctrl |= priv->saved_mctrl & TIOCM_RTS;
+		return ret;
+	}
 	clk_disable_unprepare(priv->baud_mux_clk);
 
 	return 0;
diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/8250/8250_core.c
index 8fd786691a09..5cf90b0e67b4 100644
--- a/drivers/tty/serial/8250/8250_core.c
+++ b/drivers/tty/serial/8250/8250_core.c
@@ -697,6 +697,15 @@ int __init early_serial_setup(struct uart_port *port)
 	return 0;
 }
 
+static void serial8250_resume_msr_work(struct uart_8250_port *up)
+{
+	guard(uart_port_lock_irq)(&up->port);
+
+	up->console_msr_work_allow = true;
+	if (up->msr_saved_flags)
+		serial8250_modem_status(up);
+}
+
 static void serial8250_retry_idle_console(struct uart_8250_port *up)
 {
 	struct uart_port *port = &up->port;
@@ -715,8 +724,10 @@ static void serial8250_retry_idle_console(struct uart_8250_port *up)
  *	@up: serial port
  *
  *	Suspend one serial port.
+ *
+ *	Return: 0 on success or a negative error code on failure.
  */
-void serial8250_suspend_port(struct uart_8250_port *up)
+int serial8250_suspend_port(struct uart_8250_port *up)
 {
 	struct uart_port *port = &up->port;
 	bool console;
@@ -748,8 +759,15 @@ void serial8250_suspend_port(struct uart_8250_port *up)
 	serial8250_console_list_lock();
 	up->console_suspending = false;
 	serial8250_console_list_unlock();
-	if (ret && !console)
-		serial8250_retry_idle_console(up);
+	if (ret) {
+		if (console) {
+			up->canary = 0;
+			serial8250_resume_msr_work(up);
+		} else {
+			serial8250_retry_idle_console(up);
+		}
+	}
+	return ret;
 }
 EXPORT_SYMBOL(serial8250_suspend_port);
 
@@ -778,19 +796,26 @@ void serial8250_resume_port(struct uart_8250_port *up)
 
 	serial8250_retry_idle_console(up);
 
-	if (uart_console_registered(port)) {
-
-		guard(uart_port_lock_irq)(port);
+	if (uart_console_registered(port))
+		serial8250_resume_msr_work(up);
+}
+EXPORT_SYMBOL(serial8250_resume_port);
 
-		/* irq_work allowed again */
-		up->console_msr_work_allow = true;
+/* TIOCSSERIAL can make a slot reusable while its original bus is still bound. */
+int serial8250_suspend_owned_port(struct uart_8250_port *up, struct device *dev)
+{
+	guard(mutex)(&serial8250_slot_mutex[up->port.line]);
+	return up->port.dev == dev ? serial8250_suspend_port(up) : 0;
+}
+EXPORT_SYMBOL_NS_GPL(serial8250_suspend_owned_port, "SERIAL_8250_PCI");
 
-		/* Handle any pending MSR changes */
-		if (up->msr_saved_flags)
-			serial8250_modem_status(up);
-	}
+void serial8250_resume_owned_port(struct uart_8250_port *up, struct device *dev)
+{
+	guard(mutex)(&serial8250_slot_mutex[up->port.line]);
+	if (up->port.dev == dev)
+		serial8250_resume_port(up);
 }
-EXPORT_SYMBOL(serial8250_resume_port);
+EXPORT_SYMBOL_NS_GPL(serial8250_resume_owned_port, "SERIAL_8250_PCI");
 
 /**
  * serial8250_match_port - are the two ports equivalent?
@@ -1220,6 +1245,16 @@ static void __serial8250_unregister_port(struct uart_8250_port *uart)
 	}
 }
 
+void serial8250_unregister_owned_port(struct uart_8250_port *up, struct device *dev)
+{
+	guard(mutex)(&serial_mutex);
+	guard(mutex)(&serial8250_slot_mutex[up->port.line]);
+	if (dev && up->port.dev != dev)
+		return;
+	__serial8250_unregister_port(up);
+}
+EXPORT_SYMBOL_NS_GPL(serial8250_unregister_owned_port, "SERIAL_8250_PCI");
+
 /**
  *	serial8250_unregister_port - remove a 16x50 serial port at runtime
  *	@uart: port
@@ -1229,9 +1264,7 @@ static void __serial8250_unregister_port(struct uart_8250_port *uart)
  */
 void serial8250_unregister_port(struct uart_8250_port *uart)
 {
-	guard(mutex)(&serial_mutex);
-	guard(mutex)(&serial8250_slot_mutex[uart->port.line]);
-	__serial8250_unregister_port(uart);
+	serial8250_unregister_owned_port(uart, NULL);
 }
 EXPORT_SYMBOL(serial8250_unregister_port);
 
diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index 1ea4b36f693b..489039d5588b 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -1262,9 +1262,7 @@ static int dw8250_suspend(struct device *dev)
 {
 	struct dw8250_data *data = dev_get_drvdata(dev);
 
-	serial8250_suspend_port(data->data.uport);
-
-	return 0;
+	return serial8250_suspend_port(data->data.uport);
 }
 
 static int dw8250_resume(struct device *dev)
diff --git a/drivers/tty/serial/8250/8250_exar.c b/drivers/tty/serial/8250/8250_exar.c
index 42e55a8f8c69..d1232c470622 100644
--- a/drivers/tty/serial/8250/8250_exar.c
+++ b/drivers/tty/serial/8250/8250_exar.c
@@ -1520,7 +1520,7 @@ static void exar_pci_remove(struct pci_dev *pcidev)
 	unsigned int i;
 
 	for (i = 0; i < priv->nr; i++)
-		serial8250_unregister_port(priv->uport[i]);
+		serial8250_unregister_owned_port(priv->uport[i], &pcidev->dev);
 
 	/* Ensure that every init quirk is properly torn down */
 	if (priv->board->exit)
@@ -1531,9 +1531,16 @@ static int exar_suspend(struct device *dev)
 {
 	struct exar8250 *priv = dev_get_drvdata(dev);
 	unsigned int i;
+	int ret;
 
-	for (i = 0; i < priv->nr; i++)
-		serial8250_suspend_port(priv->uport[i]);
+	for (i = 0; i < priv->nr; i++) {
+		ret = serial8250_suspend_owned_port(priv->uport[i], dev);
+		if (ret) {
+			while (i)
+				serial8250_resume_owned_port(priv->uport[--i], dev);
+			return ret;
+		}
+	}
 
 	return 0;
 }
@@ -1546,7 +1553,7 @@ static int exar_resume(struct device *dev)
 	exar_misc_clear(priv);
 
 	for (i = 0; i < priv->nr; i++)
-		serial8250_resume_port(priv->uport[i]);
+		serial8250_resume_owned_port(priv->uport[i], dev);
 
 	return 0;
 }
diff --git a/drivers/tty/serial/8250/8250_loongson.c b/drivers/tty/serial/8250/8250_loongson.c
index b9ab8425dba6..a9631d9cb87d 100644
--- a/drivers/tty/serial/8250/8250_loongson.c
+++ b/drivers/tty/serial/8250/8250_loongson.c
@@ -190,8 +190,11 @@ static int loongson_uart_suspend(struct device *dev)
 {
 	struct loongson_uart_priv *priv = dev_get_drvdata(dev);
 	struct uart_8250_port *up = priv->uport;
+	int ret;
 
-	serial8250_suspend_port(up);
+	ret = serial8250_suspend_port(up);
+	if (ret)
+		return ret;
 
 	if (!uart_console(&up->port) || console_suspend_enabled)
 		clk_disable_unprepare(priv->clk);
diff --git a/drivers/tty/serial/8250/8250_mtk.c b/drivers/tty/serial/8250/8250_mtk.c
index 3997af4eecfd..75820746c467 100644
--- a/drivers/tty/serial/8250/8250_mtk.c
+++ b/drivers/tty/serial/8250/8250_mtk.c
@@ -764,7 +764,9 @@ static int __maybe_unused mtk8250_suspend(struct device *dev)
 	int irq = data->rx_wakeup_irq;
 	int err;
 
-	serial8250_suspend_port(data->uport);
+	err = serial8250_suspend_port(data->uport);
+	if (err)
+		return err;
 
 	pinctrl_pm_select_sleep_state(dev);
 	if (irq >= 0) {
diff --git a/drivers/tty/serial/8250/8250_of.c b/drivers/tty/serial/8250/8250_of.c
index bcf42e391ef0..41dc76298f0c 100644
--- a/drivers/tty/serial/8250/8250_of.c
+++ b/drivers/tty/serial/8250/8250_of.c
@@ -367,8 +367,11 @@ static int of_serial_suspend(struct device *dev)
 	struct of_serial_info *info = dev_get_drvdata(dev);
 	struct uart_8250_port *port8250 = info->uport;
 	struct uart_port *port = &port8250->port;
+	int ret;
 
-	serial8250_suspend_port(port8250);
+	ret = serial8250_suspend_port(port8250);
+	if (ret)
+		return ret;
 
 	if (!uart_console(port) || console_suspend_enabled) {
 		pm_runtime_put_sync(dev);
diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index ce520c81ff47..5743094fd866 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -1998,7 +1998,11 @@ static int omap8250_suspend(struct device *dev)
 		goto put;
 	}
 
-	serial8250_suspend_port(up);
+	err = serial8250_suspend_port(up);
+	if (err) {
+		pinctrl_select_default_state(dev);
+		goto put;
+	}
 
 	wer = priv->wer;
 	if (!device_may_wakeup(dev))
diff --git a/drivers/tty/serial/8250/8250_pci.c b/drivers/tty/serial/8250/8250_pci.c
index c34eb2dd1716..bdabdd8cbe3a 100644
--- a/drivers/tty/serial/8250/8250_pci.c
+++ b/drivers/tty/serial/8250/8250_pci.c
@@ -4099,7 +4099,7 @@ static void pciserial_detach_ports(struct serial_private *priv)
 	int i;
 
 	for (i = 0; i < priv->nr; i++)
-		serial8250_unregister_port(priv->uport[i]);
+		serial8250_unregister_owned_port(priv->uport[i], &priv->dev->dev);
 
 	/*
 	 * Find the exit quirks.
@@ -4116,18 +4116,25 @@ void pciserial_remove_ports(struct serial_private *priv)
 }
 EXPORT_SYMBOL_GPL(pciserial_remove_ports);
 
-void pciserial_suspend_ports(struct serial_private *priv)
+int pciserial_suspend_ports(struct serial_private *priv)
 {
-	int i;
+	int i, ret;
 
-	for (i = 0; i < priv->nr; i++)
-		serial8250_suspend_port(priv->uport[i]);
+	for (i = 0; i < priv->nr; i++) {
+		ret = serial8250_suspend_owned_port(priv->uport[i], &priv->dev->dev);
+		if (ret)
+			goto resume;
+	}
 
-	/*
-	 * Ensure that every init quirk is properly torn down
-	 */
 	if (priv->quirk->exit)
 		priv->quirk->exit(priv->dev);
+	return 0;
+
+resume:
+	/* A failed device suspend has no matching resume callback. */
+	while (i--)
+		serial8250_resume_owned_port(priv->uport[i], &priv->dev->dev);
+	return ret;
 }
 EXPORT_SYMBOL_GPL(pciserial_suspend_ports);
 
@@ -4142,7 +4149,7 @@ void pciserial_resume_ports(struct serial_private *priv)
 		priv->quirk->init(priv->dev);
 
 	for (i = 0; i < priv->nr; i++)
-		serial8250_resume_port(priv->uport[i]);
+		serial8250_resume_owned_port(priv->uport[i], &priv->dev->dev);
 }
 EXPORT_SYMBOL_GPL(pciserial_resume_ports);
 
@@ -4236,10 +4243,7 @@ static int pciserial_suspend_one(struct device *dev)
 {
 	struct serial_private *priv = dev_get_drvdata(dev);
 
-	if (priv)
-		pciserial_suspend_ports(priv);
-
-	return 0;
+	return priv ? pciserial_suspend_ports(priv) : 0;
 }
 
 static int pciserial_resume_one(struct device *dev)
diff --git a/drivers/tty/serial/8250/8250_pci1xxxx.c b/drivers/tty/serial/8250/8250_pci1xxxx.c
index 00eb518c1020..ce59d04eae1b 100644
--- a/drivers/tty/serial/8250/8250_pci1xxxx.c
+++ b/drivers/tty/serial/8250/8250_pci1xxxx.c
@@ -548,7 +548,7 @@ static int pci1xxxx_handle_irq(struct uart_port *port)
 	return 1;
 }
 
-static bool pci1xxxx_port_suspend(struct uart_8250_port *up)
+static bool pci1xxxx_port_suspend(struct uart_8250_port *up, struct device *dev)
 {
 	struct uart_port *port = &up->port;
 	struct tty_port *tport = &port->state->port;
@@ -557,7 +557,10 @@ static bool pci1xxxx_port_suspend(struct uart_8250_port *up)
 
 	guard(mutex)(&tport->mutex);
 
-	if (port->suspended == 0 && port->dev) {
+	if (port->state->uart_port != port || port->dev != dev)
+		return false;
+
+	if (port->suspended == 0) {
 		wakeup_mask = readb(up->port.membase + UART_WAKE_MASK_REG);
 
 		scoped_guard(uart_port_lock_irqsave, port) {
@@ -573,13 +576,16 @@ static bool pci1xxxx_port_suspend(struct uart_8250_port *up)
 	return ret;
 }
 
-static void pci1xxxx_port_resume(struct uart_8250_port *up)
+static void pci1xxxx_port_resume(struct uart_8250_port *up, struct device *dev)
 {
 	struct uart_port *port = &up->port;
 	struct tty_port *tport = &port->state->port;
 
 	guard(mutex)(&tport->mutex);
 
+	if (port->state->uart_port != port || port->dev != dev)
+		return;
+
 	writeb(UART_BLOCK_SET_ACTIVE, port->membase + UART_ACTV_REG);
 	writeb(UART_WAKE_SRCS, port->membase + UART_WAKE_REG);
 
@@ -597,14 +603,7 @@ static int pci1xxxx_suspend(struct device *dev)
 	bool wakeup = false;
 	unsigned int data;
 	void __iomem *p;
-	int i;
-
-	for (i = 0; i < priv->nr; i++) {
-		if (priv->uport[i]) {
-			serial8250_suspend_port(priv->uport[i]);
-			wakeup |= pci1xxxx_port_suspend(priv->uport[i]);
-		}
-	}
+	int i, ret;
 
 	p = pci_ioremap_bar(pcidev, 0);
 	if (!p) {
@@ -612,6 +611,23 @@ static int pci1xxxx_suspend(struct device *dev)
 		return -ENOMEM;
 	}
 
+	/* Change wake registers only after every port accepts suspend. */
+	for (i = 0; i < priv->nr; i++) {
+		if (!priv->uport[i])
+			continue;
+		ret = serial8250_suspend_owned_port(priv->uport[i], dev);
+		if (ret) {
+			while (i--)
+				if (priv->uport[i])
+					serial8250_resume_owned_port(priv->uport[i], dev);
+			iounmap(p);
+			return ret;
+		}
+	}
+	for (i = 0; i < priv->nr; i++)
+		if (priv->uport[i])
+			wakeup |= pci1xxxx_port_suspend(priv->uport[i], dev);
+
 	data = readl(p + UART_RESET_REG);
 
 	if (priv->dev_rev >= 0xC0)
@@ -654,8 +670,8 @@ static int pci1xxxx_resume(struct device *dev)
 
 	for (i = 0; i < priv->nr; i++) {
 		if (priv->uport[i]) {
-			pci1xxxx_port_resume(priv->uport[i]);
-			serial8250_resume_port(priv->uport[i]);
+			pci1xxxx_port_resume(priv->uport[i], dev);
+			serial8250_resume_owned_port(priv->uport[i], dev);
 		}
 	}
 
@@ -840,7 +856,7 @@ static void pci1xxxx_serial_remove(struct pci_dev *dev)
 
 	for (i = 0; i < priv->nr; i++) {
 		if (priv->uport[i])
-			serial8250_unregister_port(priv->uport[i]);
+			serial8250_unregister_owned_port(priv->uport[i], &dev->dev);
 	}
 
 	pci_free_irq_vectors(dev);
diff --git a/drivers/tty/serial/8250/8250_platform.c b/drivers/tty/serial/8250/8250_platform.c
index 323a34b7568b..380b902a5e48 100644
--- a/drivers/tty/serial/8250/8250_platform.c
+++ b/drivers/tty/serial/8250/8250_platform.c
@@ -227,23 +227,23 @@ static void serial8250_remove(struct platform_device *dev)
 	/* Pair with smp_store_release(&nr_uarts, ...) in slot expansion. */
 	unsigned int i, count = smp_load_acquire(&nr_uarts);
 
-	for (i = 0; i < count; i++) {
-		struct uart_8250_port *up = serial8250_get_port(i);
-
-		if (up->port.dev == &dev->dev)
-			serial8250_unregister_port(up);
-	}
+	for (i = 0; i < count; i++)
+		serial8250_unregister_owned_port(serial8250_get_port(i), &dev->dev);
 }
 
 static int serial8250_suspend(struct platform_device *dev, pm_message_t state)
 {
-	int i;
-
-	for (i = 0; i < UART_NR; i++) {
-		struct uart_8250_port *up = serial8250_get_port(i);
+	/* Pair with smp_store_release(&nr_uarts, ...) in slot expansion. */
+	unsigned int i, count = smp_load_acquire(&nr_uarts);
+	int ret;
 
-		if (up->port.type != PORT_UNKNOWN && up->port.dev == &dev->dev)
-			uart_suspend_port(&serial8250_reg, &up->port);
+	for (i = 0; i < count; i++) {
+		ret = serial8250_suspend_owned_port(serial8250_get_port(i), &dev->dev);
+		if (ret) {
+			while (i--)
+				serial8250_resume_owned_port(serial8250_get_port(i), &dev->dev);
+			return ret;
+		}
 	}
 
 	return 0;
@@ -251,14 +251,11 @@ static int serial8250_suspend(struct platform_device *dev, pm_message_t state)
 
 static int serial8250_resume(struct platform_device *dev)
 {
-	int i;
-
-	for (i = 0; i < UART_NR; i++) {
-		struct uart_8250_port *up = serial8250_get_port(i);
+	/* Pair with smp_store_release(&nr_uarts, ...) in slot expansion. */
+	unsigned int i, count = smp_load_acquire(&nr_uarts);
 
-		if (up->port.type != PORT_UNKNOWN && up->port.dev == &dev->dev)
-			serial8250_resume_port(up);
-	}
+	for (i = 0; i < count; i++)
+		serial8250_resume_owned_port(serial8250_get_port(i), &dev->dev);
 
 	return 0;
 }
diff --git a/drivers/tty/serial/8250/8250_pnp.c b/drivers/tty/serial/8250/8250_pnp.c
index f9558df37108..2ba26b803613 100644
--- a/drivers/tty/serial/8250/8250_pnp.c
+++ b/drivers/tty/serial/8250/8250_pnp.c
@@ -493,22 +493,21 @@ static void serial_pnp_remove(struct pnp_dev *dev)
 	struct uart_8250_port *uport = pnp_get_drvdata(dev);
 
 	dev->capabilities &= ~PNP_CONSOLE;
-	serial8250_unregister_port(uport);
+	serial8250_unregister_owned_port(uport, &dev->dev);
 }
 
 static int serial_pnp_suspend(struct device *dev)
 {
 	struct uart_8250_port *uport = dev_get_drvdata(dev);
 
-	serial8250_suspend_port(uport);
-	return 0;
+	return serial8250_suspend_owned_port(uport, dev);
 }
 
 static int serial_pnp_resume(struct device *dev)
 {
 	struct uart_8250_port *uport = dev_get_drvdata(dev);
 
-	serial8250_resume_port(uport);
+	serial8250_resume_owned_port(uport, dev);
 	return 0;
 }
 
diff --git a/drivers/tty/serial/8250/8250_pxa.c b/drivers/tty/serial/8250/8250_pxa.c
index 0fca8ef2b3cf..d7cd05edf15d 100644
--- a/drivers/tty/serial/8250/8250_pxa.c
+++ b/drivers/tty/serial/8250/8250_pxa.c
@@ -35,9 +35,7 @@ static int __maybe_unused serial_pxa_suspend(struct device *dev)
 {
 	struct pxa8250_data *data = dev_get_drvdata(dev);
 
-	serial8250_suspend_port(data->uport);
-
-	return 0;
+	return serial8250_suspend_port(data->uport);
 }
 
 static int __maybe_unused serial_pxa_resume(struct device *dev)
diff --git a/drivers/tty/serial/8250/8250_tegra.c b/drivers/tty/serial/8250/8250_tegra.c
index 6657375c19c2..3e9b98647dcb 100644
--- a/drivers/tty/serial/8250/8250_tegra.c
+++ b/drivers/tty/serial/8250/8250_tegra.c
@@ -137,8 +137,11 @@ static int tegra_uart_suspend(struct device *dev)
 	struct tegra_uart *uart = dev_get_drvdata(dev);
 	struct uart_8250_port *port8250 = uart->uport;
 	struct uart_port *port = &port8250->port;
+	int ret;
 
-	serial8250_suspend_port(port8250);
+	ret = serial8250_suspend_port(port8250);
+	if (ret)
+		return ret;
 
 	if (!uart_console(port) || console_suspend_enabled)
 		clk_disable_unprepare(uart->clk);
diff --git a/drivers/tty/serial/8250/8250_uniphier.c b/drivers/tty/serial/8250/8250_uniphier.c
index 4d131c323e44..7088b8cbd103 100644
--- a/drivers/tty/serial/8250/8250_uniphier.c
+++ b/drivers/tty/serial/8250/8250_uniphier.c
@@ -233,8 +233,11 @@ static int __maybe_unused uniphier_uart_suspend(struct device *dev)
 {
 	struct uniphier8250_priv *priv = dev_get_drvdata(dev);
 	struct uart_8250_port *up = priv->uport;
+	int ret;
 
-	serial8250_suspend_port(up);
+	ret = serial8250_suspend_port(up);
+	if (ret)
+		return ret;
 
 	if (!uart_console(&up->port) || console_suspend_enabled)
 		clk_disable_unprepare(priv->clk);
diff --git a/drivers/tty/serial/8250/serial_cs.c b/drivers/tty/serial/8250/serial_cs.c
index 5dcd1544e478..3149eb118310 100644
--- a/drivers/tty/serial/8250/serial_cs.c
+++ b/drivers/tty/serial/8250/serial_cs.c
@@ -267,7 +267,7 @@ static void serial_remove(struct pcmcia_device *link)
 	 * Recheck to see if the device is still configured.
 	 */
 	for (i = 0; i < info->ndev; i++)
-		serial8250_unregister_port(info->uport[i]);
+		serial8250_unregister_owned_port(info->uport[i], &link->dev);
 
 	if (!info->slave)
 		pcmcia_disable_device(link);
@@ -276,10 +276,16 @@ static void serial_remove(struct pcmcia_device *link)
 static int serial_suspend(struct pcmcia_device *link)
 {
 	struct serial_info *info = link->priv;
-	int i;
-
-	for (i = 0; i < info->ndev; i++)
-		serial8250_suspend_port(info->uport[i]);
+	int i, ret;
+
+	for (i = 0; i < info->ndev; i++) {
+		ret = serial8250_suspend_owned_port(info->uport[i], &link->dev);
+		if (ret) {
+			while (i--)
+				serial8250_resume_owned_port(info->uport[i], &link->dev);
+			return ret;
+		}
+	}
 
 	return 0;
 }
@@ -290,7 +296,7 @@ static int serial_resume(struct pcmcia_device *link)
 	int i;
 
 	for (i = 0; i < info->ndev; i++)
-		serial8250_resume_port(info->uport[i]);
+		serial8250_resume_owned_port(info->uport[i], &link->dev);
 
 	if (info->quirk && info->quirk->wakeup)
 		info->quirk->wakeup(link);
@@ -865,3 +871,4 @@ module_pcmcia_driver(serial_cs_driver);
 
 MODULE_DESCRIPTION("driver for PCMCIA serial devices");
 MODULE_LICENSE("GPL");
+MODULE_IMPORT_NS("SERIAL_8250_PCI");
diff --git a/include/linux/8250_pci.h b/include/linux/8250_pci.h
index 9c777d2c98f5..278e4aa0b521 100644
--- a/include/linux/8250_pci.h
+++ b/include/linux/8250_pci.h
@@ -34,5 +34,5 @@ struct serial_private;
 struct serial_private *
 pciserial_init_ports(struct pci_dev *dev, const struct pciserial_board *board);
 void pciserial_remove_ports(struct serial_private *priv);
-void pciserial_suspend_ports(struct serial_private *priv);
+int pciserial_suspend_ports(struct serial_private *priv);
 void pciserial_resume_ports(struct serial_private *priv);
diff --git a/include/linux/serial_8250.h b/include/linux/serial_8250.h
index e8be7501e5e0..a18e779ab7f5 100644
--- a/include/linux/serial_8250.h
+++ b/include/linux/serial_8250.h
@@ -194,8 +194,8 @@ static inline struct uart_8250_port *up_to_u8250p(struct uart_port *up)
 
 struct uart_8250_port *serial8250_register_8250_port(const struct uart_8250_port *);
 void serial8250_unregister_port(struct uart_8250_port *);
-void serial8250_suspend_port(struct uart_8250_port *);
-void serial8250_resume_port(struct uart_8250_port *);
+int serial8250_suspend_port(struct uart_8250_port *up);
+void serial8250_resume_port(struct uart_8250_port *up);
 
 int early_serial_setup(struct uart_port *port);
 int early_serial8250_setup(struct earlycon_device *device, const char *options);

-- 
2.53.0

