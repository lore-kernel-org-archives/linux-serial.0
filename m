Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810326;
	b=r7BcKa0wE/P6wdW/D7u2cJDd5Th75UZXvvsqI0JxnpnDbdBPAlcoRbyqgpZcfzZEY5cd
	 SNgYN1Dao2jF34+qpY6EePGey474b1Ty3J3FuEcTikZUSqb8osYBaL+m4Ab8eCcyUIEDm
	 wWiywzLXEctjfzkgDavbLLz/DsGQCUAR3/UsRRWka3CqvRuxMHtRN/AXsbaRg340Ea/H1
	 Nemk4PkaWI+COuca3ZN3HLOIfXuZpavtCrcVo/dTLY8/le2pSszNttAOnztuMAhnnGOXG
	 mifeG5fYrlTuzbctXvuMpMkTB9O6FZo86hfy/BPtrk7mZqNMS1+k6lBvixWBSMojV5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810326;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=GUqYapR9Ss2G2oeZyDyi1en0FbprIxazKbcQRFrbhAM=;
	b=LXcSfrv6dazuttd1cA2G6fSigUUKQfAGe8hcdQmdtncwKfyW1OIXh+FOdGDA70JGKxl8
	 MtF6heMjxB2jsjzZFMjbIwih+y3WaCD10OAcIgsOiB366vEBqBhdcUNVXoaCJuk6EC/I7
	 X3Dqy2Sw20oEUo6NiFp35ltGiRRCmeLevivJukFMkn5k9QONicJuRfvpomUa21pZoMJhz
	 veHgfschVwu0dTLGkSTLgKiTI0+UMRbEeSrRGfZFMXsdM5R/S9GI4y3Jj9rf2GJwmXrzz
	 PnEqMq91e1cXVUgqvTOXDr+Zyc0R21ihtNcIbagdN0eP7B2B+pdM2Hy2YWUWZlvBArA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TBrDRRwe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8785D606A31D;
	Wed,  9 Dec 2026 09:58:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TBrDRRwe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 369A81F00936;
	Wed,  9 Dec 2026 09:58:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796810326;
	bh=GUqYapR9Ss2G2oeZyDyi1en0FbprIxazKbcQRFrbhAM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TBrDRRwemaumOUvpWVYPiWl7/adkf1UfAt1DNFyQgLANsvRanLd0co9w5pgE52/Cl
	 uwIeJGDfeENqQFfDP0zEGPdCA6/W4qoJaiXYllpfXkzStHPE0j612VgSjN0lSuMkJW
	 pUdnwFy3BsRiiN9xKKo6Tiu285TjcdPhO0ieUO1hQDSrpIfYnKB1Bjh/Id87Znmnam
	 WOXZZ4Ig73DdgO9461KEcECoGfrwNF5mQ600tREuc6tEeCFuO1bgv2XPSOaxhr1Gzu
	 34/oehYrYh6V+fmrNN0g4fAjVHf1WGfMfIhxpEOxCFxhw9oJlLHfzpFCUgbK8/beW/
	 bAqUiesNgUBvg==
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
Subject: [PATCH 01/10] tty: speakup: release the tty if opening it fails
Date: Wed,  9 Dec 2026 10:58:30 +0100
Message-ID: <f20d912cebda2b79bf4980b86d83bcb7283a2a99.1796810085.git.jirislaby@kernel.org>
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

