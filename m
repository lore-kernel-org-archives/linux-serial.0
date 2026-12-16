Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409649;
	b=xWO01HmA6VQnGNKfatB9RNwXCJ9aHC+ogysKScp0sg/2e/8rWlIReRNWU7X6fvvJk8r6
	 LbAHWww/qo+XsXbQjnCSTau7LWhZkHr2xiUsVE+LVO0VY9f9LoT5H9MAM9oKfk85bwCim
	 DIgF5Ci6DyFS+7xxbOuhyIgHVxD4hAJdbpJiJlqsOXTX0mR8s5liTd6Kifjfo3Nd0SLRo
	 csa1fNcob50iw8vgCNcvTKhqxgf0lQhx2AC1/+Gyneo+uYQAUAUlhgFbMRUlnsDOv+m6A
	 iF2qVU8FLbw81IPIEiGCzRXQ+X3O68qc9YG7zwW8l5VdedrBPDtoyqdb4PXl09sAEHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409649;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=e7qOhhjYh8r8Lro87NtBWR7wI7TGQQ8C5Je0XRSjOt0=;
	b=2ZYM2LBA4eSCtODPg8rEo45TFWWkytJWNAa2gEl6Op+Hk08IiEbIIFFfZc8gSi7rkY8F
	 MiUwroxTZPVH90PcpiPzFaCXdq6TXREqd4nlmbgR7PsC47eLpZrh1rmrl/lB2nZsw3Een
	 YkftsBsPf2mykZ9f8c5qc+m78hJrQzdHOwcIUQUbKm5Ei5ofRDdkd0rx+4KYlJXMYrstC
	 gz6wDSe/HO9b52AyjImO0K53wiKkaQj7uKnuTyR55/zNhpEb4KJc1WPezpICVxuXExne1
	 WY1qML6RsBiGnUMqsprKqJtEtXYvdmJXDot8w6AsAUMjwOwtLdA0C2rspdp4LN8wsXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lOTEvXAO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7806606A31F;
	Wed, 16 Dec 2026 08:27:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lOTEvXAO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 626CE1F00936;
	Wed, 16 Dec 2026 08:27:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797409649;
	bh=e7qOhhjYh8r8Lro87NtBWR7wI7TGQQ8C5Je0XRSjOt0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lOTEvXAOO+Llghk/KNJxPdmanDy0MHVC1+5TG7M/skL3TqxuzpeumkHbxjNF/dDKQ
	 sUs1S1+F89dt3QYm5fYbKV2rWd+bfkrHEmw8a5wfp7A8UwhCb9wQDjJFlokJSpjAzX
	 YAHo8IqJwpM3wliz70eC0Mkf1IHZgTPL2TFxWuA7CSpbjhMtK+O3PjIbcLt4M/hyNf
	 WlmfXA2mIY++y/eUs9TQM7KOi0+4Ro1rgdiZyWr16kQqKZww5myCwY+q/f+FfIcMeu
	 CJSx5oVMFvZWCPCqD4clsMThfEv2rVZKEv+9REqd/BcUZPU710sYSS1rE3cwjZn8Ft
	 o/F9uJu0rebWw==
From: "Jiri Slaby (SUSE)" <jirislaby@kernel.org>
To: gregkh@linuxfoundation.org
Cc: linux-serial@vger.kernel.org,
	"Jiri Slaby (SUSE)" <jirislaby@kernel.org>,
	John Johansen <john.johansen@canonical.com>,
	Georgia Garcia <georgia.garcia@canonical.com>,
	Paul Moore <paul@paul-moore.com>,
	James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	apparmor@lists.ubuntu.com,
	linux-security-module@vger.kernel.org
Subject: [PATCH 03/19] apparmor: use guard()s in revalidate_tty()
Date: Wed, 16 Dec 2026 09:27:05 +0100
Message-ID: <55475c07c812a94343d14a04ea45d642db1d7a10.1797409533.git.jirislaby@kernel.org>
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

Use scoped_guard(tty_current) and guard(spinlock) in revalidate_tty()
instead of get_current_tty()/tty_kref_put() and explicit
spin_lock()/spin_unlock(). This simplifies the code by dropping the
explicit NULL check, unlock and put, and turns the nested !list_empty()
block into an early break.

no_tty() is still called only after both the lock and the tty reference
are dropped. drop_tty is converted to bool while at it.

Assisted-by: LLM
Signed-off-by: Jiri Slaby (SUSE) <jirislaby@kernel.org>
Cc: John Johansen <john.johansen@canonical.com>
Cc: Georgia Garcia <georgia.garcia@canonical.com>
Cc: Paul Moore <paul@paul-moore.com>
Cc: James Morris <jmorris@namei.org>
Cc: "Serge E. Hallyn" <serge@hallyn.com>
Cc: apparmor@lists.ubuntu.com
---
Cc: linux-security-module@vger.kernel.org
---
 security/apparmor/file.c | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/security/apparmor/file.c b/security/apparmor/file.c
index baca370ddfc0..2f22e82e7d64 100644
--- a/security/apparmor/file.c
+++ b/security/apparmor/file.c
@@ -679,15 +679,16 @@ int aa_file_perm(const char *op, const struct cred *subj_cred,
 
 static void revalidate_tty(const struct cred *subj_cred, struct aa_label *label)
 {
-	struct tty_struct *tty;
-	int drop_tty = 0;
+	bool drop_tty = false;
 
-	tty = get_current_tty();
-	if (!tty)
-		return;
+	scoped_guard(tty_current) {
+		struct tty_struct *tty = scoped_current_tty();
+
+		guard(spinlock)(&tty->files_lock);
+
+		if (list_empty(&tty->tty_files))
+			break;
 
-	spin_lock(&tty->files_lock);
-	if (!list_empty(&tty->tty_files)) {
 		struct tty_file_private *file_priv;
 		struct file *file;
 		/* TODO: Revalidate access to controlling tty. */
@@ -697,10 +698,8 @@ static void revalidate_tty(const struct cred *subj_cred, struct aa_label *label)
 
 		if (aa_file_perm(OP_INHERIT, subj_cred, label, file,
 				 MAY_READ | MAY_WRITE, IN_ATOMIC))
-			drop_tty = 1;
+			drop_tty = true;
 	}
-	spin_unlock(&tty->files_lock);
-	tty_kref_put(tty);
 
 	if (drop_tty)
 		no_tty();
-- 
2.56.1

