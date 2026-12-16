Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409658;
	b=Pam3eCAHb2LtffSAO/DH0ZuEAXFSzdtRuyhF0t2fCeGsxVj5rZ34ljN+0fCxJx+XueuA
	 tntySNKCxbnc2QYFvCtYB1dldlbmXi+TcXudQFMhVCdq25Fh1VQQkM2KqfgXEGJwzWBe/
	 QHAH0r17f0b3IUEz8bBpCgSuQ5JnhiB6ZuxamDUiXtGrlZl1+VywmK74ENA9PFvmMQvX8
	 Xl8uJC/ZK1lrN1CFuMNaaRBftv/zZI6KDq1V/1xLHxC4WrXkwpREVOO8h5Xqm0iOOWBw2
	 RfzAcfbmU1qJCEjwsWC/s6OF1uBiaHpEY7tKLiMgf+/fQPK1fIlkzGCXR8KS/aXSZRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409658;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=zA55bJ8gT7iSthnn0DxwrYx0G/FWKKb0cbsabAFhLb8=;
	b=HFooJjX9ZI4kL+Sprmxu5IDb9PSWdGtU7MT8WcWmr0HldlClP85Xvq8uNCEVqhOXyZcj
	 VJyPwjs1spw7Rw69ahbK8ZxJl4T08RwBqOMP1n616tqzf1n3iypWXHY85A+Pdp/A1HXwm
	 tYxu6vQfFc+H2N9Wn1+vE1qLbwTYaoG+N6cpXItPEqe9jSGRHXVFU/s9kqTxOKj+vOvse
	 tqnhA8jxvrltlwWOMtCSlxVnU3VMOae2wHO2JBXSCZdk/CPjeO05JXw9BraAVxRHJiNOF
	 np2C7s8WGc4yaF2mIRbVrLyuRrfEcbflf4pTiYn0hdmsC9A9EaEqBgI9EjfoGZbeGsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EOct0Z66;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33C97606A326
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 08:27:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EOct0Z66
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 385D51F00936;
	Wed, 16 Dec 2026 08:27:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797409658;
	bh=zA55bJ8gT7iSthnn0DxwrYx0G/FWKKb0cbsabAFhLb8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EOct0Z66hpu/jQSl1qaj/fozEnXBkvmPQvJmokv4RvRLCHEQz86VovsE9+oSp9/nt
	 mKb9xtcjtvu6eCiPYX828/S68aVJnd/h2wZRBfFPeaN0xJN8Bq+RzwLzVh1pNO2Dmr
	 g39pz5REnIcFodY+Ii18tFGBGlIT+OqYDkTlba5Bz/JeBohsc7fWXIhsrihDeX8m27
	 8VnHMEkwt00wDo5Uh1fT6e+at0Pviiqo5Tup1Q1/dNzB4tI/lDe8X/yBo49yPgPnsG
	 3UrsbfS45/tbZm3c5XNLRMRc7TmqLM/WrYfrFnlktx031iTSVfi962p4cqvS7PqU/e
	 B06fgu1/iR0/g==
From: "Jiri Slaby (SUSE)" <jirislaby@kernel.org>
To: gregkh@linuxfoundation.org
Cc: linux-serial@vger.kernel.org,
	"Jiri Slaby (SUSE)" <jirislaby@kernel.org>
Subject: [PATCH 09/19] tty: tty_io: use guard() in tty_kopen()
Date: Wed, 16 Dec 2026 09:27:11 +0100
Message-ID: <86f269b6cd270a94e5060fb82cc76e6258aae579.1797409533.git.jirislaby@kernel.org>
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

Use scoped_guard() for tty_mutex in tty_kopen(). This drops the explicit
unlocks and the out label. The error paths now break out of the guarded
block instead of jumping to the label.

tty_driver_kref_put() is still called without tty_mutex held, as
before. And the early return on a failed driver lookup still does not
put the driver, as there is no reference to put in that case.

Assisted-by: LLM
Signed-off-by: Jiri Slaby (SUSE) <jirislaby@kernel.org>
---
 drivers/tty/tty_io.c | 44 ++++++++++++++++++++++----------------------
 1 file changed, 22 insertions(+), 22 deletions(-)

diff --git a/drivers/tty/tty_io.c b/drivers/tty/tty_io.c
index 2c4b665f86ff..3e5fa4646f88 100644
--- a/drivers/tty/tty_io.c
+++ b/drivers/tty/tty_io.c
@@ -1962,33 +1962,33 @@ static struct tty_struct *tty_kopen(dev_t device, int shared)
 {
 	struct tty_struct *tty;
 	struct tty_driver *driver;
-	int index = -1;
 
-	mutex_lock(&tty_mutex);
-	driver = tty_lookup_driver(device, NULL, &index);
-	if (IS_ERR(driver)) {
-		mutex_unlock(&tty_mutex);
-		return ERR_CAST(driver);
-	}
+	scoped_guard(mutex, &tty_mutex) {
+		int index = -1;
 
-	/* check whether we're reopening an existing tty */
-	tty = tty_driver_lookup_tty(driver, NULL, index);
-	if (IS_ERR(tty) || shared)
-		goto out;
+		driver = tty_lookup_driver(device, NULL, &index);
+		if (IS_ERR(driver))
+			return ERR_CAST(driver);
 
-	if (tty) {
-		/* drop kref from tty_driver_lookup_tty() */
-		tty_kref_put(tty);
-		tty = ERR_PTR(-EBUSY);
-	} else { /* tty_init_dev returns tty with the tty_lock held */
-		tty = tty_init_dev(driver, index);
-		if (IS_ERR(tty))
-			goto out;
-		tty_port_set_kopened(tty->port, 1);
+		/* check whether we're reopening an existing tty */
+		tty = tty_driver_lookup_tty(driver, NULL, index);
+		if (IS_ERR(tty) || shared)
+			break;
+
+		if (tty) {
+			/* drop kref from tty_driver_lookup_tty() */
+			tty_kref_put(tty);
+			tty = ERR_PTR(-EBUSY);
+		} else { /* tty_init_dev returns tty with the tty_lock held */
+			tty = tty_init_dev(driver, index);
+			if (IS_ERR(tty))
+				break;
+			tty_port_set_kopened(tty->port, 1);
+		}
 	}
-out:
-	mutex_unlock(&tty_mutex);
+
 	tty_driver_kref_put(driver);
+
 	return tty;
 }
 
-- 
2.56.1

