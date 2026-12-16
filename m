Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409645;
	b=CLBqF+I3rUXMBrvLq7iAnDpLo5uxpBU+l+eYzjFytONeU7Zo7cPuZkhkROgvEGn+hYh5
	 xUKK8cjnWOpsNvMfNLNFAAein50/meSG42Dm9PWSNIms0YrrA5cQPsh6jZeqytLDaF8Eg
	 mtyIgaHmwirSqfuaJdZGt9lSlcMpeB/5O+pJ0GJZMoWS+uuKxzrpdidEX8UFbsIOsqCIc
	 Lc7lhvGGa6hflLYSHMeRm3iN9uctzYkjvz799Wh99qQpSnHYA/bgaVcQ3km4LCSHxJFGg
	 eMCg++hUFK2HawBJtgsqGZJqn8qhPcaoZMGQqXOaRK3NfN9pDchEpFIFEEmkGNCy2gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409645;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Ku1cm69zgg/XtUp2/roF8C4ZjneBVJyudYg7dx3S0HE=;
	b=swUSHO15LKzTL+xHZXiFAWVHEtY9310S5gYVILnlglOtSS/50Ap4cc4a2gUvbnBAp0Pn
	 eiP3tHJ+1m7ITZp8/thOuPjnaYVaSRArPpHfXkApxUpopTIr4lrOB9IX973urj0XTFoKa
	 XwzB+5q5FwQ9g2uA4S1LRGDQkQEPkWI+yvk6LETXx+sOk/8PjIhwKrYzM9tbtrObqS7Bu
	 XyBvA2RA0cxBjKhgYJIaIZGq/weQLSC/0/beGWelWhQWHrYmpaZxPFXNrTEd+qqaJKloq
	 zurFfMuXV2fCsnl0OBik0DsyPOtMxL/BrzaXnST6WpZzfTtxAN1HXMQWiqtNxu+DZ8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XasBPRFE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D7D1606A31F
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 08:27:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XasBPRFE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0F3B1F01562;
	Wed, 16 Dec 2026 08:27:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797409645;
	bh=Ku1cm69zgg/XtUp2/roF8C4ZjneBVJyudYg7dx3S0HE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XasBPRFE3MxNM1Eqvlb0cJo+Vy0tkPeAhlvAqtaTWid+s+5kLX41CO9UctZsXkaK2
	 SIYsi++BhPbMybdUOc6xg2bgDRX1DhXo5i5XEkJzSlFnfPEWv9vEke/97khOnuLhDA
	 Z6QL3to8Jmgr586g3DQdcf8xpETZn4mk/wUzRDm0I83vWPGLuHTiqYKvAJt/wRWZot
	 +gVBqZ1z50+oSOgEtTe2VVdkMbNuAs9K6MILnYNdiP9tr6Mx1y2GP3d/S/s7mmFL10
	 vj7YreocGruD/4T4UZuLiuG/KAgNEPw6LPUkhkvNtLkoWLF0PwI+sXxujDX/EcHc2e
	 Z5mrZPy69n+9w==
From: "Jiri Slaby (SUSE)" <jirislaby@kernel.org>
To: gregkh@linuxfoundation.org
Cc: linux-serial@vger.kernel.org,
	"Jiri Slaby (SUSE)" <jirislaby@kernel.org>
Subject: [PATCH 01/19] tty: introduce tty_current guard
Date: Wed, 16 Dec 2026 09:27:03 +0100
Message-ID: <15f2f75ba9c6efc6cc8440d5e3db59c6931b2b38.1797409533.git.jirislaby@kernel.org>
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

Introduce a conditional tty_current class. It wraps get_current_tty()
and drops the reference using tty_kref_put() when going out of scope.
Together with scoped_current_tty(), which returns the tty inside a
scoped_guard(tty_current) block, this allows users to drop the explicit
tty_kref_put() calls and NULL checks: the guarded block is simply
skipped if the current task has no controlling tty.

This mirrors the existing tty_port_tty guard and scoped_tty().

Assisted-by: LLM
Signed-off-by: Jiri Slaby (SUSE) <jirislaby@kernel.org>
---
 include/linux/tty.h | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/include/linux/tty.h b/include/linux/tty.h
index 62b835959f91..31cec6e4f49e 100644
--- a/include/linux/tty.h
+++ b/include/linux/tty.h
@@ -2,6 +2,7 @@
 #ifndef _LINUX_TTY_H
 #define _LINUX_TTY_H
 
+#include <linux/cleanup.h>
 #include <linux/fs.h>
 #include <linux/major.h>
 #include <linux/termios.h>
@@ -385,6 +386,17 @@ static inline int tty_dev_name_to_number(const char *name, dev_t *number)
 { return -ENOTSUPP; }
 #endif
 
+__DEFINE_CLASS_IS_CONDITIONAL(tty_current, true);
+__DEFINE_UNLOCK_GUARD(tty_current, struct tty_struct, tty_kref_put(_T->lock));
+static inline class_tty_current_t class_tty_current_constructor(void)
+{
+	class_tty_current_t _t = {
+		.lock = get_current_tty(),
+	};
+	return _t;
+}
+#define scoped_current_tty()	((struct tty_struct *)(__guard_ptr(tty_current)(&scope)))
+
 extern struct ktermios tty_std_termios;
 
 int vcs_init(void);
-- 
2.56.1

