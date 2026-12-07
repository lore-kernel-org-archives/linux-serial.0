Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662773;
	b=GWK52gbWmU7B58QcjHyCC5I0T4cjmX0UYmkpXoTpKmHFYUTpHz7CRu+rspOA1oUXQqRl
	 lcl5L1MOK2vAoHBDcWqMwix3lT7FmXoaCtPT3MWBTrft2qECHwOQ8iKKWnOnuomGOliGW
	 jKIqgSn5yY9Osb/tdTe2NpS1augPekiLarAUdSG1uNBRWq79YUOLOYpdQas/HG3EFDjq7
	 3zfclvThPbpT6EPkJn94qTL9FVnVQFo7Fhgkh9BSRYuBcgl1xBXwBz0HyiCTo/UzGhoZE
	 rm3GeaT8Bk7lWMXotW0KTJ3rMcr+eT4yrN/yQD00LYsCncpF/kFBDConQ9RyHa7YZVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662773;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+UTL8Pr+v3RZ+YNlO9FS4pzQIbYyoRK/eltkwJsNvdw=;
	b=pLZ4nTcPjIQpmlKPpj/CCW2bQ1TuT6POkPr1hMcrAxrsdo4KSZew08VZHuL44QkCVFQH
	 kO3pFF9vjZeRGj8L2ZktYfRknlUp6Ugo2E6XXIQdOyRODg/JHyAsOEyVnjPHPfC+wc9Ch
	 5jEK9InFOkFGwfHEFhVbaFKGJypdMYHQ0mhwcTtxpEzTCQ2Vp7sUjgSQxu2WQTttSF14Q
	 62TDEr0FucLa6ESd5wvr47zKcxOel1HuolbJ/mL9dzJG4EqbBSED7jQ+7p7BsqYv2Y7nY
	 /ueSRjBVl8Cw7vceuBP/bQBw4OBzaqLE9afrDEc5BDEfpoj169Kx0gEK0wEDI04STDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="oIIi7gO/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95B67606A69E;
	Mon,  7 Dec 2026 16:59:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oIIi7gO/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CECA1F00A1B;
	Mon,  7 Dec 2026 16:59:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796662773;
	bh=+UTL8Pr+v3RZ+YNlO9FS4pzQIbYyoRK/eltkwJsNvdw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oIIi7gO/MIcl12PwjQjCj5GfsTUdJ3vsGbMAb8jEk2sVxx5aCmiz3dTVQPFjbrVcT
	 oPPYUM0O5NEbrpVat4y1uf+jLYrEH5w8RabV00IYTGdU4ouG5CSPkhGDshbTchFOd+
	 bNuS/PfI1L1Dcu5BxILx3U952aNQeSjZuZqjZmjEwAgbaVeunE6VieuraHdew/p2J5
	 Lq0zgg+MwdKTLIiDk13G3fZtat49NsLgySaVp3NZVeNbUCgeqq4BT3Dz0S9DmGku3u
	 8nDP6SY7ey3QSgyoeWzfYUwuHkRedrOqc3Y7loEvKdzmv2NTGolsqFjl3bAXpezE+o
	 W07HZQ+/R76vw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH 02/10] serial: ma35d1: Set and validate uartclk for port 0 in probe
Date: Mon,  7 Dec 2026 16:58:19 +0000
Message-ID: <20261207165913.619240-3-lee@kernel.org>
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

ma35d1serial_probe() skips setting up->port.uartclk when
up->port.line == 0, assuming the serial console already initialised it.
When port 0 is not configured as a console (or when clk_get_rate()
returns 0), up->port.uartclk remains 0 and causes a divide-by-zero in
baud rate calculations.

Always populate up->port.uartclk from clk_get_rate(up->clk) and fail
probe cleanly if the rate is zero.

Fixes: 930cbf92db01 ("tty: serial: Add Nuvoton ma35d1 serial driver support")
Closes: https://sashiko.dev/#/bug/linux-12897ba9-a25d-4de8-8e3b-517a610486e5
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/tty/serial/ma35d1_serial.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/ma35d1_serial.c b/drivers/tty/serial/ma35d1_serial.c
index a1c4535bb204..96c3b58d6d0e 100644
--- a/drivers/tty/serial/ma35d1_serial.c
+++ b/drivers/tty/serial/ma35d1_serial.c
@@ -734,8 +734,12 @@ static int ma35d1serial_probe(struct platform_device *pdev)
 	if (ret)
 		goto err_put_clk;
 
-	if (up->port.line != 0)
-		up->port.uartclk = clk_get_rate(up->clk);
+	up->port.uartclk = clk_get_rate(up->clk);
+	if (!up->port.uartclk) {
+		dev_err(&pdev->dev, "failed to get core clk rate\n");
+		ret = -EINVAL;
+		goto err_clk_disable;
+	}
 
 	ret = platform_get_irq(pdev, 0);
 	if (ret < 0)
-- 
2.56.1.915.g69d5ec7298-goog

