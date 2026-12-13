Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797192485;
	b=0KNeaQGPIkGmz+5bXbkPTZGGyeJUA44/sVu7QBpvJDjs6qSVwPfchqLcTRTbqv077GIb
	 0LxFmxFyaVZznL03qdMAxSqfTJ2Pc2g0nMwzNziF7h4J3Av+hYMmEaJPZ1PX0Let8KyRe
	 raQ9AWhSF52rry2+KipNtKyT3+QcvUr8aQnGZcG6nIht91VkqGdt/7isk9YcBLDhgvMVy
	 23SVX1zunGUbsH9nmBvbBK7oV/t+FkrKwy/DOaOqzoCzHETtn8euL6/i072h075K5ebVK
	 4KDF9nexGQlr2cHtvogGZHTDSiSOKAFe6th6Y2oQqszE+8jvImc3UNCLW02iHIrbJow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797192485;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=j+ZJi9V3Sq5KBVZOTjfldpHUisqeUtcOfYZpQTDhmuI=;
	b=BN+zIbPuzAKjUrazUv/j6yCTEAnqEAckFvvZDPnrEydK0VDI5rr6VZES3/YUSxKWxQWW
	 jyjWQUI3uX1pJumPv4Tf7cjwfJeADdSPO5pKqhNthnirmbvweG0AWpr45WzzkAck1IEud
	 kXiNw9dRT6SdQsFj/bxTYDYjYZFspyz4bavQxnhVmpoZz9C5WHnoLAnXjTAC5Rb7orp3h
	 Ox/tm3YsU5G3WtD1WRBMUaqDtDfgYN926yUJ7k+8pKIVBYypBLu6MR+B5fxc1Jy1OH5j6
	 Zm2CUxSXFbDnde5zx/OgH4dwBFnLGaIgZJmkpadujn6Lj2jUInFkowGRBy1Wr52V/NQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I6zCeTys;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAAFB606A31D;
	Sun, 13 Dec 2026 20:08:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I6zCeTys
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797192485;
	b=DDWjfbp7VTycY6Sbe1LZtSK9jll2t7U2NzGViy3sJb341QWTRisZrIkCPhUmrrttAuh9
	 TX3xgnyMAF9ks5dENSuhg4iz8ht/3ijLeoymVCDeenTgyYWw5mF48RAYNeh9/DzJaoTvw
	 KOpoGjKs9jS9rJIQAuuOofc+/+04tJIc8l7TFKenOsdY5jb7jMJDrgR9Cuqop97rWOhul
	 vD1b5o6HkCaS2ijEZDsbAjGHlS1eBjP1rVxmv1YQVulbpE0AZFSOpdOoXwEljNTviTuon
	 xuiySNUaAcy3PYj/reTNjpeAwgsMMVbb4oyYPHaRiSVcw/QhRoAiZX+JNJbh01wx8Yg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797192485;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=j+ZJi9V3Sq5KBVZOTjfldpHUisqeUtcOfYZpQTDhmuI=;
	b=Wy6QCMKZmCQnCp3GxCfjOyZppc2UkiBMIVfNmGKUOTpwKFkXRoXWmBzAYe3j9kGFqcv2
	 poH6C+5yirYZPsmpGlhod4zibFyabWRRoUsnI+BL4h+r5JvXkEKM2RG9qDZuvI11TgamU
	 PGIZD1PqyEI9QIdCmBUYUNgOHgsyJJAkGUZrTS1Yz5RYVuoH0OgHQm+AGnjNW3PpUUF7a
	 nb3B0jW5UDLQjt1zelPvfYAU822nVh/ODrcaWelVuFFZq5TNu/pRaN8UengTrzFO+5CDc
	 LC7WGUbdJwlnUcpRVNrykE7nQUxYnEOQf3zP2hnDIP/f9xBxJ7ZxOPgkFjmEOjiYKDw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E292C1F00936;
	Sun, 13 Dec 2026 20:08:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797192485;
	bh=j+ZJi9V3Sq5KBVZOTjfldpHUisqeUtcOfYZpQTDhmuI=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=I6zCeTysjLCghyg/tcIVIYZVofeQ3OJ8/tZcoBzym78J5oQwIyWI14rxN8O0G3VcI
	 0hAwsg5XJmR83xhXQ4EMIkoE9iEehlOj/ZA/ssxIX8fWGa6zfyuqXe/C7zxlwDcLsB
	 YRSeycLOBpfCHpvQZ8EqDgtMSbTno6M52VAocYLJ/ueZHsNtOLJ11tZBTcr5EdXyZk
	 J+7T8Zbs80FgTYZz8oSG2Y0x9oSjG9YLLPeQCZ788qJplj6XumAMR6/4pcotsaQdoL
	 9UhaNReQsvSQkPdrrzZDmokmsy3DvJL2JPPJ/f3EYxukDcKGq1Vn6g6dUxMxsxeuee
	 Ylv3ad0Dezn7w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 68A6553674;
	Sun, 13 Dec 2026 20:08:04 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Sun, 13 Dec 2026 20:08:00 +0000
Subject: [PATCH] serial: meson: Restore the port after hibernation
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
Message-Id: <20261213-b4-meson-uart-pm-v1-1-af88955dc669@iav.lv>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MTQqAIBBA4avErBtI7f8q0SJrqlmooRWBdPek5
 bd4L0IgzxSgzyJ4ujmwswkiz2DeJ7sR8pIMspC1kEKhLtFQcBavyZ94GNRtJTu1lFo0NaTs8LT
 y8y+H8X0/DVjCjGIAAAA=
X-Change-ID: 20261213-b4-meson-uart-pm-b85293d4b176
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 linux-serial@vger.kernel.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Igor Velkov <iav@iav.lv>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3282; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=f3k/Sp+/7McplGhM5HUwts8YZ5e1nez6+fDbfN9ORxY=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNlyv5UNv/nYnkz6IJWUtbnAgvGmsuR1nn+WL4yV9UKrt
 MtWM+Z2lLIwiHExyIopskw4pHErY8nVv/4e5g9g5rAygQxh4OIUgIl0+DAy9NzfOj+5suhZX2fS
 /D1rIiI+eKpH9uZkvM3vNV3GnHJiOiPDlJJnTz7wvWapqyyqLVW6eGyffoO2pr6R1IFEwWLZ/QF
 sAA==
X-Developer-Key: i=iav@iav.lv; a=openpgp;
 fpr=90C228DA68A4D5FD4F4837E03297958BEA5F7903
X-Endpoint-Received: by B4 Relay for iav@iav.lv/default with auth_id=1060
X-Original-From: Igor Velkov <iav@iav.lv>
Reply-To: iav@iav.lv
Content-Transfer-Encoding: 7bit

From: Igor Velkov <iav@iav.lv>

meson_uart has no system sleep callbacks, so after resume from
hibernation the UART registers stay as the kernel that loaded the
image left them. On ODROID-HC4 that kernel does not open ttyAML0:
AML_UART_CONTROL has RX_INT_EN and TX_INT_EN cleared, and
AML_UART_MISC keeps an RX interrupt threshold of 15 bytes, which the
driver never sets. The console prints, but input, SysRq included, is
lost.

Suspend and resume the ports with uart_suspend_port() and
uart_resume_port(). With no_console_suspend the serial core resumes
the console with set_termios() and start_rx() only, so add a
start_rx() that writes AML_UART_MISC as startup() does and enables
the receiver and its interrupt.

Tested on the ODROID-HC4 console: input works after 5 of 5
hibernation cycles with no_console_suspend and 3 of 3 without it,
0 of 4 before. s2idle and deep pass, 3 of 3 each.

Signed-off-by: Igor Velkov <iav@iav.lv>
---
 drivers/tty/serial/meson_uart.c | 32 ++++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/drivers/tty/serial/meson_uart.c b/drivers/tty/serial/meson_uart.c
index 03faa39de51a..7cfe8acbbbe2 100644
--- a/drivers/tty/serial/meson_uart.c
+++ b/drivers/tty/serial/meson_uart.c
@@ -122,6 +122,19 @@ static void meson_uart_stop_rx(struct uart_port *port)
 	writel(val, port->membase + AML_UART_CONTROL);
 }
 
+static void meson_uart_start_rx(struct uart_port *port)
+{
+	u32 val;
+
+	/* A hibernation restore leaves these as the boot stages set them */
+	writel(AML_UART_RECV_IRQ(1) | AML_UART_XMIT_IRQ(port->fifosize / 2),
+	       port->membase + AML_UART_MISC);
+
+	val = readl(port->membase + AML_UART_CONTROL);
+	val |= AML_UART_RX_EN | AML_UART_RX_INT_EN;
+	writel(val, port->membase + AML_UART_CONTROL);
+}
+
 static void meson_uart_shutdown(struct uart_port *port)
 {
 	unsigned long flags;
@@ -516,6 +529,7 @@ static const struct uart_ops meson_uart_ops = {
 	.start_tx	= meson_uart_start_tx,
 	.stop_tx	= meson_uart_stop_tx,
 	.stop_rx	= meson_uart_stop_rx,
+	.start_rx	= meson_uart_start_rx,
 	.startup	= meson_uart_startup,
 	.shutdown	= meson_uart_shutdown,
 	.set_termios	= meson_uart_set_termios,
@@ -805,6 +819,23 @@ static void meson_uart_remove(struct platform_device *pdev)
 	uart_unregister_driver(uart_driver);
 }
 
+static int meson_uart_suspend(struct device *dev)
+{
+	struct uart_port *port = dev_get_drvdata(dev);
+
+	return uart_suspend_port(meson_uart_current(port->private_data), port);
+}
+
+static int meson_uart_resume(struct device *dev)
+{
+	struct uart_port *port = dev_get_drvdata(dev);
+
+	return uart_resume_port(meson_uart_current(port->private_data), port);
+}
+
+static DEFINE_SIMPLE_DEV_PM_OPS(meson_uart_pm_ops, meson_uart_suspend,
+				meson_uart_resume);
+
 static struct meson_uart_data meson_g12a_uart_data = {
 	.has_xtal_div2 = true,
 };
@@ -846,6 +877,7 @@ static  struct platform_driver meson_uart_platform_driver = {
 	.driver		= {
 		.name		= "meson_uart",
 		.of_match_table	= meson_uart_dt_match,
+		.pm		= pm_sleep_ptr(&meson_uart_pm_ops),
 	},
 };
 

---
base-commit: 9fad79584d4dfea535eb3c43a83d2ed639a6537f
change-id: 20261213-b4-meson-uart-pm-b85293d4b176

Best regards,
-- 
Igor Velkov <iav@iav.lv>


