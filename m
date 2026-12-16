Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400228;
	b=MlLKyNFEy0zB9YcZRUzM/ebe2jTVuyd30tiKsc27sDKA/a4LpnYq2cDdW9kk82yKQM+b
	 CwCWrW6/ffmydlTUFOVbI5TZSxuf4yJ5hfjrCl4A4BNgviIqOktrEXZaRjXEP26UQth1d
	 Pw9CRVZzi6A8vY1aavG0bcT0B39oDbCin/VbGzwTQUL+PUuysaMnxVMs/pQXyLKMirXnZ
	 quPTgpuCwspoUTYvDW8luwRah3V12zOxkJQEKY5rD7tZr9IvPvJCP3ygo2/pT/6twg3Yd
	 OZFXd6FdIkmkKBKV7lFjqTpaZCmAedJM2wYQoYLo+HwaDEFO90BS8I24bdmKkstEFcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400228;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=+NMh6QciUzUpR+0C27C0F80c7GB97hQ0Yn7U3z5WnjU=;
	b=RbP+rlc7L3thk+CjQiwYfpFnm2YcvWyH3RI5pF/EnE1E8FV0TIIF6ROMLrUP4PQ4vGwx
	 u6YJ1lyX8RpCHkQpLCs5bghUCxTW5n8CE9F0zbhUs/NMDQxbylvv1+L9tQyG2JYY77Ehe
	 h6gKKWRXygvdR4xw6F6lHgNOWMgyhE36rMGbFrMipQI4anewd7i2t69zdzW9DObUvKYBg
	 bcZfjV1gNGVj1R4usQ7QC0go12rOm4T8xdrr4ulLpHTlpNXHgJ9CuVnfOABbXMJd5VQ9X
	 U7tSXiJqEwWaweO7G4aVScpGjLU9j8GwjnhyL3DrP6MYn7tCsVxntrYXvRfCWD72F4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="i/2tnkCp";
	arc=none smtp.remote-ip=209.85.160.54
Received: from mail-oa1-f54.google.com (mail-oa1-f54.google.com [209.85.160.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E343606A684
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 05:50:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E343606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i/2tnkCp
Received: by mail-oa1-f54.google.com with SMTP id 586e51a60fabf-451a49abd8aso988857fac.3
        for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 21:50:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797400227; x=1798005027; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+NMh6QciUzUpR+0C27C0F80c7GB97hQ0Yn7U3z5WnjU=;
        b=i/2tnkCpX4mXxovUGI0BythQ8YYlcVhgzzfQE3Owp3VS99dfasP4N7YYxhiRbfCExH
         QkrQ/fNKl+Uf/JyFd1AdMqkCLEJ3ljZcWV+pq+LaDQntd4u8lkqsJUII0+lNn+uGbmn6
         vHjhbtjRSm8WtNowfeXbtgr9h85bmOYvWdGMnx5Tgp/8K5PVQx4DQiMl+hdHg5HvcdX5
         iwTRbCFsawuvvMmF5wcEOKWaiUYhOlAG1jQT+QccYUA99/6esHbe1ElWcnmZWbw8aw4W
         PeLZ+gtZJ9udFPBCQ2bjWwZZl/23/SmgOo6LkmDoG2D/o0D9iZccUSAVQefxZDy+MHKc
         V1TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797400227; x=1798005027;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+NMh6QciUzUpR+0C27C0F80c7GB97hQ0Yn7U3z5WnjU=;
        b=0nPGwGceVhns+lbxh55esguC47EExolTDfP52q6Ug54TWnCGrOLF6qbxTNbPFP8sLx
         f0u7hpFw2GvLL3JfUJXU3lUzhgsrw93sn01Sgv8Bvf/nqwDwbK3lj9s7rucWz2M6DO/1
         MbLCEh5jGEais3meqDlTNWvivNJzZbZ17kZFAdIamVb34GX1IemTFMbQ2M2tDYPAGlW8
         PKePZX6+rYlulDEjSZWIbb98Wm2vGzZv08no17PcuUxcUPcmiGyhLuOgE5qQKSdpIqCF
         IVUg6qlMlCqkGsmgVdlcVTQAk3B5VuhBpAeCznd+1rgsjgkt7RQgVAJ14dqGs1DyPFc+
         ZP+g==
X-Forwarded-Encrypted: i=1; AL+hErG68QiG4j0s0W/UaNX/B1MntKh0jpQhGKgJROz9hFbOOOsi0tZ7w8U4dUAXbdeT9yJtqV8GKOx+mDPOVtQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGBWYTB16lN/uxyBbxwQUPgtIpF5LgaIi1MrwZ0ONS1Pic+nc2O
	SFVlb3UjT3PdXy5VsGeImkqONS+N4aCLfCXUF2HGtPAfevmAs1NUJI1k
X-Gm-Gg: AZFdTZf1v3Y6XFBgkDlsvqa4bhcPUpTgi6ZK6JJde+mTDnfjM8HBZ6pII/K94DdVMSG
	ZDo7BjqHybInZ18vske9vIFT6Sfw9do2kjlK2z9GWpRqUML4dPozBtRyONpTbqYHAHF8dny5Psr
	l3F83Wh802Fzs3hcQQAcOVrhIUeLujQIAxS6qT8SCDAjn+ZDhHHwBWop0JiAC3zDPKSovA6Qajp
	Ty1ZBCj8MViO58PGMwp/kTZXpPB15PmLqgT3+W6xuHuvlh4K61pVqhTIL62Mbxp4Tez3wmSmBnn
	EKPschQ0lYWDSI+ByGjUL+H+0100GXNvbIM6eX5WtgOz0/MPuF6D61e/hYhhdKm5hS9f5PkF6ol
	/ZfqDSZTM9RYZkFil22EQderxoRbhNmQIxwV5FcIwU105Np4U/jrLFNqEoJWp8yKXJ0pCY/GEzl
	b8ON+L4IM2T4cXPhaCM+cSqjw79LHEDZ3jGhAsdBOwW4z5VQAZGRIqJbIHypJedndfiZRgrhfu+
	n1LNxmwnUxnvhvU2bpBh6rwLGxb1ihvBNfm5juhJjoFaywLiqxiIQKCDjGon0Q4d0AjkCxBumDI
	QttcgOnsqvPi9PXECIn7wz7oSHxWQu5GycmHfe8SyQvSCFbjFP5RFuUUh2F2gCupj5ZjjhIkAQL
	hCzN8zr+AetuZWph9ZcPuCgcGIDioPIFmcX5KFHV28sfxGSgehSme00KlwZS6kmDiVEOjJIf5Fe
	9jl4g7+OYJi5egfvPCu0h4FwFe+UCejc9G7QhSEhydyAb8af2qYNeu2WsNMpiR35mrCfxdn5Eay
	To=
X-Received: by 2002:a05:6870:d40c:b0:4a7:4a7a:1e27 with SMTP id 586e51a60fabf-509288cd091mr1431151fac.48.1797400227084;
        Tue, 15 Dec 2026 21:50:27 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506bc012308sm3795322fac.13.2026.12.15.21.50.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:50:26 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 22:50:13 -0700
Subject: [PATCH v17 4/9] serial: 8250_omap: quiesce DMA IRQ handling before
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
Message-Id: <20261215-submit-serial-8250-dma-cancel-v1-v17-4-24b663105f8d@gmail.com>
References: <20261215-submit-serial-8250-dma-cancel-v1-v17-0-24b663105f8d@gmail.com>
In-Reply-To: <20261215-submit-serial-8250-dma-cancel-v1-v17-0-24b663105f8d@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Raul E Rangel <rrangel@chromium.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Tony Lindgren <tony@atomide.com>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 Richard Genoud <richard.genoud@bootlin.com>, 
 Nicolas Ferre <nicolas.ferre@microchip.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
 Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, 
 =?utf-8?q?Pali_Roh=C3=A1r?= <pali@kernel.org>, Frank Li <Frank.Li@nxp.com>, 
 Sascha Hauer <s.hauer@pengutronix.de>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Fabio Estevam <festevam@gmail.com>, "Maciej W. Rozycki" <macro@orcam.me.uk>, 
 Timur Tabi <timur@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Peter Ujfalusi <peter.ujfalusi@ti.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, 
 Patrice Chotard <patrice.chotard@foss.st.com>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, imx@lists.linux.dev, 
 linuxppc-dev@lists.ozlabs.org, linux-mediatek@lists.infradead.org, 
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

A pending UART interrupt can restart RX DMA after the final flush or
restore TIMEOUT_BEHAVE after shutdown has cleared EFR2. Draining the IRQ
before releasing DMA resources does not undo those register writes.

Check the existing DMA shutdown gate under the port lock in the IRQ
handler so a queued interrupt cannot restart receive processing after
the final flush.

Clear EFR2 after draining the IRQ so an in-flight handler cannot restore
TIMEOUT_BEHAVE after shutdown has cleared it. This also waits for the PIO
timeout workaround, which updates EFR2 outside the port lock.

Fixes: fef4f600319e ("serial: 8250: omap: Fix life cycle issues for interrupt handlers")
Closes: https://lore.kernel.org/r/sashiko-outbox-206203@kernel.org/
Reviewed-by: Raul E Rangel <rrangel@chromium.org>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_omap.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_omap.c b/drivers/tty/serial/8250/8250_omap.c
index 818524da0d7c..6bc147769682 100644
--- a/drivers/tty/serial/8250/8250_omap.c
+++ b/drivers/tty/serial/8250/8250_omap.c
@@ -789,8 +789,6 @@ static void omap_8250_shutdown(struct uart_port *port)
 	flush_work(&priv->qos_work);
 
 	serial_out(up, UART_OMAP_WER, 0);
-	if (priv->habit & UART_HAS_EFR2)
-		serial_out(up, UART_OMAP_EFR2, 0x0);
 
 	/* Synchronize UART_IER access against the console. */
 	scoped_guard(uart_port_lock_irq, port) {
@@ -804,8 +802,12 @@ static void omap_8250_shutdown(struct uart_port *port)
 		serial_out(up, UART_IER, 0);
 	}
 
+	/* An in-flight handler may still be using up->dma. */
 	disable_irq(port->irq);
 
+	if (priv->habit & UART_HAS_EFR2)
+		serial_out(up, UART_OMAP_EFR2, 0x0);
+
 	serial8250_release_dma(up);
 	up->dma = NULL;
 
@@ -1302,6 +1304,11 @@ static int omap_8250_dma_handle_irq(struct uart_port *port)
 
 	uart_port_lock(port);
 
+	if (up->dma->shutting_down) {
+		uart_port_unlock(port);
+		return IRQ_HANDLED;
+	}
+
 	status = serial_port_in(port, UART_LSR);
 
 	if ((iir & 0x3f) != UART_IIR_THRI) {

-- 
2.53.0

