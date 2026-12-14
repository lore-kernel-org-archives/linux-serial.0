Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266470;
	b=ZOq2/ynOmtBSkx7CqQ0Q74QkEAWZ2Qz+2f6jD4qj/Pn9lbkdwqoV3DOZ4VWT4gRqnHXS
	 kHSOruu0puUORMACnbBbXGdhrDjAMBXlgg5LIviZX6Xy27hRvGwCejQvi6Gbhex4V4bgQ
	 K/NHWnhnzuhtZ5xAHLxGtPFhSs/qc7EceaAgEcav3gwK61sW8K9jcBlRk9pBRhxbe1d/9
	 2cdHQmbZAPhLS0hbbEDhFljqlM0WsyeomkJ/RA+dZLe2WUF6vT8Wd8jE7lSUF6+FCB+qi
	 QXUuMYleIpjzOXZUSEW3x6r5liQw+c7DAotjA2Ih72c6+/ks9R/YooNO3Sk8KpfdcAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266470;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=z0FsXfFrmRWZPsyNVH3o7dxT6dybKqrvF396emRNqxk=;
	b=yGN0+zaGKJvHGYa+8Niqc3Z4ikvl0uFZ+vBKwBQxRKY8kednVYzGgmHlbuub6hoTDcqy
	 7CF8KhwDypje5Olrk0ZREybUqbJEr1iwmynhSFo+ruIG4sHIBvWg94N++gh6eNtcpADlf
	 ptMuQRZqryTrOOkSp1Pb5MEouj2J+3fN1MKIYT4pc/3SG7+4Dz3EpLM8BJZmMNckphOF0
	 N+dcT8pnRmGWUzc2yEbMv+DRqxSyZfButrK37EzoNZmOrgsKjusV07ZDuSiiAedigYJ0l
	 zxkdSaqdwsx+VUey5cw4JzTUKZbv3+0eNiSiGw6xybu5Tb8Z/XV5ipBxd/HX53JkMhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TkEpkhKt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1023606A33B;
	Mon, 14 Dec 2026 16:41:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TkEpkhKt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96A1B1F00936;
	Mon, 14 Dec 2026 16:41:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797266469;
	bh=z0FsXfFrmRWZPsyNVH3o7dxT6dybKqrvF396emRNqxk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TkEpkhKtuC7XdFTcJQldgLgV3GhDsU4JT+xMI4rwGQSNO1E7FghLwQmZbZWdLvQUQ
	 x1QkI3rvNraQNJS6pIO49bBX0xPbhmhGPSghMmWEnOSdQscDJPzxkmelCC27C+uRdf
	 2VxLUoTPwggmmP2YIiMG0M7nBHDHa05RjGznOGhD5feAlChNK/34fRl0mwCxDl2yOi
	 hS005MJgjl/qGDwZuPRHqorf6F+yz/yzOk4llExlargrK/4ZPo0avz6AJttPfu9Ute
	 upzkvTHt3LdMHoUbPkE8b9INrhdS4qKTOYG4Df/pE1GFubCOK7scCTy4pRX0ClTjmb
	 WLgCkwVf/asbQ==
Received: from johan by xi.lan with local (Exim 4.100.2)
	(envelope-from <johan@kernel.org>)
	id 1xd96o-0000000Brqw-3aWR;
	Mon, 14 Dec 2026 17:41:06 +0100
From: Johan Hovold <johan@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: Johan Hovold <johan@kernel.org>,
	linux-serial@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/2] tty: tty_port: fix console hangup with blocked open
Date: Mon, 14 Dec 2026 17:38:41 +0100
Message-ID: <20261214163841.2828495-3-johan@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214163841.2828495-1-johan@kernel.org>
References: <20261214163841.2828495-1-johan@kernel.org>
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

When hanging up a tty that is used as a console, close() is called once
for each not-yet-hung-up non-console file handle to balance the port
count.

This can lead to the port being partially shut down while still in use
and the port count becoming unbalanced when there are processes waiting
in tty_port_block_til_ready() as those files are not included in the
port count:

	ttyS ttyS0: tty_port_close_start: bad port count (-1)

Fix this by adding a new hangup_console() callback that should be used
to reset the port count when hanging up a port that is used as a
console, and wire it up for the three drivers that need it.

This issue was flagged by an LLM.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Johan Hovold <johan@kernel.org>
---
 drivers/tty/amiserial.c          |  8 ++++++++
 drivers/tty/serial/serial_core.c |  9 +++++++++
 drivers/tty/tty_io.c             | 10 ++++++++--
 drivers/tty/tty_port.c           | 16 ++++++++++++++++
 drivers/usb/serial/usb-serial.c  | 10 ++++++++++
 include/linux/tty_driver.h       |  8 ++++++++
 include/linux/tty_port.h         |  1 +
 7 files changed, 60 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/amiserial.c b/drivers/tty/amiserial.c
index 60f6060b893d..c6d8fed1ec77 100644
--- a/drivers/tty/amiserial.c
+++ b/drivers/tty/amiserial.c
@@ -1331,6 +1331,13 @@ static void rs_hangup(struct tty_struct *tty)
 	wake_up_interruptible(&info->tport.open_wait);
 }
 
+static void rs_hangup_console(struct tty_struct *tty, int num_consoles)
+{
+	struct serial_state *info = tty->driver_data;
+
+	return tty_port_hangup_console(&info->tport, num_consoles);
+}
+
 /*
  * This routine is called whenever a serial port is opened.  It
  * enables interrupts for a serial port, linking in its async structure into
@@ -1440,6 +1447,7 @@ static const struct tty_operations serial_ops = {
 	.stop = rs_stop,
 	.start = rs_start,
 	.hangup = rs_hangup,
+	.hangup_console = rs_hangup_console,
 	.break_ctl = rs_break,
 	.send_xchar = rs_send_xchar,
 	.wait_until_sent = rs_wait_until_sent,
diff --git a/drivers/tty/serial/serial_core.c b/drivers/tty/serial/serial_core.c
index b06d2649be34..051167850bd1 100644
--- a/drivers/tty/serial/serial_core.c
+++ b/drivers/tty/serial/serial_core.c
@@ -1872,6 +1872,14 @@ static void uart_hangup(struct tty_struct *tty)
 	}
 }
 
+static void uart_hangup_console(struct tty_struct *tty, int num_consoles)
+{
+	struct uart_state *state = tty->driver_data;
+	struct tty_port *port = &state->port;
+
+	return tty_port_hangup_console(port, num_consoles);
+}
+
 /* uport == NULL if uart_port has already been removed */
 static void uart_port_shutdown(struct tty_port *port)
 {
@@ -2755,6 +2763,7 @@ static const struct tty_operations uart_ops = {
 	.stop		= uart_stop,
 	.start		= uart_start,
 	.hangup		= uart_hangup,
+	.hangup_console	= uart_hangup_console,
 	.break_ctl	= uart_break_ctl,
 	.wait_until_sent= uart_wait_until_sent,
 #ifdef CONFIG_PROC_FS
diff --git a/drivers/tty/tty_io.c b/drivers/tty/tty_io.c
index 150052f6d9db..6e5f4896940c 100644
--- a/drivers/tty/tty_io.c
+++ b/drivers/tty/tty_io.c
@@ -571,6 +571,7 @@ static void __tty_hangup(struct tty_struct *tty, int exit_session)
 	struct file *filp, *f;
 	struct tty_file_private *priv;
 	int    closecount = 0, n;
+	int num_consoles = 0;
 	int refs;
 
 	if (!tty)
@@ -603,8 +604,10 @@ static void __tty_hangup(struct tty_struct *tty, int exit_session)
 	/* This breaks for file handles being sent over AF_UNIX sockets ? */
 	list_for_each_entry(priv, &tty->tty_files, list) {
 		filp = priv->file;
-		if (filp->f_op->write_iter == redirected_tty_write)
+		if (filp->f_op->write_iter == redirected_tty_write) {
+			num_consoles++;
 			cons_filp = filp;
+		}
 		if (filp->f_op->write_iter != tty_write)
 			continue;
 		closecount++;
@@ -639,9 +642,12 @@ static void __tty_hangup(struct tty_struct *tty, int exit_session)
 	 * So we just call close() the right number of times.
 	 */
 	if (cons_filp) {
-		if (tty->ops->close)
+		if (tty->ops->hangup_console) {
+			tty->ops->hangup_console(tty, num_consoles);
+		} else if (tty->ops->close) {
 			for (n = 0; n < closecount; n++)
 				tty->ops->close(tty, cons_filp);
+		}
 	} else if (tty->ops->hangup)
 		tty->ops->hangup(tty);
 	/*
diff --git a/drivers/tty/tty_port.c b/drivers/tty/tty_port.c
index 61d5f201cacf..dc2a83a8320f 100644
--- a/drivers/tty/tty_port.c
+++ b/drivers/tty/tty_port.c
@@ -410,6 +410,22 @@ void tty_port_hangup(struct tty_port *port)
 }
 EXPORT_SYMBOL(tty_port_hangup);
 
+/**
+ * tty_port_hangup_console - hangup helper for consoles
+ * @port: tty port
+ * @num_consoles: number of open consoles
+ *
+ * Drop all tty references but for the open consoles.
+ *
+ * Caller holds tty lock.
+ */
+void tty_port_hangup_console(struct tty_port *port, int num_consoles)
+{
+	guard(spinlock_irq)(&port->lock);
+	port->count = num_consoles;
+}
+EXPORT_SYMBOL(tty_port_hangup_console);
+
 /**
  * tty_port_tty_hangup - helper to hang up a tty asynchronously
  * @port: tty port
diff --git a/drivers/usb/serial/usb-serial.c b/drivers/usb/serial/usb-serial.c
index 4a19621f08ba..773fd807c428 100644
--- a/drivers/usb/serial/usb-serial.c
+++ b/drivers/usb/serial/usb-serial.c
@@ -317,6 +317,15 @@ static void serial_hangup(struct tty_struct *tty)
 	tty_port_hangup(&port->port);
 }
 
+static void serial_hangup_console(struct tty_struct *tty, int num_consoles)
+{
+	struct usb_serial_port *port = tty->driver_data;
+
+	dev_dbg(&port->dev, "%s - %d\n", __func__, num_consoles);
+
+	return tty_port_hangup_console(&port->port, num_consoles);
+}
+
 static void serial_close(struct tty_struct *tty, struct file *filp)
 {
 	struct usb_serial_port *port = tty->driver_data;
@@ -1346,6 +1355,7 @@ static const struct tty_operations serial_ops = {
 	.close =		serial_close,
 	.write =		serial_write,
 	.hangup =		serial_hangup,
+	.hangup_console =	serial_hangup_console,
 	.write_room =		serial_write_room,
 	.ioctl =		serial_ioctl,
 	.set_termios =		serial_set_termios,
diff --git a/include/linux/tty_driver.h b/include/linux/tty_driver.h
index 40ae3bb13e11..7af3fae47de1 100644
--- a/include/linux/tty_driver.h
+++ b/include/linux/tty_driver.h
@@ -312,6 +312,13 @@ enum tty_driver_subtype {
  *
  *	Optional. Called with tty lock held.
  *
+ * @hangup_console: ``void ()(struct tty_struct *tty, int num_consoles)``
+ *
+ *	This routine notifies the @tty driver that it should hang up the @tty
+ *	device when it is used as a console.
+ *
+ *	Optional. Called with tty lock held.
+ *
  * @break_ctl: ``int ()(struct tty_struct *tty, int state)``
  *
  *	This optional routine requests the @tty driver to turn on or off BREAK
@@ -474,6 +481,7 @@ struct tty_operations {
 	void (*stop)(struct tty_struct *tty);
 	void (*start)(struct tty_struct *tty);
 	void (*hangup)(struct tty_struct *tty);
+	void (*hangup_console)(struct tty_struct *tty, int num_consoles);
 	int (*break_ctl)(struct tty_struct *tty, int state);
 	void (*flush_buffer)(struct tty_struct *tty);
 	int (*ldisc_ok)(struct tty_struct *tty, int ldisc);
diff --git a/include/linux/tty_port.h b/include/linux/tty_port.h
index 8d22c59c6f15..ea5cdb9f2fb1 100644
--- a/include/linux/tty_port.h
+++ b/include/linux/tty_port.h
@@ -245,6 +245,7 @@ bool tty_port_carrier_raised(struct tty_port *port);
 void tty_port_raise_dtr_rts(struct tty_port *port);
 void tty_port_lower_dtr_rts(struct tty_port *port);
 void tty_port_hangup(struct tty_port *port);
+void tty_port_hangup_console(struct tty_port *port, int num_consoles);
 void tty_port_tty_hangup(struct tty_port *port, bool check_clocal);
 void tty_port_tty_vhangup(struct tty_port *port);
 void tty_port_tty_wakeup(struct tty_port *port);
-- 
2.56.1

