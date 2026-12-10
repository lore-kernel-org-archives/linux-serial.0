Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890855;
	b=S2Pymcls8FkojiIUVwufbhqyzcOgZNbbZTOSC/RLW3bTlj4ezrAyeIcUeO/M/uGfHIN/
	 dSgQ/KA89HJjlWGkpd/xr/tiufLVH/Ievdh9cMheJtLDsx6XvwyIIiEKU/TltnFaq5nMd
	 T5xz8xbkclnr9R5xhZ4aWkP0gLNpWay/UkSze+Twi+jGOqV2l7lTDJBmjAMf5kJKsYzat
	 G5kQN39OefOMbKPFnlueYcvfhd1Q2JNzcdyJbZrk2aeg/S4c5y680GwvhJusETdhcGzXM
	 Vu/DVsF/FCz5hqQygHmTvdjXN73GK2LM4CXe6Dvgvarnzm6GzAfDoSGB66C9e7wOH1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890855;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=iGLB72f3OZf3yKgYddv6Tc0LFG4QQPXo/ixfExWV5PU=;
	b=RcYjI7CwWvFsQ9cB83mk4reL/LWTlbkQG0AwTew2IjHmGSmdgXLp4fSyBqkswJWyVx9w
	 nO3DA/+WgO1GTzkymWgtMEEzWpSB3Fug8+HgJzL/ZPfZq5B5WDEQJYccwuJiBxALjklJB
	 vKUuaoLALJZBn9DCqiobxuTGPlG4QTBDm9CWOnS47z1VX1fNwcw8ONoMd/m7FJud47xz0
	 ylf2qUfVZ/eO/5TkoEeL5AEen7NFVPJy/YrlUa7c/eSE3dKb/iyGKe9of0AVXheJ63chn
	 9k0j1KrQ8t+Yv7PqnaZuMK7g/dmv4u6k/ZuHtxy3tJWbUMA38ZZtVaT4MHZnR9cET4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a790ww72;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9C16606A31A
	for <linux-serial@vger.kernel.org>; Thu, 10 Dec 2026 08:20:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a790ww72
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADFED1F0092B;
	Thu, 10 Dec 2026 08:20:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796890855;
	bh=iGLB72f3OZf3yKgYddv6Tc0LFG4QQPXo/ixfExWV5PU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=a790ww72ELZI5SId+5l5pjvyl/oSZ5UacMc38YXPZUvzmxrHHc6Be2iotthZrB3/z
	 +XGV9J8LEHyE1NwbqBgR6H8Yurx1lcldqDOklPz8nDe7UTSu+p42rauyk293pHpKWn
	 ii5VxeTUzehjKMTeYqrUX+SHejl7iWntJNVSbIDgC5H44s18yCOIeQAwCbRz98e4d9
	 CBUYVRfCd3Nyq5dmotZ3kE8PFsTBP3fF9Lk8N3Mxxq8ug2Pj8Nf/4LVwsxlR6PLNYs
	 5adIDHzUKy+D6v+j1/dzdsSqkvfMLF3FKvHQH2DPYHtgLwZp9pS9CmWAXI0onSun/T
	 jNvsvurMeYvZg==
From: "Jiri Slaby (SUSE)" <jirislaby@kernel.org>
To: gregkh@linuxfoundation.org
Cc: linux-serial@vger.kernel.org,
	"Jiri Slaby (SUSE)" <jirislaby@kernel.org>,
	William Hubbs <w.d.hubbs@gmail.com>,
	Chris Brannon <chris@the-brannons.com>,
	Kirk Reiser <kirk@reisers.ca>,
	Samuel Thibault <samuel.thibault@ens-lyon.org>,
	speakup@linux-speakup.org
Subject: [PATCH v2 04/11] tty: speakup: do not call tty_ldisc_flush() in spk_ttyio_release()
Date: Thu, 10 Dec 2026 09:20:37 +0100
Message-ID: <b28065b9b277bb5230ad9fc0b007b5aef9617fdc.1796890694.git.jirislaby@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796890694.git.jirislaby@kernel.org>
References: <cover.1796890694.git.jirislaby@kernel.org>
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

