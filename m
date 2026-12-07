Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662829;
	b=ZDIebRk3AvFcP/NcFLwwpTXXc518+DRHFJFWLERC7KGEZRAYVTlNDGbNJSGqu0eRGObp
	 4LzkF/YZAu4cTwXx5fKZ8CrLCeHGvn8JdZoW4Yo3KpVkwo8BCtIb4kjq34TsdKDOf0tI0
	 uBAJ3Ux+2FOmz8wGyVpMNizT2HCKyzW1Ucg9rEHK/9SKgIzAq5Kx2yXWy1EaSMkNdGSHo
	 DOOTCqPd3zE/RR2/4DNoXjh5MzHfv0gF5pDZNCyDpTwlMHz2sPVCDtz8Yiq+Ks0fszlA8
	 a0ftjwljjxmPMp5UgGC0QUBRLYQmO3eDEetPEHZMHQgloTSlUpXC05TwDYfKSY6SnZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662829;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=T2vti2reg7w+CnI9BPFHPX0w6Ly4lheuWcEdstNrJkY=;
	b=J8NYFlA4cy2k4h2MVt3hLk3F9BEDrLQ/h3B1TesIRuQeihPetbh/EJ1c1EnJFenOHLJm
	 4FofX/tkczTeZJ4f1yEzXXVV3AkzZfazbwD64ZWWR6pjL9H54+nnd+msJyKU/y/mXMUTv
	 xvyDHNJRR/od/n66ArzKyUWynLsqugEaZ6J9CI+s2p/DB1OgDLsnTW7biV9Ps1rh2aQ7q
	 oI28WJ8NJznHV6m67Zki2vCbS4VReFsVGrqHGJzIWg3I7ICMP0sKOHntks/R02ctzOgD/
	 B0gEovWPdSTN9crsmJWAP1iS6Qnuu4ShWsTL3wzk2WRnlillM3S0ZFq7KYZU54bj0/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gm7pnQt/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80AE9606A31F;
	Mon,  7 Dec 2026 17:00:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gm7pnQt/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 498181F0093B;
	Mon,  7 Dec 2026 17:00:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796662829;
	bh=T2vti2reg7w+CnI9BPFHPX0w6Ly4lheuWcEdstNrJkY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gm7pnQt/dY0OtgfEU28TeBPRhTAFGmcpxuVXkfWgOxC+mhehOnq2IgFR+ZnGo8FAS
	 SnX0CaNJqllwdWdltp5l57LoX3rx5/CIsAyY0j6KXLYOYTfXDhEnwhhVeJV/lzzPlu
	 UWqAvPMeeayzUi3qu0UzR0XbUTM7MvYafGZ/dx50FPv6Kwqo80CVQQqfdwB1e7XQAX
	 E8WXo8ORBagoz9dXZTsDwuiejnyapFkeYsyKUaKF4Ry9ofc+mtbuSr4DSIbPSCH0Wb
	 Ztk3we85ZBGgKxxSATkA0CFSrQlZQXLslTTTpn4V8l3ViEuEs5o3RmB3usGPCavhdH
	 RAJeR1sZ3zFcw==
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
Subject: [PATCH 10/10] serial: arc_uart: Avoid storing ERR_PTR in port->membase
Date: Mon,  7 Dec 2026 16:58:27 +0000
Message-ID: <20261207165913.619240-11-lee@kernel.org>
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

arc_serial_probe() assigns the return value of
devm_platform_ioremap_resource() directly to port->membase before
checking IS_ERR().  If mapping fails, the static arc_uart_ports entry
retains an ERR_PTR value that console code tests only against NULL,
resulting in an invalid pointer dereference.

Validate the mapped pointer in a local variable before storing it in
port->membase.

Fixes: 8ab5fc55d7f6 ("serial: arc_uart: fix of_iomap leak in `arc_serial_probe`")
Closes: https://sashiko.dev/#/bug/linux-f8b0383b-3b62-4e9f-a7b2-9aa2f5cb1340
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/tty/serial/arc_uart.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/tty/serial/arc_uart.c b/drivers/tty/serial/arc_uart.c
index ca07c11844de..55526de22e4a 100644
--- a/drivers/tty/serial/arc_uart.c
+++ b/drivers/tty/serial/arc_uart.c
@@ -570,6 +570,7 @@ static int arc_serial_probe(struct platform_device *pdev)
 	struct device_node *np = pdev->dev.of_node;
 	struct arc_uart_port *uart;
 	struct uart_port *port;
+	void __iomem *membase;
 	int dev_id, ret;
 	u32 val;
 
@@ -601,11 +602,12 @@ static int arc_serial_probe(struct platform_device *pdev)
 	}
 	uart->baud = val;
 
-	port->membase = devm_platform_ioremap_resource(pdev, 0);
-	if (IS_ERR(port->membase)) {
+	membase = devm_platform_ioremap_resource(pdev, 0);
+	if (IS_ERR(membase)) {
 		/* No point of dev_err since UART itself is hosed here */
-		return PTR_ERR(port->membase);
+		return PTR_ERR(membase);
 	}
+	port->membase = membase;
 
 	port->irq = irq_of_parse_and_map(np, 0);
 
-- 
2.56.1.915.g69d5ec7298-goog

