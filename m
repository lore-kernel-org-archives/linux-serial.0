Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409647;
	b=lhOn3GEhPlQb+AG3De7yfA0JpaGtKUYqopsqWtYIbqFUplzNwxKBm8zO2I2d7oPzrWEk
	 S9DpMMCaA17Opb3cjdwEwXzdsTkVryhp/UsWguUqGV1sJOuFVW/Hy2B/JY72bbN/TTtPS
	 xOphxAbeDT0VkLOkJJZMbKTrTZ1FqaoTu17ptkYTV34RSM9t/vEkahpXk+GfXxEnTA+HS
	 miqrsWSxQSBU3K5g1Gslgg5nc/1tiOsgkeqoe9puqqoM6aJfdr7J7NVNxq7oPm9vu3wtv
	 4ravONhJO+l+z3iNiSwe1hJBoVXIakEkm1IqtUnxnP19J9IbpUhYhw/r2T8I32POpdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409647;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Em3sCqkoapUvBqXUj5nKtlSWaV0ltVBJhR1HE6iDr10=;
	b=EvXHZVc+oRfUrhq9gaZ2YVWh0oj9xXf3i/aHu8rrDXxtTxrQuT05XKlc+DYslp7W4Auy
	 c1HvJUTJr0UC9uGRXPIPUPxgtXRhtR4BOx9UYevERCmaO+Ai4xohJ0kZjoI762mIesidk
	 BA9kU5o2ihfUzHy2GphNE75ODE/Z3NmSbMKAJSql4iH/RcqRCzqyAs4IJVjpKoSNIglwK
	 9a/+jnmYgIcsnO050pn39I39pUTEAFl/KislGzkq2SVjqnA0r79NVH2UKHihftsxIpalg
	 3HZg6hkFbj+YClQcj0F/Lf5Rw2gh7Ba4BPcy1jSKuGJ5VgJQMtQCUeHDp/y0mhO79ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M5PI9RWJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53F42606A31F
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 08:27:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M5PI9RWJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E639D1F01562;
	Wed, 16 Dec 2026 08:27:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797409647;
	bh=Em3sCqkoapUvBqXUj5nKtlSWaV0ltVBJhR1HE6iDr10=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=M5PI9RWJDAbM5az3ozpgDKqN/ajhoZJlaQZ0+7IHdz/xZqWhzhMnkVHiHgk5PKt7j
	 PpVNpifz9HCNH3K5Ta8P/hOsf6GKShqeoiPEljEh05idnkdt3aN1QHcE1akHHLuXB8
	 imXvsTPyAmzqnqeXzGFvQM5nc6Jwbl23caKXgNIM34AuwLsyZWb2NjatQIDZW3ddzc
	 mLkdTTNSK3TBKkFKHm6Nl17gXGbBKGMDM2OBUdEUsMQAmDOtVBNs6OI+4jMjxsNtim
	 K9Juc52CT3on1mciCRGspikFhdAAW3WQatRQUp9MYcS0v4goQ5nDk2UDIiEyV5ACps
	 nMtxrPSvA6X8A==
From: "Jiri Slaby (SUSE)" <jirislaby@kernel.org>
To: gregkh@linuxfoundation.org
Cc: linux-serial@vger.kernel.org,
	"Jiri Slaby (SUSE)" <jirislaby@kernel.org>,
	Markus Probst <markus.probst@posteo.de>
Subject: [PATCH 02/19] tty: serdev: use guard()s in ttyport_open()
Date: Wed, 16 Dec 2026 09:27:04 +0100
Message-ID: <53b7f072c1cef11c970e20a962728ea69badbd34.1797409533.git.jirislaby@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797409533.git.jirislaby@kernel.org>
References: <cover.1797409533.git.jirislaby@kernel.org>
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

Since tty_kopen_finish() was introduced, the error paths of
ttyport_open() no longer have to unlock the tty. The gotos are therefore
needed only to unlock serport->lock.

So switch to guard() for serport->lock and to scoped_guard() for
serport->receive_lock (as ttyport_close() already does), return directly
from the error paths, and do the tty release on tty_kopen_finish()
failure inline. No functional change intended.

The result is now much easier to follow.

Assisted-by: LLM
Signed-off-by: Jiri Slaby (SUSE) <jirislaby@kernel.org>
Cc: Markus Probst <markus.probst@posteo.de>
---
 drivers/tty/serdev/serdev-ttyport.c | 36 ++++++++++-------------------
 1 file changed, 12 insertions(+), 24 deletions(-)

diff --git a/drivers/tty/serdev/serdev-ttyport.c b/drivers/tty/serdev/serdev-ttyport.c
index 69fe922f2e22..7b37860ed4dc 100644
--- a/drivers/tty/serdev/serdev-ttyport.c
+++ b/drivers/tty/serdev/serdev-ttyport.c
@@ -111,23 +111,22 @@ static int ttyport_open(struct serdev_controller *ctrl)
 	if (!serport->tty_drv->ops->open || !serport->tty_drv->ops->close)
 		return -ENODEV;
 
-	mutex_lock(&serport->lock);
+	guard(mutex)(&serport->lock);
 
-	if (test_bit(SERPORT_ACTIVE, &serport->flags)) {
-		ret = -EALREADY;
-		goto err_flags_unlock;
-	}
+	if (test_bit(SERPORT_ACTIVE, &serport->flags))
+		return -EALREADY;
 
 	tty = tty_init_dev(serport->tty_drv, serport->tty_idx);
-	if (IS_ERR(tty)) {
-		ret = PTR_ERR(tty);
-		goto err_flags_unlock;
-	}
+	if (IS_ERR(tty))
+		return PTR_ERR(tty);
 	serport->tty = tty;
 
 	ret = tty_kopen_finish(tty);
-	if (ret)
-		goto err_release;
+	if (ret) {
+		tty_release_struct(tty, serport->tty_idx);
+		serport->tty = NULL;
+		return ret;
+	}
 
 	/* Bring the UART into a known 8 bits no parity hw fc state */
 	ktermios = tty->termios;
@@ -142,21 +141,10 @@ static int ttyport_open(struct serdev_controller *ctrl)
 	ktermios.c_cflag |= CLOCAL;
 	tty_set_termios(tty, &ktermios);
 
-	mutex_lock(&serport->receive_lock);
-	set_bit(SERPORT_ACTIVE, &serport->flags);
-	mutex_unlock(&serport->receive_lock);
-
-	mutex_unlock(&serport->lock);
+	scoped_guard(mutex, &serport->receive_lock)
+		set_bit(SERPORT_ACTIVE, &serport->flags);
 
 	return 0;
-
-err_release:
-	tty_release_struct(tty, serport->tty_idx);
-	serport->tty = NULL;
-err_flags_unlock:
-	mutex_unlock(&serport->lock);
-
-	return ret;
 }
 
 static bool ttyport_close(struct serdev_controller *ctrl)
-- 
2.56.1

