Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797840648;
	b=GXiQqDdsSeYTzx9QfQ6gtCS7e3LgCxiEPPwogIW7RC99XF+wzEeuHfX+EZ0lwK4usy5T
	 UidY0uJiFAcZjosEnXkERwRYeLojiJi3WgxUs4sKdZrxDL7Qj4OKkhH4E/IGiA9TsMCta
	 mejG/FoPa53g10CYSw9kmpnF3UloAIdBm0XNaqIsFcw7DqAUqfmrTlfwVeEH9xQ3sw8nn
	 t2WOQe7/+OO+Aj7vOQv5H/H8Dil5wRaC/BFGJMiV0zzsEAL8MhnloNTdeC3bkmMQCwXur
	 8/B4FNIn47vPav9lpqxoWa+daSewibw8JCgYf2wQmMLr3ZkN3DAuXwuKu5JED+VjwuQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797840648;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gT3vv5+1vfigzXQcKDZ4W46m27tUt+qYdodapTB4WhE=;
	b=KHWMkNpf+qmtdGdsAXC0j+ri/VrMJedOI1e8atIFe4VvzGesciuyVcMMiGTVygufMQ4X
	 9ZVH//dHQOLRPN+rRxR1orFPRj58SqmPwO7qRF2BUD71CdOlLUjj3vXWCDif1i7flYoN/
	 zzfdizq4f+auK/UBj8umRip3jVDx4Nq4dNX72G5VHFWq/ArlYZ+5UWOsSutHySG+m5hk/
	 /UPv3S0GZjCCCp9urdCDAiwhWb/1yMsR5Go80PGKeA9NbNAGqFIlh0vs7kMrF4XNHVMoz
	 3b0Um73qsS5XZjZtBLlMpLz1CVuugng+bav+aYSO8SHPNpuzXLA+ZWxg8FSvJ8/xpQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YAd2thRo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93211606A31A;
	Mon, 21 Dec 2026 08:10:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YAd2thRo
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797840648;
	b=cCeuq+P1ENHMY8dbRxDeMpcLn+LUWUunSH6IM0OACjq4wZAZ7iZ7z434FSKz/NP7pYXt
	 r7PdG01U8OJfZmfccvzX8fXyyCUNJaXJSjc8zruoMUIvWuHKdXgTVz2xin8aIRcnNZV3n
	 PEr+5CWwphewDV2O5N381FFBrO/ni2DRljHNQWTFkpDmZU2837Gtgz2ZPQjHD/sNxhaet
	 O4IL4oEy9yc/+2Gb6ujXMFQytXWvdzxI5rT91HfO0fGz7QSGn65DHcw7HJa1qGhTpYukz
	 RJ8gkMX47ER15PYcDN/lxdYEYLrxPjyUxRpFx80Bm8XovabZuPk7w0OsdJPqzArfQiw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797840648;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gT3vv5+1vfigzXQcKDZ4W46m27tUt+qYdodapTB4WhE=;
	b=TJJm0Ec4/holX2wX9KUVhMaw82or+oFq/1NSbE8IeiiWdU9khhiWNEnHqopJWIdyNIYB
	 fEhxiSRJuiodpDMdvedAk4QBPuIcOBGg92rbkMjWCmCyqWyDmFpc4tkReOTGiTo2wH5sD
	 izQOIuoEVfmS0YknZfPp7Ml4tec10m8L2//uKuEXCUtn62Qa90+cKUnSHVyjz9g+nPruQ
	 WfsLqEMTEi7iT3xwuEpF84IJeXAnhAHYffrnC2ZE5QMcPiSUCqyqqMcDiB0ePQ0pm85cI
	 LAu2Lq2KRLjJpiB6gKPi9Khbx+bQ9b865f5+sQXOZk8toKeMMs8WRFnbzj+5581ESOA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DEFF61F000D9;
	Mon, 21 Dec 2026 08:10:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797840648;
	bh=gT3vv5+1vfigzXQcKDZ4W46m27tUt+qYdodapTB4WhE=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=YAd2thRo1TAS1OCqRkvisS2WFf/Bw9cwKpQtNx0fhSErixZjPNzyVUsL1044ZwtEK
	 1ZGlTek0pmqsBZzAlBEJTNMhckSSUhPpY4+NfKtSR8c3WK5H4XBCUOrUajhejn2Y6s
	 W+AqDzlyQnHS3XKvt8aby8NkVHlE4LsophXM4hvtKIWqt+TfDb0y5DKvgIM6uoqPdy
	 rEfAna4z7BW0k3IqtLFPsX0AccWgy8HxaJfMhF2Oz6XkZLQtrhB740wtfBAZYcAb+T
	 0UAY2fxrp/8J9RTV2jjmB3nXOrotNi33VDEYXGEbtnf8wCnUA0rJyGsdSbjWgydBQ5
	 ZcA2BHQJuIyOA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 754BC56065;
	Mon, 21 Dec 2026 08:10:47 +0000 (UTC)
From: Erik Peterson via B4 Relay <devnull+emcp.enser.io@kernel.org>
Date: Mon, 21 Dec 2026 08:10:43 +0000
Subject: [PATCH] serial: 8250_mtk: clear the DMA enable when the port runs
 without DMA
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
Message-Id: <20261221-b4-8250-mtk-dma-enable-v1-1-29fe5fa9d191@enser.io>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/zWOyw7CIBBFf6Vh7USKqNhfMS54jIJaahg0NQ3/L
 mhcnpv7WhhhCkhs6BaW8BUoTLFCv+qY9TpeEIKrzAQXu170CowEJbYcxnwDN2rAqM0dQRi52XM
 lD9JZVsOPhOcwf4uPpx/T01zR5tbWHEYTgkk6Wt+khuuIc4b/VDP5QHlK73avlPIBpzN64q4AA
 AA=
X-Change-ID: 20261218-b4-8250-mtk-dma-enable-2b43708494dc
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 Erik Peterson <emcp@enser.io>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797840647; l=2381;
 i=emcp@enser.io; s=ultron; h=from:subject:message-id;
 bh=tFAT6Bx0bilm/ydTBzyGALoQJPvBehNA0DFmHGewEVU=;
 b=ltho5kA1d+2VJzG2qV6+amuFuDbyoVPQuPLXISQNzbCNWA2J6RLyHMRRWyFTDlscT7tV1pr0X
 6kI0Hwx51ZjCRVrspetCZKpwclKOnx50joGU0Mg30kKTmuLCtyBEYiV
X-Developer-Key: i=emcp@enser.io; a=ed25519;
 pk=5sG48Lul+Vn7OzXu3VZrCWk5uvEFPYMXYnAV0TZR/tY=
X-Endpoint-Received: by B4 Relay for emcp@enser.io/ultron with auth_id=1598
X-Original-From: Erik Peterson <emcp@enser.io>
Reply-To: emcp@enser.io
Content-Transfer-Encoding: 7bit

From: Erik Peterson <emcp@enser.io>

MTK_UART_DMA_EN is only written when the driver sets the port up for DMA.
A port that is used without DMA keeps the value a previous owner left
there. If that value enables RX DMA, the UART raises no RX data or RX
timeout interrupt, and received bytes stay in the FIFO.

Clear the register at startup when the port has no DMA.

Seen on an Amazon Fire HD 7 (2014, MT8135) after a kexec from the vendor
3.10 kernel, which uses DMA on the UART of the Wi-Fi and Bluetooth chip:
the first command to the chip timed out while its answer was waiting in
the FIFO. With this patch the driver receives the answer.

Prepared with help from an AI coding assistant.

Fixes: 85b5c1dd0456 ("serial: 8250-mtk: add uart DMA support")
Signed-off-by: Erik Peterson <emcp@enser.io>
---
Tested on an Amazon Fire HD 7 (2014, MT8135) running next-20261218 with
further MT8135 patches that are not posted yet. The kernel was started by
kexec from the vendor 3.10 kernel; a cold boot was not tested.
---
 drivers/tty/serial/8250/8250_mtk.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_mtk.c b/drivers/tty/serial/8250/8250_mtk.c
index 3b6444f42221..91ba04bba437 100644
--- a/drivers/tty/serial/8250/8250_mtk.c
+++ b/drivers/tty/serial/8250/8250_mtk.c
@@ -191,8 +191,8 @@ static void mtk8250_dma_enable(struct uart_8250_port *up)
 
 static int mtk8250_startup(struct uart_port *port)
 {
-#ifdef CONFIG_SERIAL_8250_DMA
 	struct uart_8250_port *up = up_to_u8250p(port);
+#ifdef CONFIG_SERIAL_8250_DMA
 	struct mtk8250_data *data = port->private_data;
 
 	/* disable DMA for console */
@@ -204,6 +204,14 @@ static int mtk8250_startup(struct uart_port *port)
 		kfifo_reset(&port->state->port.xmit_fifo);
 	}
 #endif
+	/*
+	 * A previous owner (bootloader, or the kernel before a kexec) may have
+	 * left the port in DMA mode. Without DMA here the RX data and timeout
+	 * interrupts are then never raised: received bytes only make DMA
+	 * requests, and sit in the FIFO.
+	 */
+	if (!up->dma)
+		serial_out(up, MTK_UART_DMA_EN, 0);
 	memset(&port->icount, 0, sizeof(port->icount));
 
 	return serial8250_do_startup(port);

---
base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
change-id: 20261218-b4-8250-mtk-dma-enable-2b43708494dc

Best regards,
--  
Erik Peterson <emcp@enser.io>


