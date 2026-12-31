Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798749002;
	b=fR2pq8k1Nc//gZUH0oU4DYoRSLr1l2p1/sKazgBVNRu8oGkhPNNIowCKk27Mh9ZUJ+qP
	 1+16mK3d/ifSnqAkY4xMj5kQisrLiJI07Fe/PLi1grTFx/1no/ir9YS/RH1pUjpbfWj6A
	 baJvs3N0SEbVOhnnOMBpRPkKwq8e3FJlSRwZbVua1rjkOc176pNRvMtspAvkJPG9W6DVr
	 jLK/ziRLEkqlA8Qp2y3t9vvLAwEwKTXJfF9rXxSIhZvFqKerwr3mDZQMIU2aAPG+Lc7su
	 LkRPtHSF2cJfp1D7aPBX8E9g09AF5UXcT67Mcuawbg8mhznMCcYuVOK191fI6KbuSqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798749002;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=N86UAx19syVzxVJBA89MbRo9d/dTgUXyRz+GGmf2sQY=;
	b=1loWEsrUiBMB5IpGZDOlXrofWoMOPpFqAYXJorJw0wjEqGkBCIGzLGXCepchhX1rPidK
	 t0xXHehjWtOUxs09fgsaHUmPYtOIFuEJd2UelQlR89zPl0UTnUS93hN2E+m4rKSME7d7i
	 GlTwD8fnTo2KyRyZt+acy/9b+r5JPICdFM4th7mAJOK2rzCNNfXj5L/OiQOETK7eK6Tj1
	 Sppgt1ivRjFUpY2jPHw65KxS11x2vvpRGdaYk5C+sLey6E0DF5+top8zP8sk8CHVyvMKH
	 /uU4tGkhd5W3e0GsNAbyzsPbS0WfuC3L5G7fX01ycGlaQ74XrBPgfWBaQdkMGUJ+ADw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a3BTtF0L;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29F0C606A685
	for <linux-serial@vger.kernel.org>; Thu, 31 Dec 2026 20:30:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29F0C606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a3BTtF0L
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38d387cb0a3so4211616eec.1
        for <linux-serial@vger.kernel.org>; Thu, 31 Dec 2026 12:30:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798749001; x=1799353801; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=N86UAx19syVzxVJBA89MbRo9d/dTgUXyRz+GGmf2sQY=;
        b=a3BTtF0LBgi+p5JhtbzU+7eB75r+23iCeKywFZnUrZ3GQX9LpS1IxDTVn9O45E0siE
         Ha/01KHMwhbsV03f07yJK2ja4XqvGdp+MsY1y7zJM9G+Io/9bPNbrgPA6RsX4hgOJ9JA
         e17f3XboymDsWd0lNCyjVFAyjBY3HGO7dFovVRPXIUUBBEpqOafFrExrJwybnPjmNeul
         TvPSl6mKogXT84dM393YamwubTSlhajAUs65Ikij/6lsHEs4AYNljNbWGQFezjiA14hF
         qYvu6Zb1/587n+TgkQLOh4vRy5f2xc8sZPMCA871ZuCVzDHalKhu7wxAaOKLc0Q4Yvm7
         EMyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798749001; x=1799353801;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N86UAx19syVzxVJBA89MbRo9d/dTgUXyRz+GGmf2sQY=;
        b=q6qlve+Hh1/VwNkkrI49RTALxpOaj+qaVlD9JvjEF49742TjpbT5BZaCqXVPMB42v2
         ILl8nB974wcNYTpTpH2xhn9xscpAywrST1r9Ec5ScelVWntpXpdzQsN1X5JwSTmsz714
         im1J14LYgXsjoBeQdUhCas15bqzuHLXTO1HntXaZ1zA9PdOYzRPs/Au9D2N+3FaDyx9+
         X59LejKGvioxpCUpZbVuBTutdjt0xqvL1/TUez86vKmhGUaf65kxZFa+pW4RGGNpMBPE
         ykzCQ4cstosU6BX4lH8qQlpm6wcDEArrJ/nZXSH3oEuBjdb0Ni6ZGHK4Q+WpFka5TG2u
         CD/Q==
X-Forwarded-Encrypted: i=1; AL+hErFfLn42eBHQZhQZCdQnT9o6FslPreusCStZEPaxb9w6XYxB7jjCSKK3tJnwHkdtX9dxcpRqYBLosqAcntc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjDDMnuEYaoQI0IkhgHiatKikgJRsq+75d4IuCESZtsYCnUrsy
	5bueXYMjVdlJu7AtLd9ZjC403LaII+X78YyFeLw1NEhqK69sYSLvT3eo
X-Gm-Gg: AZFdTZeed+LoWmwr5oWzLq1aoEenDAqMulqsAFxLRzf7CcQw39Yk0o5gbyQp/8i7LGx
	Blysw/Rn/QwMOiRd0FIFX1d9Sh/8FFwZbjNq25+6JmIryg12+/4dfmTACOD+cbNb2l+HnHdsyzf
	3Z0JDwa75w295ee/T3sU3FckcTKBp8GukClXKCh06YJW6iAJyUer9gy9ogTxMTeb5tcuEAUcw2h
	fUEdeQXgSwGWcbqOZW3+hu3pwRRWbbP9958kvO14GULBvCJUaYlsc0eCDiyaejockJ4j/3Dzf8u
	+vtTPhUVEBoZJ1hnCdE8ZFcdODlt1nT4aCRg0f3p426K8cNs9TY33uC6/uDW5NQeC8NeTt/s6KI
	3+3s76Fprs1GWCOzos2x3fGYDkz2VH9hvnjrV3uDWTRARu5PELAIETQJ6LaA/eeoWQLle+O8k7e
	WbJaI3YtE4JDr1urSLSnxUa5vo+snSsTpIhVJyBfGoPVV8MiwYZw9r67TQJifMBJg2XaHChXBtV
	g6lAjyAE4av2REFF2f8eL2qrx2zl8HWm8UKYx5UrxfxAxvW3QtwY7boPyKomjsfUS4KMLu4UrER
	262peYCAGpa++fvmhDVYO4gg696irhlhjWk=
X-Received: by 2002:a05:693c:8604:b0:38d:289d:b304 with SMTP id 5a478bee46e88-38d289dba0dmr27045653eec.1.1798749001186;
        Thu, 31 Dec 2026 12:30:01 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm73133058eec.27.2026.12.31.12.29.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:30:00 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] tty: n_gsm: shut down timers before releasing DLCIs
Date: Fri,  1 Jan 2027 04:29:56 +0800
Message-ID: <20261231202956.3226757-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

gsm_cleanup_mux() deletes gsm->kick_timer, t2_timer and ka_timer before
unregistering devices and releasing DLCIs, but it leaves each DLCI's t1
timer alive. A concurrent t1 callback can call gsm_dlci_open() and re-arm
ka_timer after the mux timer was deleted; gsm_mux is then freed while
that timer remains pending, causing a use-after-free when it fires.

Shut down the mux timers, shut down each DLCI's t1 timer before releasing
it, and reinitialize the mux timers when activating a mux again.

Fixes: 72206cc730b5 ("tty: n_gsm: add keep alive support")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/tty/n_gsm.c | 25 ++++++++++++++++---------
 1 file changed, 16 insertions(+), 9 deletions(-)

diff --git a/drivers/tty/n_gsm.c b/drivers/tty/n_gsm.c
index babd9df..8cdb241 100644
--- a/drivers/tty/n_gsm.c
+++ b/drivers/tty/n_gsm.c
@@ -3142,22 +3142,25 @@ static void gsm_cleanup_mux(struct gsm_mux *gsm, bool disc)
 		dlci->dead = true;
 	}
 
-	/* Finish outstanding timers, making sure they are done */
-	timer_delete_sync(&gsm->kick_timer);
-	timer_delete_sync(&gsm->t2_timer);
-	timer_delete_sync(&gsm->ka_timer);
-
-	/* Finish writing to ldisc */
-	flush_work(&gsm->tx_work);
+	/* Shut down mux timers; live DLCI timers must not re-arm them. */
+	timer_shutdown_sync(&gsm->kick_timer);
+	timer_shutdown_sync(&gsm->t2_timer);
+	timer_shutdown_sync(&gsm->ka_timer);
 
 	/* Free up any link layer users and finally the control channel */
 	if (gsm->has_devices) {
 		gsm_unregister_devices(gsm_tty_driver, gsm->num);
 		gsm->has_devices = false;
 	}
-	for (i = NUM_DLCI - 1; i >= 0; i--)
-		if (gsm->dlci[i])
+	for (i = NUM_DLCI - 1; i >= 0; i--) {
+		if (gsm->dlci[i]) {
+			timer_shutdown_sync(&gsm->dlci[i]->t1);
 			gsm_dlci_release(gsm->dlci[i]);
+		}
+	}
+
+	/* Finish writing to ldisc after all DLCI timers are quiet. */
+	flush_work(&gsm->tx_work);
 	mutex_unlock(&gsm->mutex);
 	/* Now wipe the queues */
 	tty_ldisc_flush(gsm->tty);
@@ -3194,6 +3197,10 @@ static int gsm_activate_mux(struct gsm_mux *gsm)
 	else
 		gsm->receive = gsm1_receive;
 
+	timer_setup(&gsm->kick_timer, gsm_kick_timer, 0);
+	timer_setup(&gsm->t2_timer, gsm_control_retransmit, 0);
+	timer_setup(&gsm->ka_timer, gsm_control_keep_alive, 0);
+
 	ret = gsm_register_devices(gsm_tty_driver, gsm->num);
 	if (ret)
 		return ret;
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

