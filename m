Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662822;
	b=Veir9eeBCaSAEWhIVddT3IV2AAD5obCOD/5i4GuqpaNqhngUuQESK2c/SHh59nYaqEaq
	 ijHLqBvkdjsgC9OZwcffpC5BkoPfvxHZ2/Acj3D2sxOFLIWMjOIgHdvHvYOw69nqu3/s/
	 Di6BPcddh+/IqGGTPPEKZv0TioQRnL6B0IDLuto8KHP2pjt/+YlnfJVTxT8RonYPt/RSn
	 Sn23SetmjIRgw11aVXW5kCKVX3LRp+g2enpEqY/OSYhnbDpcyB7omUXNTSSGyrAlGZA/P
	 AdY+2ITcA2NrVjwkubUXr8QjIGOCo1vqxD3cYr2lgzhSFDDIYJyt2bapatgdk6iPhjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662822;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=8BgfmkK37lDWckzHfwem6vimHmIdtM2Su5Yb1vNQQKI=;
	b=cGURxZ6/MSlU0OL9vi2fUbcvRKoDUsE3wcc71ViWG1nhabx2aJ/Y2MCJgBONA61a8jNT
	 VaRHlP3baB6e29tmGiLBL1S6CIUcr9OpXaY6hSy/sFPZ2qIawGtgoRGeBYZ+hQ0eN51DR
	 EIUfGlI2mgXP4e6X3c1MaGBb+aQCUqH5FcGmB5m+ZUmKHmlukWndNitPE/JaWcSjWxqjS
	 iFVVJUKEGWX3g3G3MVBvPzOaZfA6PdwMlhelqQz6OEBSkPdzFKTTu7nykTZGKSj2fYsmH
	 10Rif8bXZi1BBEHLFfb6FKkXkRT1UtwAxARnOVZKVbxn+IsMP5rfMyPU1ctwMuYBprw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KygKI+vL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AD95606A31F;
	Mon,  7 Dec 2026 17:00:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KygKI+vL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1764C1F0093B;
	Mon,  7 Dec 2026 17:00:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796662821;
	bh=8BgfmkK37lDWckzHfwem6vimHmIdtM2Su5Yb1vNQQKI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KygKI+vL5tc7i3ZxuiUS/BQrUdA4bafUGjeQ4ZYNqNw++x60i0rvj0QJOoeLZSnso
	 FfphPOl39v/+u14HSI1Dq7fhAlcXip+gOwnmScf93SOwe/xieX5pHUWym6BLSbIS6A
	 8I2b/AETR2OS1djnnZd49PAq7WmLKsY4YuKzKOKJcp6BziVxW8SDKZC1lql4e//+Oy
	 rTYruCUW8VND7D+SoML4UxQQjLyaYaBEleLbAJPSY4w2Fkzhb3TrlwuayVXd2g1RuF
	 GdtQfXO8TbACyX1a1VSe5wdoT6vZcm37mt5PmyfTLKAQF8Gqj7rJn9Tzt1Rwr8kDuG
	 cUWMCfffwumSQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Vineet Gupta <vgupta@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Hemanth Selam <hemanth.selam@gmail.com>,
	Dongliang Mu <dzm91@hust.edu.cn>,
	Ke Zhang <m202171830@hust.edu.cn>,
	linux-snps-arc@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH 09/10] serial: arc_uart: Implement remove callback and clear membase on failure
Date: Mon,  7 Dec 2026 16:58:26 +0000
Message-ID: <20261207165913.619240-10-lee@kernel.org>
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

arc_platform_driver registers a UART port in arc_serial_probe() using
devm_platform_ioremap_resource(), but does not provide a .remove
callback and leaves port->membase populated if uart_add_one_port()
fails.  Unbinding the device or unloading the driver therefore leaves a
live tty port pointing at unmapped I/O memory and freed devres state.

Implement arc_serial_remove() to call uart_remove_one_port() and clear
port->membase, clear port->membase if uart_add_one_port() fails, and
require port->type != PORT_UNKNOWN in arc_serial_console_setup() so a
concurrent probe of another port cannot re-register the shared console
during teardown or before uart_configure_port() configures the port.

Fixes: 8ab5fc55d7f6 ("serial: arc_uart: fix of_iomap leak in `arc_serial_probe`")
Closes: https://sashiko.dev/#/bug/linux-7d7dec2a-1e35-4937-b0ff-4dbeeb3017fc
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/tty/serial/arc_uart.c | 21 ++++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/drivers/tty/serial/arc_uart.c b/drivers/tty/serial/arc_uart.c
index 3988e5958896..ca07c11844de 100644
--- a/drivers/tty/serial/arc_uart.c
+++ b/drivers/tty/serial/arc_uart.c
@@ -489,7 +489,7 @@ static int arc_serial_console_setup(struct console *co, char *options)
 	 * init yet. If so, defer the console setup to after the port.
 	 */
 	port = &arc_uart_ports[co->index].port;
-	if (!port->membase)
+	if (port->type == PORT_UNKNOWN || !port->membase)
 		return -ENODEV;
 
 	if (options)
@@ -570,7 +570,7 @@ static int arc_serial_probe(struct platform_device *pdev)
 	struct device_node *np = pdev->dev.of_node;
 	struct arc_uart_port *uart;
 	struct uart_port *port;
-	int dev_id;
+	int dev_id, ret;
 	u32 val;
 
 	/* no device tree device */
@@ -624,7 +624,21 @@ static int arc_serial_probe(struct platform_device *pdev)
 	 */
 	port->ignore_status_mask = 0;
 
-	return uart_add_one_port(&arc_uart_driver, &arc_uart_ports[dev_id].port);
+	platform_set_drvdata(pdev, port);
+
+	ret = uart_add_one_port(&arc_uart_driver, port);
+	if (ret)
+		port->membase = NULL;
+
+	return ret;
+}
+
+static void arc_serial_remove(struct platform_device *pdev)
+{
+	struct uart_port *port = platform_get_drvdata(pdev);
+
+	uart_remove_one_port(&arc_uart_driver, port);
+	port->membase = NULL;
 }
 
 static const struct of_device_id arc_uart_dt_ids[] = {
@@ -635,6 +649,7 @@ MODULE_DEVICE_TABLE(of, arc_uart_dt_ids);
 
 static struct platform_driver arc_platform_driver = {
 	.probe = arc_serial_probe,
+	.remove = arc_serial_remove,
 	.driver = {
 		.name = DRIVER_NAME,
 		.of_match_table  = arc_uart_dt_ids,
-- 
2.56.1.915.g69d5ec7298-goog

