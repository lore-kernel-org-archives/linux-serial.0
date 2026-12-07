Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662814;
	b=IkmbvmwCnw0zrsIuuV/I9xfWdtBoOZNzmQOegqYFJSDc6qDbDAwbdz9TGoBdFNfVcXHj
	 3O38vXFyqvvzs/mlOXUnvZE5ktxHRZ8sGeNgD5FCo2AUGje5BGL36kEJgxgDXsHwfxgN/
	 exUTVc5z0PHQHp7an3/NnXXSbVAcs0yopjoEwnYOBFqy6zWZri3ByMgfW6e3yH9lUZU+i
	 qFGUx0Ps7NroSrpHSa4Mb5soZJG0yr6Oi1aUewatEzMId2Z9+qzXJRI51QgCEY2lQiJOz
	 pfLi6SgPLbw8MpvoloEjMEGMNkpW196yJZrdqhQEsGBad+D1m/nHltQVVNUzBs0DOpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662814;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/PhtL2tG2LYWwmTrCGkmjw4Wt5dZyrQDE6Oa39bSiLw=;
	b=19HlfM7hEYQUP4goiLnlmnLNJOWLLKCZEmaDUvv16LzxsJjOJPvWeEedfOaXadiGmnhW
	 KKZpRB4K1YfWiJ81MYIQjqsU1cnTI54i/Dyg76h2WDHVk2MGr1UbELrdarLtNbEectNa/
	 W7rV/xQh39A+1DZseP5NYxWW0UOZKSG6dDGhg3j9c6FiNDbCCelUeIxbN/vZ1Uqk8BZjD
	 C8oL9ejhwQTKZ79bTDZSilvuvyH6nRDaDq9a6fR3dWVqwqm4zpkFK73hSeBqwNsaLsJdR
	 WJ8EnEUJwgfTjtqmKGAJIEIo0TGJTzecZTqG6fEJasEUTyJaIxc9BqQeS344nlzLjGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OMxpYdRE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCF72606A338;
	Mon,  7 Dec 2026 17:00:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OMxpYdRE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28BC81F00A10;
	Mon,  7 Dec 2026 17:00:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796662814;
	bh=/PhtL2tG2LYWwmTrCGkmjw4Wt5dZyrQDE6Oa39bSiLw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OMxpYdREEkrzZoUU02ICblgSEGzMWRgx91EfwLIYIsjWk7o8u+GgilRYfaYydeInp
	 PCSkVdFaGKLPHCoZmrHP4oEfkv26g5SdXUlgoVa8vTMaEY+ILZG2Hpxwo+MgL22vmW
	 BJjda1OyTRb0N1IRTLu7YD7vx+rfp2TQIejvV9uyuzJoJrKXq/RDRUcUBD6aaOqG/J
	 R7N+G+5ETPctzTz/dNFiLBVEcSnWp+oH6hlCnoij3bb2iANPwXS+DltcKbRfAkYtHF
	 95QfvB3LvK6XaBqD+0ktcsMEZI5NoD6D2ENDKRMQhq3oxJdEK7zLzr/LIBg8Cyf75f
	 I/PXdsPfDjjOQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Jingchang Lu <b35083@freescale.com>,
	linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH 08/10] serial: fsl_lpuart: Clear lpuart_ports entry on probe error and remove
Date: Mon,  7 Dec 2026 16:58:25 +0000
Message-ID: <20261207165913.619240-9-lee@kernel.org>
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

lpuart_probe() stores the devm-allocated sport pointer in the global
lpuart_ports[] array before probe completes, and neither the probe error
path nor lpuart_remove() clears it.  Console callbacks indexing
lpuart_ports[] can subsequently dereference freed memory.

Clear lpuart_ports[sport->port.line] on probe failure and in
lpuart_remove() after uart_remove_one_port().

Fixes: c9e2e946fb0b ("tty: serial: add Freescale lpuart driver support")
Closes: https://sashiko.dev/#/bug/linux-59bcc4d5-34de-4b20-87b0-a8619eb145e3
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/tty/serial/fsl_lpuart.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/tty/serial/fsl_lpuart.c b/drivers/tty/serial/fsl_lpuart.c
index cc02ec507386..89c956baaee5 100644
--- a/drivers/tty/serial/fsl_lpuart.c
+++ b/drivers/tty/serial/fsl_lpuart.c
@@ -2989,6 +2989,7 @@ static int lpuart_probe(struct platform_device *pdev)
 failed_attach_port:
 failed_get_rs485:
 failed_reset:
+	lpuart_ports[sport->port.line] = NULL;
 	pm_runtime_disable(&pdev->dev);
 	pm_runtime_set_suspended(&pdev->dev);
 	pm_runtime_dont_use_autosuspend(&pdev->dev);
@@ -3001,6 +3002,7 @@ static void lpuart_remove(struct platform_device *pdev)
 	struct lpuart_port *sport = platform_get_drvdata(pdev);
 
 	uart_remove_one_port(&lpuart_reg, &sport->port);
+	lpuart_ports[sport->port.line] = NULL;
 
 	lpuart_disable_clks(sport);
 
-- 
2.56.1.915.g69d5ec7298-goog

