Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796378262;
	b=ejSp/NEvvGHrW9K4CHCA37X63zM0bVwA0ihBlwZF2NvBeVNfI0k5r6T27CtC6DMLlHRo
	 b4vJrBgoEUv9pZ6JjK/qC4YT7CZ86cgwXcXU5aRLPhWMU35ZZOJzcAL6V86NiliUGyELg
	 3mg6q2YJy10MmhMFGlQCpepHssM5lawbiNj+4+h7yJS0WQC/3M+OYhgPWr4V8e/iF/+5s
	 313DGAK42QYEzlYwxuiFPbT67YCs4YnnvZP6hg2enqpfzL0Ijv24RffWz0x7YH8GzUSPw
	 emwErTStDrsNCZbUJ2AqoaQhsfcbylaCQJlGku3gFvoB2X/dMlzjjfL+/sGgTHiy9wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378262;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=ZEVbqJPemSqfdv/UVfmSQEsHEqNxqI9uglrMEhmDc5M=;
	b=Mq23H9+MwbKtF/YQ7GxjJ99dFQWUugEAYTe5+vlq+yJLQgPNDluHXL265YOV5mc0AJh7
	 Nwk89w8qjoJhdB4/Y0S79ZRYbd7glgHx9+MTjmdnEst5gw+J8Fvo8EnqbFe1Te3bYYunx
	 9SKqcLj/IDm4TuGCtM+QEGOKrjSC0cEmbzzQoPO3yCUiL/5zJE6O2zfbWlj5K78C4EJKD
	 RRkSf1Q58ycfiNI0hY4ku2wVj+RmDa5BW7houzAmu0wd147eaQRMVzIYsIu0/COrgHEEY
	 w9YvEiWXFORq3zNE/kujh6q3vBUGbP/15Jxo012QrOcdIoQgC/+QLlEDnqWPtTjkG8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vLwTYMt8;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CA63606A683
	for <linux-serial@vger.kernel.org>; Fri,  4 Dec 2026 09:57:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CA63606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vLwTYMt8
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-86156cf8a7eso1444213a34.1
        for <linux-serial@vger.kernel.org>; Fri, 04 Dec 2026 01:57:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796378261; x=1796983061; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZEVbqJPemSqfdv/UVfmSQEsHEqNxqI9uglrMEhmDc5M=;
        b=vLwTYMt8/W8b5s3+VYdHYsMASFagFhaVrxxBlIa/GCaSZk5Xw2aRtmA4jAe/rXaaAO
         VFti7MbAIR7GIOec8OvnAyuskwyFTGGyj2s2QUFt1EdvhjQcu2cMGcHPuc7WdsZyAOFq
         lmVuqZd01kampbgqSBgETQYvw2Pr15lRS3CBZUoJWKjye6ZsYu7LOSUWWUcbBRb3hCmd
         teZNreCJHekdsmJ/aifYIHCD+1+vsVQH+xfZkjSU1PvbWkO0U/5L+Ugs6sH401s1INkg
         3Uf0clleFFgEZDw8e5/WA/Pfkb7OVaCc1zXPyy+XhqyIi9zvIgy3KEov/owKWg4jNr4G
         UBPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796378261; x=1796983061;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ZEVbqJPemSqfdv/UVfmSQEsHEqNxqI9uglrMEhmDc5M=;
        b=2oTrqR6PwIANqDOLufijC33xMQEysUDf+/t2IHKsWEpSGXW+6lqwP8R4GbN/jzFmHa
         qJSifSG6ELjUnNrtR47ZFYGQTvvoior00Q8jkCnsbdg6uApv+gvHflz0JgDx3Zy5F0NT
         ILfMWBn6u9XgFTC47hOf2qX1su4doTBeRWhHwEie62XyXibNh8ZsXUN7ElBsdEY66PVj
         rG6pUvQ0I2RAsCOYtJji0vOLfc7mDI9sanWbeec2ySDRhEKZyMUtHXneSEmPHlcd+FNS
         QRKVCnHZXnRYayfflpV1Dg0sr3TMlrTQMIuC7XskbFJ222rNWVEwx+xdqFCsUZj6NrCr
         aWUA==
X-Forwarded-Encrypted: i=1; AL+hErH0NgHhBrkbCwYy1TmVWaKI5Xo82FZLRNVEOqduNd69A1YqxlZBfz36NPit2m7mJaetewhOsPsQCuqKkt4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9qIp13dTvjQOY4vqMZWlcOsaN2hu6SpOyWvGaIBkjb1dqeYWP5
	/pzCgN0ea87oh8JpjeJqx+WpULeUIh11Dsh/3WrLV9hRkk0fNH5U/v77
X-Gm-Gg: AZFdTZcdytju6JwP7brJUY+t7Ik2ZwWEPEUNMawa4lZyVYsm+SxnwMshuBc/nNJrQEJ
	0GKlmluOrXUDE6hUKaopAvrbNe+aE7ZYGusOw1du+0X5Ugt++R+fb6NcrHCvMLlBV/CBVvWbY+U
	FzUsmWCB9u7ZI9Rkf9RuapG4Vz+otDEgEPGrTZ14yYUxU4Egk+Vy4q9QvzvjLSJV1X6gHfWqfSR
	5Fg/soN8MsWoD+Z6SwAOOtEZ3HVm1ZEb6HCZLal0INZT0aVjz22cRsCNC77iaqXTDc5paeKDEyT
	BSiZ2sZDGNUG7vMVI/zkzUoHMTfDrt3CEZHf8Lob8AaICdBLSJHoo0oozSjjnKfgv/UH0ujY4QI
	QuCQH0sWlrk//1QH22j5mSmlGRXWn4b4M2gyJphOk71E7lYLRHFWqN+wgUHeqLiCVJhWNxwVKkc
	CjdKChjuaNZBH88GP5ecGIz0fAjtyU3Ka5P0phhshqbnq2wdukkjAL02ns1PMmNeSe7j6YCGaEi
	72SdxO2/AhoIwiPzQAdj5dGXlXcLj0JonODCm+boD9RqrMCJ5Mn32MXvShJ/8/fE7aLRj45WVEh
	vxOCzYisvqlqoS6bIRtCay3zKtJ95EfMzZdfNxOhnD1slR7onyH7ivEQow8eQ3ETYHhLm2x9wrf
	Su0lCwRmbEUE9NEMd0iSZoGnvwwPHrJBHRtSd8ev5HSBihpoRqJZfSfWs+sQ9nqMr1jH7T2dKk8
	YuZ3IBSrj3V9+iDo+F53K0qhUAkrN/hilTeWxI6cSGIB+DLVt+kO9wiz1lC+qxEcrYMAEOrigIZ
	3vX
X-Received: by 2002:a05:6820:61e:b0:71b:8112:ff69 with SMTP id 006d021491bc7-71bf20875a8mr783223eaf.37.1796378261215;
        Fri, 04 Dec 2026 01:57:41 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71bef100275sm2010878eaf.6.2026.12.04.01.57.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 01:57:40 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 02:57:35 -0700
Subject: [PATCH v2] serial: 8250: release the transmit PM reference on
 shutdown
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
Message-Id: <20261204-submit-serial-8250-tx-pm-shutdown-v1-v2-1-f32936284ef7@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5WQwW6EIBCGX8Vw7oiy21Y99T0aD6Aj0FW0MFo3G
 9+9sCa9N4HDPzP88/08WEBvMbAmezCPmw12dlGIl4x1RjqNYPuomSjEW1kIAWFVkyVIz+QIlXg
 tgHZYJghmpX7+cbCV0Ku6qMu+x2p4Z9Fq8TjY/bnmsz119PnCjpJ3mlAyICgvXWdSiejO4wWHO
 6W2sYFmf39ibmWy+SdRPCUUWNVXOciLUtWHnqQd826eWHucSB6/1/gBdHKeSOQRm8wQLaHhXFv
 Kb+gdjvnsNV9WxUM38dG6dednI81w7VHfTEqQR5n9JWmP4xfDup10cgEAAA==
X-Change-ID: 20261022-submit-serial-8250-tx-pm-shutdown-v1-db9091dde8f7
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Raul E Rangel <rrangel@chromium.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Tony Lindgren <tony@atomide.com>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Transmit holds a runtime PM reference until the transmitter-empty path
clears THRI. A hangup can shut down the port while that reference is still
held. Shutdown clears the interrupt enables and stops DMA, leaving no TX
interrupt to release rpm_tx_active. A suppressed DMA completion cannot
release it either.

Drop the transmit reference after shutting down TX in both the generic
and OMAP shutdown paths. Their separate shutdown PM references keep the
UART accessible throughout cleanup. The exchange in the helper also
handles shutdown after the normal TX path already released its reference.

Fixes: d74d5d1b7288 ("tty: serial: 8250_core: add run time pm")
Reported-by: Raul E Rangel <rrangel@chromium.org>
Closes: https://lore.kernel.org/r/20261022152019.1621716-1-rrangel@chromium.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes in v2:
- Rebase on current tty-next for resubmission.
- Link to v1: https://patch.msgid.link/20261022-submit-serial-8250-tx-pm-shutdown-v1-v1-1-0e894afa3bb8@gmail.com
---
 drivers/tty/serial/8250/8250.h      | 1 +
 drivers/tty/serial/8250/8250_omap.c | 1 +
 drivers/tty/serial/8250/8250_port.c | 5 ++++-
 3 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250.h b/drivers/tty/serial/8250/8250.h
index 21ed9c41b751..4a7d26e2dbf0 100644
--- a/drivers/tty/serial/8250/8250.h
+++ b/drivers/tty/serial/8250/8250.h
@@ -190,6 +190,7 @@ void serial8250_wait_for_xmitr(struct uart_8250_port *up, int bits);
 
 void serial8250_rpm_get(struct uart_8250_port *p);
 void serial8250_rpm_put(struct uart_8250_port *p);
+void serial8250_rpm_put_tx(struct uart_8250_port *p);
 DEFINE_GUARD(serial8250_rpm, struct uart_8250_port *,
 	     serial8250_rpm_get(_T), serial8250_rpm_put(_T));
 
diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index ed0b8f125332..bdef7c4b6b20 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -795,6 +795,7 @@ static void omap_8250_shutdown(struct uart_port *port)
 	if (up->lcr & UART_LCR_SBC)
 		serial_out(up, UART_LCR, up->lcr & ~UART_LCR_SBC);
 	serial_out(up, UART_FCR, UART_FCR_CLEAR_RCVR | UART_FCR_CLEAR_XMIT);
+	serial8250_rpm_put_tx(up);
 }
 
 static void omap_8250_throttle(struct uart_port *port)
diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 36b2b0a2c05c..d8a5ca46d9a9 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -672,7 +672,7 @@ static void serial8250_rpm_get_tx(struct uart_8250_port *p)
 	pm_runtime_get_sync(p->port.dev);
 }
 
-static void serial8250_rpm_put_tx(struct uart_8250_port *p)
+void serial8250_rpm_put_tx(struct uart_8250_port *p)
 {
 	unsigned char rpm_active;
 
@@ -684,6 +684,7 @@ static void serial8250_rpm_put_tx(struct uart_8250_port *p)
 		return;
 	pm_runtime_put_autosuspend(p->port.dev);
 }
+EXPORT_SYMBOL_GPL(serial8250_rpm_put_tx);
 
 /*
  * IER sleep support.  UARTs which have EFRs need the "extended
@@ -2486,6 +2487,8 @@ void serial8250_do_shutdown(struct uart_port *port)
 	 */
 	synchronize_irq(port->irq);
 
+	/* TX interrupts can no longer release the transmit reference. */
+	serial8250_rpm_put_tx(up);
 	serial8250_rpm_put(up);
 
 	up->ops->release_irq(up);

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
base-tree: https://git.kernel.org/pub/scm/linux/kernel/git/gregkh/tty.git tty-next
change-id: 20261022-submit-serial-8250-tx-pm-shutdown-v1-db9091dde8f7

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

