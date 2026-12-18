Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797575599;
	b=3dkphgnrghwsyeXid6zvSP9bj3nT/03LItc8tffPmcP7pLikTnIxfDS4CORjOJVWOT2G
	 mnIGMjdX95pBNK0J8H34rzXn8GvB6ROOcLDy7znRcODoyawqc5JNX538wCNf6vXvAfEbT
	 O+70Iz7n7lTY5hdTO8i9ShGibjhvDACSvlGQT6D9R2lwdi2HfBpcGgrW9zPev0vMpFqNn
	 tq4KvKbh8bUeDsBHuyrKH73zycrM8Ns1TsknFWwrvHf1ZsC2rFDkCIXgAEld5oWT4IfZZ
	 0c7ssdsPg0OO0YvXZAY/iO8w+n+hCLVobBfBcaW3kwB1EP80DdIUqVTVfuf4uU/aQAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797575599;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QWTGjnUe72lbWKRZbE/PWZRW8Zo8gxxpIiIqs7p0VhA=;
	b=T0FWDsFJJIzWDF3SOV9n1vd1bge4aqlRnpfhhOdjggW10qLYvdcypS0MPnhzwRdS+3lS
	 b3MCChklcAj9PGsHEhckZ66jzUR2Fe79JJOk7zb9klP+BI7LSGaW2ssEc3qs7olPZJARl
	 5sFfwzgTr4i/D9+5GTbdikMhLD5KF+H+lQPv80a3rPjmUUy0wOlt0DnImXgYcPaVOxeEO
	 qFFNaz+7a8E7HJ8sYldbOXYsudmSwCQP5EfHlYR0imYQTL1GKnfjoUXf2z7dEwtLYHXgi
	 yGxbkBkwmopBC9pazVC/uDGvJwS9TIkeA321tcSaMG9WwWMCApFMapjAxX5RiFhSo4A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A0Kc3cox;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0C27606A336;
	Fri, 18 Dec 2026 06:33:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A0Kc3cox
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797575598;
	b=nwrxxs7pl+xtLbLgFL7GhieTBMq59sZuMQAxg071IxImfAwciE96334LLWzsRWGEiqA+
	 HcQs4De8BQT28UozSIL4man+GnVAP2TzuMILX/dHeyDylBFbRkz1KQCbO/t4imMh/KmR3
	 PSPIWTzxTPVEYa+xbQfFp8PJNYqeOsgpqN1e2b4vTkIr5MTtCAC+1uf4npUEH6CdgDEvb
	 JGoAcCkL32Z1RbJQuiOqgmQ/LSNKmy18QaymkNs5S8JdTmlRQaMDtYqyB9dhTiQyHtiqe
	 wFgSggshkWbPEonA1tUtTF9cjeErca4lXhtOtLIkJ2ffMz94HEtKOTUYjQfjxhvjZrw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797575598;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QWTGjnUe72lbWKRZbE/PWZRW8Zo8gxxpIiIqs7p0VhA=;
	b=kXzebFdbWbWde+0bNSjf+wPpXn65fm+D6uPQbzE+dPw26nGPEDOgj4Ft7LOrNBFE8D3F
	 tyWnWSBzSeFnFdfokL7yRLmp3KGSMckIPyLhH45cQj2TsdrKc45i0y2mqt56oDWzrviH0
	 dD3CbhPX8dte9EZDKsYBPk5It+t9AmInciVdqKtrvord9nkvcPdS7AHpSLqQ4OhtfqrZ4
	 9ukzIE4Ig2qcmfz8uBFOHMIvz/HwT/0wKsw4niADCDmm5Ezj1J1E986ZWTAEGYzl/EMVz
	 CQApaRrMkgDtCadVrVgg82SKcXgS9YDtHQ9t7kjWBd8DCmSHmJR3nI3V1mqPY8w3pNg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DFAE91F000DE;
	Fri, 18 Dec 2026 06:33:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797575598;
	bh=QWTGjnUe72lbWKRZbE/PWZRW8Zo8gxxpIiIqs7p0VhA=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=A0Kc3coxguTnxFNdicjlMsHIFmvaPhM+q58gbou0D8KOU04piewtIQUVViv7Pkj0K
	 9jW+gWE7FQdm4qHvfYBm3wHOsLSlusx9GAJTdLhGn1PndX3tjTHGFp+llehjRx1QTB
	 I5dtl+/xB+TojhmN8wM42sjNRlOo1tjebVf06Mx0WdFRi41betRbkZfhX5/v0q59s8
	 Q+7s7eGftXNw1GtnVB+AXDWz3TGEEpIbiDkn/cicN5fFj09K58NQ1bQAgmnM2nxfAx
	 pkVpTV/DvjP+SA3cKeUu3lXhfm5h5GDUqXEX2Fo9BR7QxlId9emQZZORfGdQ/ORQqs
	 VgidAgZd6nUug==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6D3EC4962D;
	Fri, 18 Dec 2026 06:33:17 +0000 (UTC)
From: Igor Velkov via B4 Relay <devnull+iav.iav.lv@kernel.org>
Date: Fri, 18 Dec 2026 06:33:13 +0000
Subject: [PATCH v2] serial: meson: Restore the port after hibernation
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
Message-Id: <20261218-b4-meson-uart-pm-v2-1-9ce0b456dc23@iav.lv>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32NQQ6DIBBFr2Jm3WkKCgVXvUfjAgTrJBUNWNLGe
 PdSD9Dle8l/f4PkI/kEbbVB9JkSzaEAP1XQjyY8PJIrDPzCJeOsRtvg5NMc8GXiisuEVgmua9d
 YdpVQZkv0A72P5L0rPFJa5/g5HjL72T+xzJChGZTSQrheSn0jk8/PDN2+719+W2uirQAAAA==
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4422; i=iav@iav.lv;
 h=from:subject:message-id;
 bh=mizbMs62i/CIXQd/5kfGRUCbuo6ql884/vS6BBH61OA=;
 b=owGbwMvMwCVmNH1q96v4SmbG02pJDNkql9eo8QllnPjh3XflzNzcA/pXz9zYn9uWba3mZbViT
 fs047s3OkpZGMS4GGTFFFkmHNK4lbHk6l9/D/MHMHNYmUCGMHBxCsBEPM4w/A9d4748se25y2af
 wDVtr446SvafY8o8/s0or+ZQ1IlWv/UM/4xURT1TPF9cCH7y18F79TXZM1a/2myu3724+64Wq1s
 gIwsA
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
start_rx(). For an open port it writes AML_UART_MISC with the values
startup() uses, resets the RX FIFO and clears the error bits, as
meson_uart_reset() does, to drop what was left from before the sleep,
and enables the receiver and its interrupt. A closed port has no
interrupt handler and is left alone. With no_console_suspend and
start_rx() in place, the serial core also stops the console receiver
on suspend.

Tested on the ODROID-HC4 console: input works after 5 of 5
hibernation cycles with no_console_suspend and 3 of 3 without it,
0 of 4 before. s2idle and deep pass, 3 of 3 each. Other ports were
not tested.

Signed-off-by: Igor Velkov <iav@iav.lv>
---
Changes in v2:
- start_rx(): leave a closed port alone, it has no interrupt handler [1]
- start_rx(): reset the RX FIFO and clear the error bits before enabling
  the RX interrupt, to drop what was left from before the sleep [1]
- Retested on the HC4 with v2, same results
- Link to v1: https://lore.kernel.org/r/20261213-b4-meson-uart-pm-v1-1-af88955dc669@iav.lv

[1] https://lore.kernel.org/r/sashiko-outbox-267213@kernel.org
---
 drivers/tty/serial/meson_uart.c | 40 ++++++++++++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/drivers/tty/serial/meson_uart.c b/drivers/tty/serial/meson_uart.c
index 03faa39de51a..05f3087c050e 100644
--- a/drivers/tty/serial/meson_uart.c
+++ b/drivers/tty/serial/meson_uart.c
@@ -122,6 +122,27 @@ static void meson_uart_stop_rx(struct uart_port *port)
 	writel(val, port->membase + AML_UART_CONTROL);
 }
 
+static void meson_uart_start_rx(struct uart_port *port)
+{
+	u32 val;
+
+	/* A closed port has no handler for the RX interrupt */
+	if (!tty_port_initialized(&port->state->port))
+		return;
+
+	/* A hibernation restore leaves the IRQ thresholds of the boot stages */
+	writel(AML_UART_RECV_IRQ(1) | AML_UART_XMIT_IRQ(port->fifosize / 2),
+	       port->membase + AML_UART_MISC);
+
+	/* Drop the bytes and errors left from before the sleep */
+	val = readl(port->membase + AML_UART_CONTROL);
+	val &= ~(AML_UART_RX_RST | AML_UART_CLEAR_ERR);
+	writel(val | AML_UART_RX_RST | AML_UART_CLEAR_ERR,
+	       port->membase + AML_UART_CONTROL);
+	val |= AML_UART_RX_EN | AML_UART_RX_INT_EN;
+	writel(val, port->membase + AML_UART_CONTROL);
+}
+
 static void meson_uart_shutdown(struct uart_port *port)
 {
 	unsigned long flags;
@@ -516,6 +537,7 @@ static const struct uart_ops meson_uart_ops = {
 	.start_tx	= meson_uart_start_tx,
 	.stop_tx	= meson_uart_stop_tx,
 	.stop_rx	= meson_uart_stop_rx,
+	.start_rx	= meson_uart_start_rx,
 	.startup	= meson_uart_startup,
 	.shutdown	= meson_uart_shutdown,
 	.set_termios	= meson_uart_set_termios,
@@ -805,6 +827,23 @@ static void meson_uart_remove(struct platform_device *pdev)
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
@@ -846,6 +885,7 @@ static  struct platform_driver meson_uart_platform_driver = {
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


