Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979822;
	b=TGFac5OQtUz3tRUDjG5kCgkQQ2PY0vwz6kWcBAt+IoqmUCxRZFuckfS9wkQtRHWFytGs
	 SYoDMuvmGcCigCZfVSEjm3aK8z+Gv91xphD3GgnqhbaJrBA3oIzSukvq/d6GznruhcdUp
	 Mv1GHRn9m9jg6wh3RYUSWKkc4aKBkzjsAUveaLBdLOEfiL74NryQ9P/SNyOBcLu+scVHr
	 fyZAuetCvSZVTBWILRjVqIt8rkdHGdyUmuez+rzdadvrJHLwu39ZKcmOlmov8PWSR3dpf
	 KbW9xxssrJdYigPW5BM7HyLcjmbTvj2KSofLWEWygvMQOLU9JJP1BsrreldVTQ4qfHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979822;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=iGLB72f3OZf3yKgYddv6Tc0LFG4QQPXo/ixfExWV5PU=;
	b=o+WgOg2kbxMW51VdU70WSKOrYgkTzsPkePuNJzL5HCDXLJfzfoPwJLCDK5nNfH8ZHRZO
	 vqfnpuEbPNdi+s3+tPbjVEE6JPl200LgG8zhDckkrtaG4lRYwijk2ACRuSdVs763w+0T5
	 fWUkc0rb5PYrdrMWAVUJYxx47Bzn7I9ae5o4BO6ymNvV8IrgMIeDJ71yWJ4SqlIz0loa1
	 zlLT9/9BnKrqRXdpbm6whSYJaBb5kMCpFaRnvMUNsNSXBK9Kv40m4qZnKukcTAmN1BsHX
	 /6qbVyH+3Gfd3Ec+u/oPsNhH6KgDWEJmQaw3t4IaAI4dt1uwi2IoksK4QoUvvY01Myw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YB+jqITw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB209606A6A0
	for <linux-serial@vger.kernel.org>; Fri, 11 Dec 2026 09:03:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YB+jqITw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A9AA1F00A07;
	Fri, 11 Dec 2026 09:03:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796979822;
	bh=iGLB72f3OZf3yKgYddv6Tc0LFG4QQPXo/ixfExWV5PU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YB+jqITwL9z/Z/2qfVCjEDIFP5+oH0hBqQ4pUNZrCArIhUKUBk1TboalHmY9wv9or
	 4aRlGzGyCAVNrzdRXJwZPUmRFy7O2Mx+WdRqc2Z1ngiF6+x6qhV0qq6MHlQM3Ynvyw
	 htKqCVAGPaE+4/5KrbDhxOnkGz9lmJ72AQ2WMoU4U/2MMyfLQhmSxqSjnhcERrD2Yp
	 X1ncan8eTV/0/U9JQl5TRugqw62afUznee7buP4+r2v3ZAJSQZQd7D5goHTPdh5WBJ
	 jth5v2K/KeOusI60oYF6ecz+j2WPn6/sa1xu+CpbE8vnGYzn8EU+RBiRBkBUWwXjm1
	 oDXscDeqQcu0w==
From: "Jiri Slaby (SUSE)" <jirislaby@kernel.org>
To: gregkh@linuxfoundation.org
Cc: linux-serial@vger.kernel.org,
	"Jiri Slaby (SUSE)" <jirislaby@kernel.org>,
	William Hubbs <w.d.hubbs@gmail.com>,
	Chris Brannon <chris@the-brannons.com>,
	Kirk Reiser <kirk@reisers.ca>,
	Samuel Thibault <samuel.thibault@ens-lyon.org>,
	speakup@linux-speakup.org
Subject: [PATCH v3 04/11] tty: speakup: do not call tty_ldisc_flush() in spk_ttyio_release()
Date: Fri, 11 Dec 2026 10:03:24 +0100
Message-ID: <e40aabe0319e2ab6895923f808669b067b262611.1796975541.git.jirislaby@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796975541.git.jirislaby@kernel.org>
References: <cover.1796975541.git.jirislaby@kernel.org>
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

