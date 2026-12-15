Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322003;
	b=Tyxh82AZw13nmQ+mqd2IlDtPh6qssbH0G+h2wGfXExBRL0CjwJFVxVfi4LtL7eoedhPc
	 yJIqYfvaoljXxF5LHV0ng8fVU+Tyw1e7wDdCPzP6fmZvvTkiCg0kZN20qmICQd1XpnVDi
	 4Pj/cneo1m3ksjz6+2WJKQYvcG4BddKcatnwMnM0LPOQ8M3b37+2QroAtzAerRD5SH2qv
	 VAxaTH1Ts6QKzCr1AL4dYeklrQcuYcseU9V/O+DaWcP4qujfrYb7JgOkuHBVwh59xugiG
	 ZGnuogED2i8GuQ8lqyaUJyqAkUo1ExhMUVwyD4R1y1hUE0xn+Deabndg7iPh6lGbRGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322003;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Cu1mlswLpMe9vqeWo4vs9pWw749Db8LHyKMVv6CCVEU=;
	b=GXSIppfxO9dftSsKh5P/lNuYcbuQ2zfv6TEjYEB62LsrNhoM1dLU/yoMnv4MoqHvppsu
	 Hlf1fR6Z2ZF4wgmILqZqD8ctDtv70tf/fig0poNgAMDzIoadmkXV3JCytBYoXpUa0zQDm
	 dK+IsirBOztdIBylGaXAxhnusFm2kQpyBWdMiYdJ/gWRmbA2rfsI5thKWY0DwRygB6CmY
	 wuxLFrgFk9hJaSMiJTliIB+Hu1Cbtw7veWQdk1fdxFE4Alj22BCs8QKTMbt9L9DjMhqgR
	 LxZ2updpylr3D+PLSCilDuljyn6BY96Wesxs1hYH4T+aIHFeUUrxCTFhDyUioV2+RvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iDuMM96k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37A97606A31D
	for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 08:06:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iDuMM96k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 231341F01564;
	Tue, 15 Dec 2026 08:06:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797322003;
	bh=Cu1mlswLpMe9vqeWo4vs9pWw749Db8LHyKMVv6CCVEU=;
	h=From:To:Cc:Subject:Date;
	b=iDuMM96kywSKudb3tA7PeZDjF7bgRhk4pnsU5vJtbFBzF6cyIsgY+pPyWvTeDawT4
	 Lr9bibm9z3sjTajsGGcy/RUfhEQASw0CGSECLqUw0ibz/H1XzQxIlSUkDU2CfhZp4v
	 hc9cWnKkKwBkxXAop5MtKtVFsa1FxHWvzMhs7RzoouX3ma/2kr0To0FosEAP0eLvKh
	 qM6OIzUmr/XJ/+cSgmTi9s1xa1NFegQ+1DZCP2YTkR1ZrGd7JbD9pVjhyqaJqcy3kD
	 uTu3PiH0qGP/GJRdZtCPxSKCk2Il8zuVAQ/43Fn2KYBB2rLZnaFmVHkzUH5ZqRGJmR
	 7AhFbkNV6Traw==
From: "Jiri Slaby (SUSE)" <jirislaby@kernel.org>
To: gregkh@linuxfoundation.org
Cc: linux-serial@vger.kernel.org,
	"Jiri Slaby (SUSE)" <jirislaby@kernel.org>
Subject: [PATCH] tty: vt_ioctl: use list_for_each_entry()
Date: Tue, 15 Dec 2026 09:06:40 +0100
Message-ID: <20261215080640.44236-1-jirislaby@kernel.org>
X-Mailer: git-send-email 2.56.1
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

vt_event_post() iterates vt_events using list_for_each() and converts
each node using list_entry(). Use list_for_each_entry() instead. This
makes the pos and head variables unnecessary, so drop them.

Assisted-by: LLM
Signed-off-by: Jiri Slaby (SUSE) <jirislaby@kernel.org>
---
 drivers/tty/vt/vt_ioctl.c | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/drivers/tty/vt/vt_ioctl.c b/drivers/tty/vt/vt_ioctl.c
index ecefe4a666f2..18e55a89f4f6 100644
--- a/drivers/tty/vt/vt_ioctl.c
+++ b/drivers/tty/vt/vt_ioctl.c
@@ -110,18 +110,15 @@ static DECLARE_WAIT_QUEUE_HEAD(vt_event_waitqueue);
 
 void vt_event_post(unsigned int event, unsigned int old, unsigned int new)
 {
-	struct list_head *pos, *head;
+	struct vt_event_wait *ve;
 	unsigned long flags;
 	int wake = 0;
 
 	spin_lock_irqsave(&vt_event_lock, flags);
-	head = &vt_events;
-
-	list_for_each(pos, head) {
-		struct vt_event_wait *ve = list_entry(pos,
-						struct vt_event_wait, list);
+	list_for_each_entry(ve, &vt_events, list) {
 		if (!(ve->event.event & event))
 			continue;
+
 		ve->event.event = event;
 		/* kernel view is consoles 0..n-1, user space view is
 		   console 1..n with 0 meaning current, so we must bias */
-- 
2.56.1

