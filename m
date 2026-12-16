Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391751;
	b=e3tqAQO7UTr/vKXI7G4qLAvjQT6+irfSSgJaQPqx91698BX/MCJ7qhjbSU2Od9R3C2GX
	 lgw9XR+tL0q29px/bLislLjpmV8B3KrU3sCHNZzr49K+jneMrxzimOwaYsxdeOZo8Dj75
	 3WwwIy4v8PBhrksYoxlQCejiNKDdSpEbhyS51MM+NqwfwX5B7d6LlWp0hMvBhni0wN+D1
	 pjWB7kPep47z0G90Ev6rBZ58ujJQOvXfo/ma2DUktYDRQX+27SC1XCdjC1nzK/D4dKSQZ
	 7vB3r7soTUC2ewG+8SLT4Ltk/Piy3ZlUJT8H+Y9Gu+qLIqNxlLwdUh4EJ1OYgHm/Rpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391751;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=oPlHokLv63lwhNMDjZSJyzw9+0NL+WxOThtaKBMKCcM=;
	b=G6Zo1ICh2WlxqT5DSPJY66N2qiB5sY6lUpjXSBqtHw5iAhyXtJ8O7b8Y5J4x/QHcl4MC
	 oJWqG4rVIe49Mdp67hv6WCcugMHdXUzara6YmI4GPk6+yXtSx5WpgtKvqNlUQXtI6AfI0
	 Tj9CU5ksmDxpuamVAQqBprsyAC3/4B0QHGkt23zIyKOyvhEtoRdZPjDYegIN8sdaC5xxZ
	 qsm0i8JTjG5dKMvou0E2DSbO8ArvZYOnyOq5T2lrdcLJtUrOtnXBjO3/bNKPU+VdIDde/
	 mNHKKtsHGzog3VMqk4Z66TMUiEiIGgW2373m612q/ngYS61CEJ2Hi8wAoyg/MrKT3BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VYmyGgmE;
	arc=none smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42D1B606A68E
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 03:29:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42D1B606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VYmyGgmE
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-716c0217635so1327537eaf.0
        for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 19:29:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391750; x=1797996550; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oPlHokLv63lwhNMDjZSJyzw9+0NL+WxOThtaKBMKCcM=;
        b=VYmyGgmEKbcT1oKKu10oJncIk+GLB/sB4sE6HbcLr79+C3K6hOHXHueDsawAJV6ZmS
         pVfDq6QfhFBmbZ4O1YwmHFG9BdEoPTz74zldbtcot+J30x3zOWpnVDvetmmGZhJuuFko
         XvJKN+pDVs7oR2mdp+G5U9ZZ8oMSDE2XOCv2aehELuPDjG+iBJI0qDaCkuMAosGAdHSp
         COobQWGYyjT7SBcLOzLd+gS/Yhua11rsUyoajt99A5iwOdcMmZS2DqzAw7gfRyCNzXhM
         S1r0YSAY7zo4Piso2saHpzbNHCjCvATs5XM130itwwkDFXc+3gg++hPTC86UYgnFY2vn
         DvTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391750; x=1797996550;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oPlHokLv63lwhNMDjZSJyzw9+0NL+WxOThtaKBMKCcM=;
        b=OTSQOdXfKxc6O04d4N8dlXHByJ0VileqgjLdGjWxLjg/pdjaGkvQbaA7VWClPgDlgG
         NfuYoJsm2iL8Y/VPNvXVpX51znKqWNCNWYsaZxhQYH+zy4UsTblkWvGLPwmyUCKI8Wvz
         wFlWdhC1d3P9w0/y/LJWM+nSAc8UjaZDnmQq/vqjDwCYrOpF//k8Qb+PUV7Od4FVkPHJ
         XC8ST78+krQeswl3BjVG4CWGPcQOTHdz+0ZH0kMiKazzTMFte0j0r0Zru0VjLu6kFZlP
         bIBHZjFTbH9SFXkIBvMd/gYxfxNSbgCx+K+2evqhfvQdKn2cyni8NCJnCsVBJWwyXA9V
         iIYQ==
X-Forwarded-Encrypted: i=1; AL+hErH7YHWpEzsU2xeBEHhfNPR76O+xVFjUru19KAQ6DO2WGA2a2OGacLr4YlEU6eqJfm5zibmmPz86UbgkRMs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFSZZykwYtvVQExVFfnO4L4E58cdLsFO8R+7goxa036m9aO1QQT
	8aM4JiQQNS9SF3jY1/iKeMVzsrid9ULoZplKWJaPQmKSJEKCbVoAzKuM
X-Gm-Gg: AZFdTZd/9rvPuHuafrLJq/b0rJ9KGz9gdOtYXHcPTaQnVFTnvsgu+fln3b/e0T7J4sc
	/t1KyE6oDNS2FoUBTBsAKRefUAY/6XvON2XPNu4/qJn71TF7xDpcMWmGsbezJKEQm2cCqKRv9M7
	urJX6W8wPp4Uplnh2BgaGqvtjkgftXvfVPxtpq7Kz8VYUwNVuRgYvL7lu5dR6/Es9sWjfzRGbOA
	VJo83tMVVxmelG4cA5KvpnEby40Djco1rejPJ5YzM1w5KwGOi6FZ9VKKR+9FG2ztIRp1bsxOv59
	zfOgPPGtTw8ByMp6oujL62kFQIG8nryteafP0GCPgJBQcE/kGozAnPFoM7dYV79Eh8/1Dgnv8HF
	PzCSRDK1xmun5MDQFIp6ZuFEdsVYgQY484dywN4pNIcksSJ2H2OEaJNW4HNkXIYALn6n29sRBqb
	Oim7NjDV5j3ivR1fT+t7QUvlvmJXVXdDZfQlCJ6oFD6A9DEiFZ3hO8J2lEzulETYaTJb/mtcWak
	NZTay8DBytiMss54S+RnFHy4uz9d7kq4NXx56PMib1xRKN3K7LD0WUFeRUpcU1xyS4XKgi4mijT
	ru34PSDGzcjkDhHTQ94EJ6nT1vi4/sEEGfwkeMg3oF3oCvL6aWyOcfdgcGShhwXRosAnrXpHeZC
	bJYp6lumoOilsqvkBVfU0X/M5u9OXo4k7g4o46EBJuTD3yubqwA5aLOjVgqqunGjnT6KcMmnRMx
	8JxFadsU1jzaWb80BueQXAvpdlEn4js7QMO3lGzSsqZARnko50hMCnWWIbdwlyIohQhBCXExXRv
	rsuXPeg4wzgEc19VbAiP/xS
X-Received: by 2002:a4a:d0a7:0:b0:713:d536:1d33 with SMTP id 006d021491bc7-7200147ea7dmr403519eaf.46.1797391750291;
        Tue, 15 Dec 2026 19:29:10 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961e02a5sm4039854a34.23.2026.12.15.19.29.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:29:09 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 20:29:00 -0700
Subject: [PATCH v14 03/13] serial: 8250_dw: allow port setup to report
 errors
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
Message-Id: <20261215-submit-h616-uart-fifo-v1-v14-3-5236b215cfdb@gmail.com>
References: <20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com>
In-Reply-To: <20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 Benjamin Larsson <benjamin.larsson@genexis.eu>, 
 Christian Marangi <ansuelsmth@gmail.com>
Cc: Crescent Hsieh <crescentcy.hsieh@moxa.com>, 
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Return a status from dw8250_setup_port() and propagate failures through
the DW and LPSS probe paths before registering the UART. Use the existing
LPSS cleanup path to release board resources and IRQ vectors on failure.

Keep the current setup behavior by returning zero on both successful
paths. This separates error propagation from the configuration validation
that will use it.

Suggested-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c    | 4 +++-
 drivers/tty/serial/8250/8250_dwlib.c | 6 ++++--
 drivers/tty/serial/8250/8250_dwlib.h | 2 +-
 drivers/tty/serial/8250/8250_lpss.c  | 4 +++-
 4 files changed, 11 insertions(+), 5 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index 5414ba6ecb36..06cb9dec0db6 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -834,7 +834,9 @@ static int dw8250_probe(struct platform_device *pdev)
 	dw8250_setup_dma_filter(p, data);
 
 	if (!data->skip_autocfg)
-		dw8250_setup_port(p);
+		err = dw8250_setup_port(p);
+	if (err)
+		return err;
 
 	/* Use the platform BUSY handling even when dwlib detected DLF. */
 	p->set_divisor = dw8250_set_divisor;
diff --git a/drivers/tty/serial/8250/8250_dwlib.c b/drivers/tty/serial/8250/8250_dwlib.c
index 0a2bc8a3c91f..31d0c58e1d80 100644
--- a/drivers/tty/serial/8250/8250_dwlib.c
+++ b/drivers/tty/serial/8250/8250_dwlib.c
@@ -220,7 +220,7 @@ static const struct serial_rs485 dw8250_rs485_supported = {
 		 SER_RS485_ADDR_DEST,
 };
 
-void dw8250_setup_port(struct uart_port *p)
+int dw8250_setup_port(struct uart_port *p)
 {
 	struct dw8250_port_data *pd = p->private_data;
 	struct uart_8250_port *up = up_to_u8250p(p);
@@ -262,7 +262,7 @@ void dw8250_setup_port(struct uart_port *p)
 		dev_dbg(p->dev, "CPR is not available, using 0x%08x instead\n", reg);
 	}
 	if (!reg)
-		return;
+		return 0;
 
 	/* Select the type based on FIFO */
 	if (reg & DW_UART_CPR_FIFO_MODE) {
@@ -282,5 +282,7 @@ void dw8250_setup_port(struct uart_port *p)
 		pd->srbr = DW_UART_SRBR_0;
 	else
 		pd->srbr = UART_RX;
+
+	return 0;
 }
 EXPORT_SYMBOL_GPL(dw8250_setup_port);
diff --git a/drivers/tty/serial/8250/8250_dwlib.h b/drivers/tty/serial/8250/8250_dwlib.h
index ec3043cad899..7a823362e884 100644
--- a/drivers/tty/serial/8250/8250_dwlib.h
+++ b/drivers/tty/serial/8250/8250_dwlib.h
@@ -99,7 +99,7 @@ struct dw8250_port_data {
 
 void dw8250_set_divisor_dlf(struct uart_port *p, unsigned int quot_frac);
 void dw8250_do_set_termios(struct uart_port *p, struct ktermios *termios, const struct ktermios *old);
-void dw8250_setup_port(struct uart_port *p);
+int dw8250_setup_port(struct uart_port *p);
 
 static inline u32 dw8250_readl_ext(struct uart_port *p, int offset)
 {
diff --git a/drivers/tty/serial/8250/8250_lpss.c b/drivers/tty/serial/8250/8250_lpss.c
index ef390fca1ef6..b1edba4a5731 100644
--- a/drivers/tty/serial/8250/8250_lpss.c
+++ b/drivers/tty/serial/8250/8250_lpss.c
@@ -353,7 +353,9 @@ static int lpss8250_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 	if (ret)
 		return ret;
 
-	dw8250_setup_port(&uart.port);
+	ret = dw8250_setup_port(&uart.port);
+	if (ret)
+		goto err_exit;
 
 	ret = lpss8250_dma_setup(lpss, &uart);
 	if (ret)

-- 
2.53.0

