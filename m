Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979819;
	b=j5unPOqdkmTloWtYoXsbxZby9spXJRmDc4oL+8lu/P0rAWi3pe0gpuTUIF6t7CG8pjA7
	 j9CDWCybZm7CmD/waykX/YPdYEyK2UqVCbOt7H9c0fdW/gKbnf0TXoWAfroLkzGPwyMwV
	 OP5weheDV0K119WfVaFSYlYdGwQPrDsrvR4gdaz9MsGtDM7uUKJoSNGwhSHzkph/+HoKO
	 dyrGOnfm1Ht4POt+uvRYs3XNog+1T0N36pRVvKBuZI0Sl7xClHJDBx1lZT/7yYh0WdKnZ
	 HJJk2f5gQS6bI9BI4J768TzSyEDdZSnEZvOzFyOx8w42l9in1eAPgToZdJGvdyGKe5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979819;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=GUqYapR9Ss2G2oeZyDyi1en0FbprIxazKbcQRFrbhAM=;
	b=3FRAJABTRngvx013syLuVuXaSZa5iBFZORz+v1j3FbK6eLySJQ66Lc8NEHGEw2KijoGe
	 to0SOLQxmeHvcASmPnRVnVKDDkkMVdgzZeQrhFKPG2IDDyP0znT/NjB9r1OZJj0sfldEe
	 jOg2o4Uqs8muxLLDd2ZX8p1CO/wLrppEMOjvHcDqaW7gHtCDQxydOno4R0bwpCinMEisR
	 I803LV4IYvQeXSszN6UTmZv4AJO+8KdrMvnZn/D6BuFBf/LITYVlSDexHsMfJY/RgHbA3
	 LXych3dLy89kXB8AT9SFscXJSlipKGbq8mREJV1nPHdn7SA7jka9JkInb1T5Xe22SbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fbMLA5Xp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72878606A695;
	Fri, 11 Dec 2026 09:03:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fbMLA5Xp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68DDF1F00A11;
	Fri, 11 Dec 2026 09:03:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796979819;
	bh=GUqYapR9Ss2G2oeZyDyi1en0FbprIxazKbcQRFrbhAM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fbMLA5Xp2QQjW51Sv8mIW0gLlgOJaExarnvckRKtH8gZVMkjvDzj10SXiaMFjOi2U
	 fhAGLpWLUGhDOvd9xK2iBzzQbSvF2DlJTftELYlqaDB0bD8fmAkP60NzO674iD82jK
	 bdmH4eUGFBTbDJ9j3GD/eA77MNug9x8wYNA3/66pn7dD7zFppj6QDaIe9ERu/8vDxK
	 YSJAfvcQYdAAVpdx2uTrhT+dcWXAqZxq8hwNkWiaXP6uoj84EKRcq50FNXePkALXD6
	 C0nnqMEl25MAIMC515oTyTbKn0gE5wvyRu+Qdi8FKJXvzEe/bFdru67za6h5HqSppf
	 gdX2eHzAeQSsA==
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
Subject: [PATCH v3 02/11] tty: speakup: release the tty if opening it fails
Date: Fri, 11 Dec 2026 10:03:22 +0100
Message-ID: <d810b4acb42d073542a78a1414d238f6858dee9e.1796975541.git.jirislaby@kernel.org>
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

