Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662766;
	b=Hz4O2/byfqMOu48/JI26QqPtcvc/NNGsnIVVeClMHhi7E1xSqCZy26e/ZSgjBAzi0RqI
	 BNcu0Y2a083mIDXOyu3dahrxi21L2DORrbl8enq+dTYBY+B/KbW4bkOw9oC0YgK8cD5tB
	 BbDnhkN5oSycBz5TxKM923wgoSOXAXg8Y/h4SrENUJBYF83nwXjJdnihS04JooRIZrCGr
	 l4275QNRTl2lxOoRh0KVYUgcA25Q4Q0nXJX3Xweaij1+hpDuL2E2WsqQtb66T0VX2V0sl
	 e4bFdNZOs/7JFit4tiFjgMCoOkFyXSGKC8yEfneuvP7Otv0CorPZKgULw6FDdHG3Htg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662766;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=KdfLyI4opTzxUszrkNRfCYD8pviUIsUQ3sXZwa0Q6is=;
	b=19t5cNoxsesvVz6KUDj4mYhRpt0BKHTSjcdq8IkNbpgqvda9xrA2EPEsKQGR3MJBBgw4
	 3EEUQFeTdPaMCFCeEWtIIRcfpF2Iv8yIb9d3AHDkP9Zd8yB1xvxwi04OHlctocoxprxsu
	 XNmVa+NLdxdARpGB3BFA//UcHijMoE3Mtq3LCXuORDghWRcJjNWkp1piqmzRa3jJabglx
	 XrUoB5vrGF8FOfcnj7lH872qx+7WrezfeV2fg0Jwh83iJ+BeL1GLTrhiU8/0MkpGZzn8x
	 A9FvCNXK54HXv8pEyzx06ZUyXlGh9hvLVny3Scw9EWjNP+fwycDEpznf4inDWOTPUmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FB5twtkJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F2F9606A338;
	Mon,  7 Dec 2026 16:59:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FB5twtkJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 611891F00936;
	Mon,  7 Dec 2026 16:59:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796662766;
	bh=KdfLyI4opTzxUszrkNRfCYD8pviUIsUQ3sXZwa0Q6is=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FB5twtkJ+2ZsuHZAgpnS3UMCealR+3J/LhVaWK9HmAyRhARTMBMubgMyvka0hc9Xi
	 MTKQz/YwUeSGD48g6bDCatP4Ecnt2hhGgKMmnKZPghma5hHseStg4Dcxn9TXXLe7Qb
	 uxKWV/+aHFN72TW5Qz0hIFFhGQ7RmT0pUPOZrBBrDqEFcWjCkNOqXS22heaDHlTyXX
	 +WeQ6REg6uurOk8kx0yYojL4QMXNGBKh74LRkIx3XIgdiYi3rUUXPYTa6yZsfL03sS
	 ergwQfirAfe334aIuP7aVug8o9g3wSbpCUCprOFSit4fCigbTVo1s35aljM4U4lflj
	 UpTJGNu1bvDsg==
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
Subject: [PATCH 01/10] serial: ma35d1: Validate serial alias index in ma35d1serial_probe()
Date: Mon,  7 Dec 2026 16:58:18 +0000
Message-ID: <20261207165913.619240-2-lee@kernel.org>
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

ma35d1serial_probe() checks only ret < 0 after of_alias_get_id() before
indexing ma35d1serial_ports[ret].  A device tree alias >= MA35_UART_NR
writes out of bounds past the static ma35d1serial_ports array.

Reject alias indices >= MA35_UART_NR with -EINVAL.

Fixes: 930cbf92db01 ("tty: serial: Add Nuvoton ma35d1 serial driver support")
Closes: https://sashiko.dev/#/bug/linux-24e4bfc6-1e16-4873-ab31-f4503088f0d2
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/tty/serial/ma35d1_serial.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/tty/serial/ma35d1_serial.c b/drivers/tty/serial/ma35d1_serial.c
index 3be30fb05513..a1c4535bb204 100644
--- a/drivers/tty/serial/ma35d1_serial.c
+++ b/drivers/tty/serial/ma35d1_serial.c
@@ -704,6 +704,10 @@ static int ma35d1serial_probe(struct platform_device *pdev)
 		dev_err(&pdev->dev, "failed to get alias/pdev id, errno %d\n", ret);
 		return ret;
 	}
+	if (ret >= MA35_UART_NR) {
+		dev_err(&pdev->dev, "serial%d out of range\n", ret);
+		return -EINVAL;
+	}
 	up = &ma35d1serial_ports[ret];
 	up->port.line = ret;
 	res_mem = platform_get_resource(pdev, IORESOURCE_MEM, 0);
-- 
2.56.1.915.g69d5ec7298-goog

