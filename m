Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519586;
	b=ZRDrBbSH9rNPeg5Bbx9sy1Lxu+ePdRbf9XcSnMvsaBDk4NJO2SBbeuVHIAC5Dg+yoRaZ
	 yazs0JXm4o/CamprcLOvMGoRTd+66XYmMiCP6vjJmsWqmxu10Jtww9dTGSto6LJ8U0Zlv
	 yRqH3iek1ZDyvhUPySZwvo8fPsWZGTVqxsZgENzLwRI7zsfLXx0jrMp2PhUD9PGhcKHob
	 W/G3eqIclPk7P/WiIWrWJYMOm3n4b3su4/aB0Z+d56uXIPVo75MM+vJag95+17A5Ax96W
	 0M3QePQslJP5RdOQco/Ed/nCSoBmaaHuPO/1XyERzy91YFdB/dXryb7J0AKLhhDiazQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519586;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TjjHnSB3QUtwlJBQM30s4avvTyZWzqnhbQf3+VpMxkY=;
	b=VFpEIsMpJHl9WbvtKawlzpaoiV9NtlpgJh5yZKYsvPaDIHGLPNPYhzBXlXuwfAV+XD9K
	 lQHcYOfPdGuHa9DSwxWGXy9bMUOpCzSKhhoWclM6gsrIbK5esqDCG87vdA2RUquL2JIL7
	 kp6y+vgC1BU0OnioRZQp8YPvx1Zd3bN4+VqIQnXmGaKJqeWd4SSN08SgrWxVkrcLQU+AT
	 uEQzTuTqioMlQTX28jgwy2Jlnp2XnOADpVWcCGv47fwYy4UvVpNRnV/WaKxUmpoelZKu5
	 W0rHEOMHmrdi+gJ4E+KJsA4snoeMcaTrZPG3LiHtN5yTFpzdtToowyvbGtCKbXYBsWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fs9Ktdyj;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60269606A329
	for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 14:59:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60269606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fs9Ktdyj
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ec72108a00so434266f8f.2
        for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 06:59:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797519585; x=1798124385; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TjjHnSB3QUtwlJBQM30s4avvTyZWzqnhbQf3+VpMxkY=;
        b=fs9KtdyjfR2X871IpVFBAWrRdr/FNa8AcV+ASKoUP1Xk/wU85LZvef/U/b7ZFOQLjE
         1VLcJZa0tYaV9G5DAdVScsVmWybOvwoevlc+EwCMRSvoRd/BdyGAp8RQl1+m+YfoWD9r
         GdXIzs8bzZ4ha+4ZvNMaibqg++jYGBwvBhTaDUv1RSf82XiFbE4XRrl7GpYxULss6HlR
         WIdolP7wB5zSzbvuXx9WDlYoBnzmkAR9WAV4ta7YkSOfityvLE3ZFKyKx6M8LU3lZHq4
         0kQj8mYSn/tj1zdJ6qHpnsPmHgDp7o1u4sx1v15hv8PhhlSOluwMYiTTrJy8SU02Hm5c
         rhjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797519585; x=1798124385;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TjjHnSB3QUtwlJBQM30s4avvTyZWzqnhbQf3+VpMxkY=;
        b=S9o3lT/5EutHJ3DZGMSU52qwLFAzPORnMRoOnr+TJx1+ioG5N34kJgUg7lVonos8I6
         9rdQzk6BeZwr744dTued+pFpyOb1WU8lvpLrXrqAHcHYrvZkTOjUJiN0lpEEAyu4B7f/
         JV95g2pki7QvWkYSQH0XJ9QDy+d0rdgB0C+pm3YcQ6pZyQvM2Ok9hWFCi2O9YW1deKGK
         6w1K4wZpKiOtUTG1iIw6F5Ti+fGox6+Zy1MN7P2AG9vc4w9/KPGzyM/iRQBlYsDIuQyw
         QG1wENHyaD94rlCsGNryMbF0C3WhSgGxhdnFMcgAmA5Cn6O8O/kIWuKyuV0mYioaI2wO
         cJsg==
X-Forwarded-Encrypted: i=1; AL+hErFYoaRx7z3vImyJRn4T9qmgV/x7NvxYDlf5olo4Vd7cnIeWnsM9Uw9X3q4Bx5V/mzhh2W90XZACi5tfXOA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQL4RT4nAXNNFIRWYjcVUqrGs7o7qU0gmVhYWWJp7Rfi9yFyph
	nq6KhBkRoSB3xt6MhuMTYIwPB2i0ia1pKLcvKiKCR8l+wo6KOLrYmXPZ
X-Gm-Gg: AZFdTZcWThNE5N3IvqguHpcuuHcVLlo5jzzMI7v4XDkya89h+ar5goZjcbB6FlTzwat
	KJ9VhH4VCj9dOq/XVlnW0Ra105urhuTjv6CbK3wVOJNIQEsKXhHCLUER+H8SPxMR/7Q0bEBOMCn
	y8kDEsxjlYE3Zz5lq/Mor4bPUDlCns/+VT8FUgQ3mnrGHjpRUXkgDdG6p2+dow65fmXYcyeBiu0
	TZDvaeT2N7qIjpzJTRaKoYmt3YGlG522v2Xs4QQlmz5gMLFLgKPoAzijhN6GEOr3HKfoMa1p+K6
	4CnkpEkJf4SF8nOSLuoMyjBVheEPCZUSw1XZX8adLsu6oGmBdnBmFF0KYGZ6yPfyfcwDuNDTJsO
	VPe49cYOvfRwNc+DWYZjYGbBOSjzzARzSjmcLwmT4gvncJ90J27qIAxH50X3P0ETtoD8rDTFlzC
	Rr32Txy+sC1PonGBtHNdue08uMmuQGJJzqA8m0DY8Dh6DuL5gd6r2wOUU8a+ymLqSSonHVNcJRW
	1BtUW1pRt5JKp/IBH4bHBXHGY2RJpgS4cxjqo5w2z3YXFRKdX8hzrEc25gRDNX4OdRoN7/Xbv7j
	qB9HIIc39aAsVzntZgPk/nuH355a/YFRqu+UymtJbkpcNhkH9QS5lX3YGnJOt/1UVJ+hApA0D9w
	94blulN0SdKBj4CNn
X-Received: by 2002:a05:600c:4e86:b0:4bd:8168:edb5 with SMTP id 5b1f17b1804b1-4bd9e069893mr43926545e9.2.1797519584482;
        Thu, 17 Dec 2026 06:59:44 -0800 (PST)
Received: from emanueleg-nb (93-38-146-150.ip71.fastwebnet.it. [93.38.146.150])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897b5d08sm223075515e9.14.2026.12.17.06.59.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:59:44 -0800 (PST)
From: Emanuele Ghidoli <ghidoliemanuele@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: Emanuele Ghidoli <emanuele.ghidoli@toradex.com>,
	linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Praveen Talari <praveen.talari@oss.qualcomm.com>,
	Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
Subject: [PATCH] serial: qcom-geni: allow the console on any serial alias
Date: Thu, 17 Dec 2026 15:59:20 +0100
Message-ID: <20261217145925.1129184-1-ghidoliemanuele@gmail.com>
X-Mailer: git-send-email 2.53.0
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

From: Emanuele Ghidoli <emanuele.ghidoli@toradex.com>

The debug UART probes only when its alias is serial0, with any other
alias, probe fails with "Invalid line N".

Serial aliases are board specific: they follow the UART names on the board
connectors. On Toradex Aquila the family specification [1] defines UART_3
as the debug port of the main OS, so the board uses serial2 for it.

The console currently uses a single static port with line 0.
Allow the console on any serial alias by turning it into an array
indexed by the alias, so that serial2 becomes ttyMSM2. Boards using
serial0 keep ttyMSM0, and more than one debug UART can now probe.

All debug UARTs share a single struct console. When one of them is
added and the console is not registered, the serial core registers it
and calls the console setup for the line selected by console=, which
can belong to a debug UART that has already been removed. Its static
port keeps the old membase, so check the port type instead: the serial
core leaves it PORT_UNKNOWN until the port is added and sets it back
when the port is removed.

The array costs about 6 KiB with the default of 8 ports. Since the port
count now sizes an array, limit it to 1-256.

Link: https://docs.toradex.com/116801-aquila_family_specification.pdf [1]
Signed-off-by: Emanuele Ghidoli <emanuele.ghidoli@toradex.com>
---
 drivers/tty/serial/Kconfig            |  4 +++-
 drivers/tty/serial/qcom_geni_serial.c | 25 +++++++++++++++++--------
 2 files changed, 20 insertions(+), 9 deletions(-)

diff --git a/drivers/tty/serial/Kconfig b/drivers/tty/serial/Kconfig
index 3864cef711a6..1790c9672aad 100644
--- a/drivers/tty/serial/Kconfig
+++ b/drivers/tty/serial/Kconfig
@@ -931,10 +931,12 @@ config SERIAL_QCOM_GENI_CONSOLE
 config SERIAL_QCOM_GENI_UART_PORTS
 	int "Maximum number of GENI UART ports"
 	depends on SERIAL_QCOM_GENI
+	range 1 256
 	default "8"
 	help
 	  Set this to the maximum number of serial ports you want the driver
-	  to support.
+	  to support. The "serial" alias of the debug UART, used as console,
+	  must also be lower than this.
 
 config SERIAL_VT8500
 	bool "VIA VT8500 on-chip serial port support"
diff --git a/drivers/tty/serial/qcom_geni_serial.c b/drivers/tty/serial/qcom_geni_serial.c
index 123d1395c7ce..9ea623385bb9 100644
--- a/drivers/tty/serial/qcom_geni_serial.c
+++ b/drivers/tty/serial/qcom_geni_serial.c
@@ -84,7 +84,11 @@
 #define UART_OVERSAMPLING		32
 #define STALE_TIMEOUT			16
 #define DEFAULT_BITS_PER_CHAR		10
+#ifdef CONFIG_SERIAL_QCOM_GENI_CONSOLE
+#define GENI_UART_CONS_PORTS		CONFIG_SERIAL_QCOM_GENI_UART_PORTS
+#else
 #define GENI_UART_CONS_PORTS		1
+#endif
 #define DEF_FIFO_DEPTH_WORDS		16
 #define DEF_TX_WM			2
 #define DEF_FIFO_WIDTH_BITS		32
@@ -176,12 +180,13 @@ static inline struct qcom_geni_serial_port *to_dev_port(struct uart_port *uport)
 	return container_of(uport, struct qcom_geni_serial_port, uport);
 }
 
-static struct qcom_geni_serial_port qcom_geni_console_port = {
-	.uport = {
-		.iotype = UPIO_MEM,
-		.ops = &qcom_geni_console_pops,
-		.flags = UPF_BOOT_AUTOCONF,
-		.line = 0,
+static struct qcom_geni_serial_port qcom_geni_console_ports[GENI_UART_CONS_PORTS] = {
+	[0 ... GENI_UART_CONS_PORTS - 1] = {
+		.uport = {
+			.iotype = UPIO_MEM,
+			.ops = &qcom_geni_console_pops,
+			.flags = UPF_BOOT_AUTOCONF,
+		},
 	},
 };
 
@@ -283,7 +288,7 @@ static struct qcom_geni_serial_port *get_port_from_line(int line, bool console,
 		if (line < 0 || line >= nr_ports)
 			return ERR_PTR(-ENXIO);
 
-		port = &qcom_geni_console_port;
+		port = &qcom_geni_console_ports[line];
 	} else {
 		int max_alias_num = of_alias_get_highest_id("serial");
 
@@ -1616,7 +1621,7 @@ static int qcom_geni_console_setup(struct console *co, char *options)
 
 	uport = &port->uport;
 
-	if (unlikely(!uport->membase))
+	if (unlikely(uport->type == PORT_UNKNOWN))
 		return -ENXIO;
 
 	ret = pm_runtime_resume_and_get(uport->dev);
@@ -1906,6 +1911,10 @@ static int qcom_geni_serial_probe(struct platform_device *pdev)
 	if (uport->private_data)
 		return -ENODEV;
 
+	/* Console ports are indexed by their alias, unique in the DT */
+	if (data->console)
+		uport->line = line;
+
 	uport->dev = &pdev->dev;
 	port->dev_data = data;
 	port->se.dev = &pdev->dev;
-- 
2.53.0

