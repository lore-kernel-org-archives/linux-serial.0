Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890852;
	b=V/gwrjYAhyf4D0lD+d24Ppm1A9EUtft/FdH6j8evY0ebfS+zhxM+BoBj2kTpdsBKCC+D
	 8IarU8cpth1+epXWZTrIGltiV+ZM0Eo8us10HU3UqA5U6ngY1cU0BIqxlAV2h4QYd0TRm
	 pPJS4PJGhs8kpkN3qCxtniZyk+GAYkMpkpDE4EIoD8E7N6Yj8R3yTH0nUTZ7PGVB2ZPSe
	 lYuaKcAdbl2V4aTCaa/BcW8+U9mKLMxGQ/3oX5G5GkYT53D4+3vJ1JRraHcocv7q0R+P9
	 qJdhhT2racIG7WJ9corwqTijEx2cX36AHx8rwmv7XTBqqLQbTjqhlTwd6wrY+0umCWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890852;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=GUqYapR9Ss2G2oeZyDyi1en0FbprIxazKbcQRFrbhAM=;
	b=1SSkxBSBNSK3t1QoNnaVBs/rAD1OsIOH44ewYP3PZ/zKKqg0PtXvcWuwIe4qU71Na+k1
	 qD8jMlpsKBDtzXGyunxzM4qQdFAauqE92HKk40dVTMNSHC0gcVu89XPYb53lrMWtp2Xzm
	 syU3QegAhBVhaL1Q8uKP1CXQ8HW7awFlZlOb/oS3cLk7Jkw61y0AoXpnvK/8/WmK1w4h2
	 ZDPLipkOnBdbpZBy79usQK9lpF6EB/pyiLHzPeLsE9B7UzWJuJug+1Vv7Cmg393OlqFNr
	 4+CMSsU67zmtzK7x+/eBi+7hLMx12B7O00n2aCWfWQNwRqimoYYvf0KGKLy2n9g0gtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ktihRVzi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6272E606A325;
	Thu, 10 Dec 2026 08:20:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ktihRVzi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18E921F00A04;
	Thu, 10 Dec 2026 08:20:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796890852;
	bh=GUqYapR9Ss2G2oeZyDyi1en0FbprIxazKbcQRFrbhAM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ktihRVziqsnZ6/um3ehpL0wYuaxVgSHmWEOWmm+jK3xR6pLPiVnL5qsAbNO2IKnki
	 xVWegyYtaPFUsN1wG0tPII4QbuT6L0N3jD5vyzMNHavLSE9SjVjRTfX6d4fl/5Di/G
	 cBUHYEG9FJMgynNEgj52mVTJJe0a4/ffvlMVDEe65TQR71qLfjMzju54r5+FJR2QIB
	 jFP/y1nZvXkpqlkZrBQOvWp8+eZ+EkhFfAZBd4mREkdCOtiggCOBX6FlkQOQTtLvtv
	 gfWNpmOaSfg0+Ow0aiDBcCzwUWIyNOYk0CpUqaS3AjSGC6j6/jY4FKiXeW6bVr1Wl+
	 5/uX5CTrp0v4A==
From: "Jiri Slaby (SUSE)" <jirislaby@kernel.org>
To: gregkh@linuxfoundation.org
Cc: linux-serial@vger.kernel.org,
	"Jiri Slaby (SUSE)" <jirislaby@kernel.org>,
	stable@vger.kernel.org,
	William Hubbs <w.d.hubbs@gmail.com>,
	Chris Brannon <chris@the-brannons.com>,
	Kirk Reiser <kirk@reisers.ca>,
	Samuel Thibault <samuel.thibault@ens-lyon.org>,
	speakup@linux-speakup.org
Subject: [PATCH v2 02/11] tty: speakup: release the tty if opening it fails
Date: Thu, 10 Dec 2026 09:20:35 +0100
Message-ID: <f1e28921fd677e321628eb4a71b26e8930286d9e.1796890694.git.jirislaby@kernel.org>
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

When tty->ops->open() fails (or the driver has no ->open()),
spk_ttyio_initialise_ldisc() only unlocks the tty and returns the error.
The tty obtained from tty_kopen_exclusive() is never released, so:
* the tty struct (and the driver module reference) is leaked, and
* the port stays marked as kopened, so every later attempt to open the
  tty (by speakup or by userspace) fails with -EBUSY.

Do what tty_open() does in the same situation (via tty_release()): call
tty->ops->close() -- drivers expect ->close() even after a failed
->open() -- and release the tty by tty_kclose().

Fixes: 1ab92da32e37 ("staging: speakup: add tty-based comms functions")
Cc: stable@vger.kernel.org
Assisted-by: LLM
Signed-off-by: Jiri Slaby (SUSE) <jirislaby@kernel.org>
Cc: William Hubbs <w.d.hubbs@gmail.com>
Cc: Chris Brannon <chris@the-brannons.com>
Cc: Kirk Reiser <kirk@reisers.ca>
Cc: Samuel Thibault <samuel.thibault@ens-lyon.org>
---
Cc: speakup@linux-speakup.org
---
 drivers/accessibility/speakup/spk_ttyio.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/accessibility/speakup/spk_ttyio.c b/drivers/accessibility/speakup/spk_ttyio.c
index 6bff78e3d872..0e0a6873f2ad 100644
--- a/drivers/accessibility/speakup/spk_ttyio.c
+++ b/drivers/accessibility/speakup/spk_ttyio.c
@@ -161,7 +161,10 @@ static int spk_ttyio_initialise_ldisc(struct spk_synth *synth)
 		ret = -ENODEV;
 
 	if (ret) {
+		if (tty->ops->close)
+			tty->ops->close(tty, NULL);
 		tty_unlock(tty);
+		tty_kclose(tty);
 		return ret;
 	}
 
-- 
2.56.1

