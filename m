Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409652;
	b=c9wKmTjziYZAeZumiYYcIe+kPMB4GaAWmsq4TONBcrDiKHFzPvzJjPb5kJ86FaQKnfsz
	 NZHX1rvCBxha4e4k5RMY7BSk0HIBksZa2oJmtuNRmVbXQE0bduaytc7JdLZ/gOBkUZA/9
	 GWlEKamuRD7Fw0VD03ICh5qBKtovl9mMbG4mSQBYHCwM5u2+ZXAMJNA+Jcy0RmsB9+ozN
	 fVMnGMiL4ICY1L1QxBlDNdOCg4KsYoDd4rE2hzk6+THPDb6cf2rdkJ8Chew66TgWgGe36
	 i5LTdEtLJewQZ1g49REruDOwLwx5rVCwJddudH/bbsWQ5IvhYRJXsXrRc0ki2CKAKqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409652;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=NlNiolTE79hJbnSlRl/ynP4ZAUs9XB7Fo/ycNbXGVIY=;
	b=4bCAfRvLBk8y+CMBjPzi7SQRIXhMlXcMCFAvsLOiDVb9c6BFajFQ5xb/yfFT7b2YIUaX
	 qbDbF4tbXwJ1Z5B4gj8RJ0l0yBnDPslU6TszhmZbllE/lDDPO/scOPYkVQtvid0QCciLH
	 aPKvA16A0l2Cb8D/0Bnj4lgLruoZylbu5wyzdp/paffYLjJt2mOPnlQFfXEdUZsOus1+0
	 ILPc3bS8Jluke0V1+oKiRYO1S4g7vbyxqFHXB28PX4mRTV2g/1iaABvVTGLAC8Cp7E+6F
	 2G17QpjlHwpSSG+/TbYJuaMqqv8txI9WHdogl/1po9CqL0uLtimsPoBNCVOE0nOucZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OaceWtpf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCFA2606A320
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 08:27:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OaceWtpf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE6201F0156C;
	Wed, 16 Dec 2026 08:27:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797409652;
	bh=NlNiolTE79hJbnSlRl/ynP4ZAUs9XB7Fo/ycNbXGVIY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OaceWtpfCWCbXdjGGxLNaABwjwHC3VQ0Sgjzmi30Ve0PZIzKg4qGXwMHLzCnH7Jnc
	 ChXgqhno/viY7O6mWBCPymgU8A8vvrCOE6SHFOxmsI5JCeCg8nS5PnYtWmteeJ1kkC
	 ciSRH5vO+MVbVfV1chFPqlp7lJDnT6L9sNRUC4VMEQeUZ4YFFZrDEKq4A2Xg0Q56Gm
	 jzbKhdSgV5ch8qarUdcz7cqL65EOkeKlZ6nx1D51id89euncsoG/FlhEKX3Bs28L/2
	 XOYE+EdJP3N6gpCsSmNCdh5HbhkRebY0DlslJQYXCTx7vfnmxGN2vKz1rRJbW8maje
	 H97oSp4PaK6Jg==
From: "Jiri Slaby (SUSE)" <jirislaby@kernel.org>
To: gregkh@linuxfoundation.org
Cc: linux-serial@vger.kernel.org,
	"Jiri Slaby (SUSE)" <jirislaby@kernel.org>
Subject: [PATCH 05/19] tty: audit: use guard()s
Date: Wed, 16 Dec 2026 09:27:07 +0100
Message-ID: <cd2fad7b6aa54f9a4476006db55e7e3a64e76f8a.1797409533.git.jirislaby@kernel.org>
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

Use guard(mutex) for buf->mutex in tty_audit_push() and
tty_audit_add_data(). This drops the explicit mutex_unlock() calls. The
locked regions are unchanged, as the unlock was the last statement of
its scope in both cases.

Assisted-by: LLM
Signed-off-by: Jiri Slaby (SUSE) <jirislaby@kernel.org>
---
 drivers/tty/tty_audit.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/drivers/tty/tty_audit.c b/drivers/tty/tty_audit.c
index d014af6ab060..71705627f32a 100644
--- a/drivers/tty/tty_audit.c
+++ b/drivers/tty/tty_audit.c
@@ -162,9 +162,8 @@ int tty_audit_push(void)
 
 	buf = tty_audit_buf_ref();
 	if (!IS_ERR_OR_NULL(buf)) {
-		mutex_lock(&buf->mutex);
+		guard(mutex)(&buf->mutex);
 		tty_audit_buf_push(buf);
-		mutex_unlock(&buf->mutex);
 	}
 	return 0;
 }
@@ -227,7 +226,8 @@ void tty_audit_add_data(const struct tty_struct *tty, const void *data,
 	if (IS_ERR_OR_NULL(buf))
 		return;
 
-	mutex_lock(&buf->mutex);
+	guard(mutex)(&buf->mutex);
+
 	dev = MKDEV(tty->driver->major, tty->driver->minor_start) + tty->index;
 	if (buf->dev != dev || buf->icanon != icanon) {
 		tty_audit_buf_push(buf);
@@ -247,5 +247,4 @@ void tty_audit_add_data(const struct tty_struct *tty, const void *data,
 		if (buf->valid == TTY_AUDIT_BUF_SIZE)
 			tty_audit_buf_push(buf);
 	} while (size != 0);
-	mutex_unlock(&buf->mutex);
 }
-- 
2.56.1

