Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409663;
	b=JfKwl9bC0+Rh1Kuwkz9SoUonvfExIU0Vc0XXyL3nf8mWl5M9RE46lARVMwJ9LX9ZYkb0
	 idkdC6uQj4tZa88TTQV6hLUUR+Euv2o1le4d/Dda0ULkN3Xw6OdXfFUrej2ELjatEihgr
	 s4bMS+15JS0N5X+j5I10qfszdwBfSW8U1eZ9okkkcpIX7C85P+B897U6kDDcsTirvKHT+
	 YkbLFr201RUAgcLE4+sjCuHtoo9XNlikQ1+dYqK+YxrpWAPOFgGKihS71zWe8j+sTRuqQ
	 xVmnOaGE9LE9u/gegNPgjocyGpnENAm9f39yRKg5OueXmZofK5jSIWOhCHTACWHaRFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409663;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=fba8rJxR3p8Auu+xlWVEPEPO5Ji3IUkOBOg/0nF1C5o=;
	b=PLJuDTBoJOUnq09H3wu3m5mlVHFkY+i64ql4DyMrkRF/qpHVmhclQ2dzETg1V2brKqej
	 mNflAMoCFb96gOu54xg4cDtvZXTy2WV7yNtBw1f6qVEtlt7EL8c7Vv9aMuvY08oQEyjbt
	 3cWFMuqMmwEe+4tOXnROoiNgJqKI4l8hcuusBMSVTSsAq9VIPxFMP5WbzmZkQ1mWnjihd
	 Tcg9T3kfsxfTE7uwOXGknGdP1ATt8rHJ+ZOFgT8qn0P/Mf8Nxhn68/ZeTQD/RCCUmPGbV
	 zXM7XQh6XeQf20KtQAYaJ+NYo6lRC50GWllo/d/U0cgCAqQBxuUxTKQy3rjNDxdhnZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VaNHXg0q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94B51606A31F
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 08:27:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VaNHXg0q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57EDD1F01562;
	Wed, 16 Dec 2026 08:27:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797409663;
	bh=fba8rJxR3p8Auu+xlWVEPEPO5Ji3IUkOBOg/0nF1C5o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VaNHXg0ql9sdlhz+ud4ejGbVBeXBpOdhdlv9q7H0OtlsAswyiRfGxr1NbnFg0Mta0
	 FxOq/dfMKxgRaRj/FVX7zafkJS1TJHT67M7Xst3Krpb+OUZnXWiRW+Yquh5Af0SHxN
	 k/WDh9hWgOmskTWgFxLHREpWbRMAyMc8WHTx4x+LDeWgfetnphhHnKknBVLD9f8vpM
	 IAK8a2LJK1Sa0Zm9PFwgPVrIgQvwl11s3CvVhv3SDoK/1lSu3NVaqDhQ3OciD7ofr9
	 H8I6Ra+uKZMH42OPSOcS0qS7pR8LjEHNR6yDRsU64XnebDCG80Vx2cjsP1Wz5NeAcP
	 Hig8BRqmDKYvg==
From: "Jiri Slaby (SUSE)" <jirislaby@kernel.org>
To: gregkh@linuxfoundation.org
Cc: linux-serial@vger.kernel.org,
	"Jiri Slaby (SUSE)" <jirislaby@kernel.org>
Subject: [PATCH 13/19] tty: vt_ioctl: use guard()s
Date: Wed, 16 Dec 2026 09:27:15 +0100
Message-ID: <e33bba27f9d4eb6fd1331ad02c2191e47f072834.1797409533.git.jirislaby@kernel.org>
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

Convert the explicit lock/unlock pairs of vt_event_lock and
vt_spawn_con.lock to guard() and scoped_guard().

This drops the flags variables and the explicit unlocks. The locked
regions are unchanged. In particular, vt_event_post() still wakes up
the waiters only after vt_event_lock is released. 'wake' is converted
to bool and the re-indented comment is reformatted to the usual kernel
style while at it.

Assisted-by: LLM
Signed-off-by: Jiri Slaby (SUSE) <jirislaby@kernel.org>
---
 drivers/tty/vt/vt_ioctl.c | 50 ++++++++++++++++++---------------------
 1 file changed, 23 insertions(+), 27 deletions(-)

diff --git a/drivers/tty/vt/vt_ioctl.c b/drivers/tty/vt/vt_ioctl.c
index 18e55a89f4f6..96ac93a1e7f5 100644
--- a/drivers/tty/vt/vt_ioctl.c
+++ b/drivers/tty/vt/vt_ioctl.c
@@ -111,37 +111,36 @@ static DECLARE_WAIT_QUEUE_HEAD(vt_event_waitqueue);
 void vt_event_post(unsigned int event, unsigned int old, unsigned int new)
 {
 	struct vt_event_wait *ve;
-	unsigned long flags;
-	int wake = 0;
+	bool wake = false;
 
-	spin_lock_irqsave(&vt_event_lock, flags);
-	list_for_each_entry(ve, &vt_events, list) {
-		if (!(ve->event.event & event))
-			continue;
+	scoped_guard(spinlock_irqsave, &vt_event_lock)
+		list_for_each_entry(ve, &vt_events, list) {
+			if (!(ve->event.event & event))
+				continue;
+
+			ve->event.event = event;
+			/*
+			 * kernel view is consoles 0..n-1, user space view is console 1..n with 0
+			 * meaning current, so we must bias
+			 */
+			ve->event.oldev = old + 1;
+			ve->event.newev = new + 1;
+			wake = true;
+			ve->done = 1;
+		}
 
-		ve->event.event = event;
-		/* kernel view is consoles 0..n-1, user space view is
-		   console 1..n with 0 meaning current, so we must bias */
-		ve->event.oldev = old + 1;
-		ve->event.newev = new + 1;
-		wake = 1;
-		ve->done = 1;
-	}
-	spin_unlock_irqrestore(&vt_event_lock, flags);
 	if (wake)
 		wake_up_interruptible(&vt_event_waitqueue);
 }
 
 static void __vt_event_queue(struct vt_event_wait *vw)
 {
-	unsigned long flags;
 	/* Prepare the event */
 	INIT_LIST_HEAD(&vw->list);
 	vw->done = 0;
 	/* Queue our event */
-	spin_lock_irqsave(&vt_event_lock, flags);
+	guard(spinlock_irqsave)(&vt_event_lock);
 	list_add(&vw->list, &vt_events);
-	spin_unlock_irqrestore(&vt_event_lock, flags);
 }
 
 static void __vt_event_wait(struct vt_event_wait *vw)
@@ -152,12 +151,9 @@ static void __vt_event_wait(struct vt_event_wait *vw)
 
 static void __vt_event_dequeue(struct vt_event_wait *vw)
 {
-	unsigned long flags;
-
 	/* Dequeue it */
-	spin_lock_irqsave(&vt_event_lock, flags);
+	guard(spinlock_irqsave)(&vt_event_lock);
 	list_del(&vw->list);
-	spin_unlock_irqrestore(&vt_event_lock, flags);
 }
 
 /**
@@ -454,11 +450,11 @@ static int vt_k_ioctl(struct tty_struct *tty, unsigned int cmd,
 		if (!valid_signal(arg) || arg < 1 || arg == SIGKILL)
 			return -EINVAL;
 
-		spin_lock_irq(&vt_spawn_con.lock);
-		put_pid(vt_spawn_con.pid);
-		vt_spawn_con.pid = get_pid(task_pid(current));
-		vt_spawn_con.sig = arg;
-		spin_unlock_irq(&vt_spawn_con.lock);
+		scoped_guard(spinlock_irq, &vt_spawn_con.lock) {
+			put_pid(vt_spawn_con.pid);
+			vt_spawn_con.pid = get_pid(task_pid(current));
+			vt_spawn_con.sig = arg;
+		}
 		break;
 
 	case KDFONTOP: {
-- 
2.56.1

