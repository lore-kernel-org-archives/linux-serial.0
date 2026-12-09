Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810330;
	b=iHwPtBYexb68mibK5yLGauY9vZ3ndL5VLpSM3uK8r4f8gIjlEHTmpGgE3iZsiTWwFsNC
	 MzOJx8hObNxHBYvd6dPEBR1Gn++LNbvPs+zV4qXBEBPDxWUdy+EsBp5ZbUFvuPf+3XaAI
	 4j4km1Rxm1kPIADiPMEahjQQ5auoqCCqwwRS7bavtmpDo6uwBO8i+Lrssf4IyiB+m6LBb
	 dxU+DUwjP11nJ4N9lbnm0jzx75xS9HXQc4T88AzTqw5lzaxlc9by2A4f5TD+NQrF2m7LV
	 4Ydpg3xzbzHLqOvNQW34OK+hmKQ3F/atZSEIYjvq49/4FYHbv8Hg/USHNtAoZgYBT0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810330;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=iGLB72f3OZf3yKgYddv6Tc0LFG4QQPXo/ixfExWV5PU=;
	b=BIZNyMYKs8DDW+y1/bdWI5uSsjKelz7sX5hQtFKXuK7I+FqnM2LlT5WAad4NoSWx4Ig9
	 BqJc6xFLG2oRO+2btJnBYX/4TY38YPAKPsA8TljrjAsZ+fFCvfqUPfWwRWYSk2sL2X82P
	 zZGK9TxRSBJeAM/PcLNM7XWu6FXNQPavZXccp27hazW7+ZiJNBaeOZ1rjZ0tsF/F8NaJU
	 A0mVHl/FDBUXBqEXFEBHXAY3HWPsEc5NghpKi9HFIRUZwFJzp6FUQkdrRGoZnN+l5A0nj
	 FY1kwjyGX/PCvUoo8mWEgRMRbViv3JNn2oovD8qz+e9Bmht1j7ahCiTU4FRcLH+tgAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PjAcevWZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03133606A32D
	for <linux-serial@vger.kernel.org>; Wed,  9 Dec 2026 09:58:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PjAcevWZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE3291F0092B;
	Wed,  9 Dec 2026 09:58:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796810329;
	bh=iGLB72f3OZf3yKgYddv6Tc0LFG4QQPXo/ixfExWV5PU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PjAcevWZRgjcnf647Xyykeml2fQOYyUfFbLWIM/TPx3kLBb27QkikBU0ZcTas0vVh
	 IKmpUB05G/uiRwFlyHFwR+pGuH9l1yg69/GJmzmCBRGESF//Mo8seglSZTK6yju9A8
	 j+22c13hepN/1HnZzwbe33NMFGuy5wIlKc2lZOm5Xu8Kph1KYr6GOtZOmtiiB2DfOZ
	 tf5i7eZNd/n4Il2YWWH7K8zUxOdRCvEu3HwCBmgmw5mpIYsO6ovu2i2HntkeVapwCs
	 vU0nndfxNSihhLvIyWgEPh3+Mq0Jx2OQrOVAs38FHJKpu4BvyOg+vMDS9fTnePY5h7
	 ZKtNDi+ajtMgQ==
From: "Jiri Slaby (SUSE)" <jirislaby@kernel.org>
To: gregkh@linuxfoundation.org
Cc: linux-serial@vger.kernel.org,
	"Jiri Slaby (SUSE)" <jirislaby@kernel.org>,
	William Hubbs <w.d.hubbs@gmail.com>,
	Chris Brannon <chris@the-brannons.com>,
	Kirk Reiser <kirk@reisers.ca>,
	Samuel Thibault <samuel.thibault@ens-lyon.org>,
	speakup@linux-speakup.org
Subject: [PATCH 03/10] tty: speakup: do not call tty_ldisc_flush() in spk_ttyio_release()
Date: Wed,  9 Dec 2026 10:58:32 +0100
Message-ID: <7c07d968d6f8ec5b812561a797c4ee5460d77f42.1796810085.git.jirislaby@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796810085.git.jirislaby@kernel.org>
References: <cover.1796810085.git.jirislaby@kernel.org>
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

spk_ttyio_release() calls tty->ops->close() and then tty_ldisc_flush(),
all under tty_lock().

The flush is redundant: tty->ops->close() of every driver built on top
of the tty_port helpers ends up in tty_port_close_end() (directly or via
tty_port_close()), which calls tty_ldisc_flush() itself. And these are
the only drivers speakup can sensibly be used with.

Drop the explicit call. Apart from the cleanup, this makes the locked
section in spk_ttyio_release() consist solely of the tty->ops->close()
call. That allows for replacing it by a common helper in the tty layer
in the next patches, so that speakup need not call tty_lock() at all.

Assisted-by: LLM
Signed-off-by: Jiri Slaby (SUSE) <jirislaby@kernel.org>
Cc: William Hubbs <w.d.hubbs@gmail.com>
Cc: Chris Brannon <chris@the-brannons.com>
Cc: Kirk Reiser <kirk@reisers.ca>
Cc: Samuel Thibault <samuel.thibault@ens-lyon.org>
---
Cc: speakup@linux-speakup.org
---
 drivers/accessibility/speakup/spk_ttyio.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/accessibility/speakup/spk_ttyio.c b/drivers/accessibility/speakup/spk_ttyio.c
index 0e0a6873f2ad..30182448f626 100644
--- a/drivers/accessibility/speakup/spk_ttyio.c
+++ b/drivers/accessibility/speakup/spk_ttyio.c
@@ -364,7 +364,6 @@ void spk_ttyio_release(struct spk_synth *in_synth)
 	if (tty->ops->close)
 		tty->ops->close(tty, NULL);
 
-	tty_ldisc_flush(tty);
 	tty_unlock(tty);
 	tty_kclose(tty);
 
-- 
2.56.1

