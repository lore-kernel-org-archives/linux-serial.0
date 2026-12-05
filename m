Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796479077;
	b=u1ki/nP7dXV0KYxRmnj1GSnKO/YX0BvuKnpw/AJ13hAAQibpR3xvKeUU4hD+aiOfEMB4
	 FHocE0jFWHjjKV2iQjgSuIE0qGA0ApEo9AVftuIVHMwzQ5DoHDq75x1XFu4cel9KiAxuQ
	 bJ72z2ULI4+cmeKvhXIc6zEDouZ1ezZZTlkRfW1EowlI6oqh0ZJ/9patWqyUJwgR8PePy
	 RZqsOCuhWXg93So+ewN10t2e8Iq7yVCJKZsZG+JW3K11exFqD6Rnk3G9B+0qHxb/GkxtS
	 XBwiLZqq03AdPhX4ZqK8Z/V/XyNFobAg4Yg8jR/6+uTAAKnHOUd6F0VSBUPBySeYcSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796479077;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:In-Reply-To:References:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=6g06CrrYb2LF/Xl5ueQRIeunMx2CSpx+VF39Ufzfkto=;
	b=thrc3FC0hYYuPyOdaEbqIH0ZPvQvHFR07ua76Bur9nt1MWxDP3m1HoEhezsgs3vH8FDt
	 FXMt9nZDoDQ80x06d67+q8YwiUwc6un8P1n+paD4d4MP2P5zdAWOihuHBgvS3Q9jTJ+i1
	 v8FGetCPExjJWB91iqeaNX2huy3zEPe4y2jTw+BqFRox8zpGTFzJno3anfSZ4rOAVJeu6
	 7CeaTdkY+/Mj/pyWOJHpgk2efh+xjqJC557Zd0z1+uK7BE5BwlZEAjrLR5CIrPALUirgt
	 9TSsTdcz9qNTViI7RrZzLYfgebfd1Tx0rw8XPJsasccSYrzn3PFbLirENwEGXRRqiBw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HwHcELCX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53685606A330;
	Sat,  5 Dec 2026 13:57:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HwHcELCX
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796479076;
	b=EQ/DXWgVqnFvgoRp3+pJljdjvWBKe1K1QHT3OMiAUBHhVPzQ5iLdiMKOGBn84lmgIfd7
	 WMWbVR2czrAdmYZLooOPHCpXobQ9lPqN2U0Ry9Mw8W37ZzaoeK+QXjD22PKCbxfY1Od5W
	 4M7UP6fpzrf9RcJ3N/6R2sA6Pg7BMjOdKdnP26Zt2aSkiyj8YSV0DW1N0oNMmFQeT9qlU
	 Jr4Z94Amy1jMYUXVQVsgUP5+LYJAmAweERvKS+MSSC4BrqNNGmskQ7MaHfgevkHwCQFRu
	 vZnjbabyenVkWQOnFwJRRAtgazYYS2Y85o4mH5zJvOoQiSHUYCopoSkCYjf3zl+OHFA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796479076;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:
	 In-Reply-To:References:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To;
	bh=6g06CrrYb2LF/Xl5ueQRIeunMx2CSpx+VF39Ufzfkto=;
	b=LAEO+Qf/PT5IzeSOpI3BREvJC4xKK/D0ykAy0tX1NU68vm7tEdh/17G2mAp+8qE4T2t1
	 ItKxcHQRkLSir32NglgaQb6QcJYSGFKHf2L4ZKl9ZrgWfer10PRMI6VAskID/CVnsbzSS
	 E+uxSUOp8I8XQsXlopYm+stTM1ZFyBmMTqooisojjyHJpNnMrWd+ob2rZZXCVYHxqdL/r
	 p5IUJj+Fn/adz+oQg8Smg9eUA7P5qeceHcIGuKa/pSMC5vR1Fl1IO5UptHmVgHQOdkIDY
	 qk9vDP1lHYwP1NZKlr0RpRzt2mcotLmt3Y879BuhUAdRsX4a/W5E2i2UoJGdHwRShRg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5295B1F0092B;
	Sat,  5 Dec 2026 13:57:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796479076;
	bh=6g06CrrYb2LF/Xl5ueQRIeunMx2CSpx+VF39Ufzfkto=;
	h=From:Date:Subject:In-Reply-To:References:To:Cc:Reply-To;
	b=HwHcELCXi/tEuUKwVtsKXRbsi8kaXpGbhqXqDbS3uHUlE4YJua5VVLKoUmYMUDsT5
	 OklcUBOfYUW0wSt5zBnilAuGbxofKHopuf5UfKaxzzRv9w19BE/GpQZuXZ+ap3CDtb
	 RFpGGcbwUSYrteZvBiexTLcp0GI4cGVzc6o60/Wfkr6x7dKHT+QZlGfzf0Hv5j86vr
	 pbeK9Y6WtTg0QixpdJKyCVPUeUDQoxDnthu+ggnCCUYIcPtAIidssEzdor2VOBS5zY
	 ZANAvzrSNElpHZDQwrULNMYBaUO2XcFoitaqq6npQBmbimbz86oJtgJlf++gAGDyuG
	 jFGsHQNbImPIA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D5AC55034B;
	Sat,  5 Dec 2026 13:57:55 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Sat, 05 Dec 2026 13:55:20 +0000
Subject: [PATCH 6.18.y] serial: core: fix NULL pointer dereference in
 serial_core_unregister_port()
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261205-serial-618-v1-1-ed1f370c3295@certik.com>
X-B4-Tracking: v=1; b=H4sIAMcXFGsC/0WNzQ6CMBCEX4Xs2UVawoq+ivHQn1VqSCFdNBrCu
 9vqweN8+WZmBeEUWOBUrZD4GSRMMQe1q8ANJt4Yg88ZdKNJ6abD4psRSfXIrT90RzItkYdcmBN
 fw+s7dgaqVV+/4fLj8rB3dktZKqY1wmiTiW4oSDj6ZZpGLHz/f4Bt+wDmfSr3oQAAAA==
X-Change-ID: 20261205-serial-618-e3d7596a366d
In-Reply-To: <2026100500-unmoral-shrunk-9a8e@gregkh>
References: <2026100500-unmoral-shrunk-9a8e@gregkh>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Tony Lindgren <tony@atomide.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Hugo Villeneuve <hvilleneuve@dimonoff.com>, 
 John Ogness <john.ogness@linutronix.de>, Lukas Wunner <lukas@wunner.de>, 
 Gerhard Engleder <eg@keba.com>, linux-serial@vger.kernel.org, 
 linux-kernel@vger.kernel.org, syzkaller-bugs@googlegroups.com, 
 Ruslan Valiyev <linuxoid@gmail.com>, 
 syzbot+9f57c1b2792029198fcf@syzkaller.appspotmail.com
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796478919; l=4002;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=nSM0U6zHApXfvWpqNs7KgWfXcBKW05PAM5iYMc274Fs=;
 b=EnsnIledAKxuJ+uk9HHwWqw04Ow/bx9p3Dvek4MRnzgnN5oHyvhLDhGTzsesxWTd8Mp8sq8Z9
 qJcFava2goKCETBxLKszINmUH0KzloQnBeZ1IjU6Z219KzWtboJfqEs
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com

From: Ruslan Valiyev <linuxoid@gmail.com>

commit 499485a67fbacf4d9afbdb43522388c64f853428 upstream.

port->port_dev is NULL when no port device is installed: it is cleared
on teardown, and never set if registration failed before
serial_core_port_device_add().  serial_core_unregister_port() passes it
straight to serial_core_get_ctrl_dev(), which dereferences it:

  KASAN: null-ptr-deref in range [0x0000000000000040-0x0000000000000047]
  RIP: serial_core_unregister_port
  Call Trace:
   serial8250_unregister_port
   serial8250_remove
   unbind_store

Return early when there is no port device, and read port->port_dev
under port_mutex.

Also clear port->port_dev on the serial_core_register_port() error
path, where the port device has already been removed.

Fixes: 84a9582fd203 ("serial: core: Start managing serial controllers to enable runtime PM")
Reported-by: syzbot+9f57c1b2792029198fcf@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=9f57c1b2792029198fcf
Cc: stable@kernel.org
Assisted-by: Claude:claude-opus-5
Assisted-by: Codex:gpt-5.6-sol
Signed-off-by: Ruslan Valiyev <linuxoid@gmail.com>
Link: https://syzkaller.appspot.com/bug?extid=9f57c1b2792029198fcf
Link: https://lore.kernel.org/all/20260826073237.1377668-1-linuxoid@gmail.com/
Reviewed-by: Tony Lindgren <tony.lindgren@linux.intel.com>
Link: https://patch.msgid.link/20260826084654.1392851-1-linuxoid@gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
[ adapted to 6.18.y: release the explicit port_mutex on early return ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
6.18.y takes port_mutex with mutex_lock() rather than guard(mutex),
so the new early return unlocks it explicitly.

Tested on v6.18.66:
- x86_64 W=1 build of drivers/tty/serial/serial_core.o, base vs
  patched, no new warnings
- booted base and patched kernels under QEMU/KVM with a PCI 8250
  port: unbind and rebind of the port and the tty_tstamp_update
  selftest pass on both. The syzbot NULL port_dev path and the
  registration failure path were not exercised at runtime.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.
---
 drivers/tty/serial/serial_core.c | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/serial_core.c b/drivers/tty/serial/serial_core.c
index ae42a067f20d..8847ebdcca2c 100644
--- a/drivers/tty/serial/serial_core.c
+++ b/drivers/tty/serial/serial_core.c
@@ -3380,6 +3380,7 @@ int serial_core_register_port(struct uart_driver *drv, struct uart_port *port)
 
 err_unregister_port_dev:
 	serial_base_port_device_remove(port->port_dev);
+	port->port_dev = NULL;
 
 err_unregister_ctrl_dev:
 	serial_base_ctrl_device_remove(new_ctrl_dev);
@@ -3394,12 +3395,26 @@ int serial_core_register_port(struct uart_driver *drv, struct uart_port *port)
 void serial_core_unregister_port(struct uart_driver *drv, struct uart_port *port)
 {
 	struct device *phys_dev = port->dev;
-	struct serial_port_device *port_dev = port->port_dev;
-	struct serial_ctrl_device *ctrl_dev = serial_core_get_ctrl_dev(port_dev);
+	struct serial_port_device *port_dev;
+	struct serial_ctrl_device *ctrl_dev;
 	int ctrl_id = port->ctrl_id;
 
 	mutex_lock(&port_mutex);
 
+	/*
+	 * A NULL port device means there is no registered port device to
+	 * remove: serial_core_remove_one_port() clears port_dev on
+	 * teardown, and it is never set if registration failed before
+	 * serial_core_port_device_add().
+	 */
+	port_dev = port->port_dev;
+	if (!port_dev) {
+		mutex_unlock(&port_mutex);
+		return;
+	}
+
+	ctrl_dev = serial_core_get_ctrl_dev(port_dev);
+
 	port->flags |= UPF_DEAD;
 
 	serial_core_remove_one_port(drv, port);

---
base-commit: 2c7bb1d0212c23234a9f85123eb7a36eecc76776
change-id: 20261205-serial-618-e3d7596a366d

Best regards,
--  
Dickson Wu <dickson.wu@certik.com>


