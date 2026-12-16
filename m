Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409655;
	b=hRoTF0XiiaR+J3P/YGcgo6DMBM8HBVPT1KYZ5lz/yV93R2TfGbchAs4TDpIGesrz5cT1
	 PoRVp7lpWjwRwZBWTw1k96XTanD1KkRmscOaIC3ZedqjWQpIeDNdzsrWYWBR7mOyfpGlQ
	 SLF7GuY5H9wvD36pRCCY+qJnEw2gEMIuop551YU8V/xHmul0rWQLz+naL9mMCz71x3LNS
	 X75EZdey+PMr/u9ozqGnNuFFN2b2mZ3XkFvAWMl7K08QofslbSqM1IrPzXdjqoJ8XWgY7
	 7HvcuMaFT8p5ARWQq5S4bx9DJHIMP4JI2Dg/DnZizDWPTZCb2tujuMiD+8fnLMTO5fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409655;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=xKNnmVXiVoBCZ++yeKn4H6m9qo7RP2qn3w4StiYkZIE=;
	b=Wj47JHssRPDvuQyNwknuWrxrYxrw0dE/H514bNkeOt3SZklQwLpCK227NQ2PqGnD+Kaa
	 2kt7P3SmcLaRdvI6dUgkU8LazvUIQ0y1XHrHm6vjlSvxXxIAi9V+pfGKBTZDyUnSCRKjv
	 TqQm3LRdiLQhXaDhGJTHkzJGsAImKxrdXd3nOgd8itjv+UKJxWxVPNbTfdlckYpyxlKks
	 goT4wT8+qgYIllLuMEBlsp+xr43k6YGJzCI8y59PA+BsC5d7VqeNxKXnZUbda4upJ6KLW
	 oJrC4wJw2TYpjUf4D7LgvsbG0fr3OW1OqGADJDy7xPU1p6vH9ljdTGol6LkaIiDOfbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bcee6CS5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C5AB606A331
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 08:27:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bcee6CS5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0A701F01570;
	Wed, 16 Dec 2026 08:27:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797409655;
	bh=xKNnmVXiVoBCZ++yeKn4H6m9qo7RP2qn3w4StiYkZIE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Bcee6CS5RWi8rUxxqhTKKJ4BiTJrIQdoE8e3Iy7E4L3GZTNzGem0OEZ/UAL+Mn4zC
	 /aP2O4TcZqi3K57qZpvAjvU3OiXhyj/NCcnmu9pgsOW1lBfZeWFIQRMoXisd/2VclN
	 kRWB0/W4zF+M8MQhh7vlbv8YsHQBMNdYZdm2IKrpR80MArRw+sE/pziDebTqvPc1WD
	 X5zfEy4xSsweOjp9OmnkCJmJn3koVK/Ixq/z+aNJFLevm0gNCmYw2c9hH3lGPXigmd
	 /7w4vZC88/a+Ozc879dDm2ky1C0veot9Zrcq6ZqaZBh2YJa113tIFSknZOsJ1Ut95A
	 tqsq6kDtghjAg==
From: "Jiri Slaby (SUSE)" <jirislaby@kernel.org>
To: gregkh@linuxfoundation.org
Cc: linux-serial@vger.kernel.org,
	"Jiri Slaby (SUSE)" <jirislaby@kernel.org>
Subject: [PATCH 07/19] tty: tty_buffer: use guard()s
Date: Wed, 16 Dec 2026 09:27:09 +0100
Message-ID: <fad057b258c6a980d0999b630d8b456b0c7b4121.1797409533.git.jirislaby@kernel.org>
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

Convert the explicit lock/unlock pairs of buf->lock and port->lock to
guard() and scoped_guard().

In flush_to_ldisc(), this lets the function return directly from the
loop instead of breaking out of it only to unlock the mutex.

The locked regions are unchanged. In tty_buffer_flush() and
flush_to_ldisc(), the unlock was the last statement anyway. And
tty_insert_flip_string_and_push_buffer() still queues the work only
after port->lock is released.

Assisted-by: LLM
Signed-off-by: Jiri Slaby (SUSE) <jirislaby@kernel.org>
---
 drivers/tty/tty_buffer.c | 25 ++++++++++---------------
 1 file changed, 10 insertions(+), 15 deletions(-)

diff --git a/drivers/tty/tty_buffer.c b/drivers/tty/tty_buffer.c
index 96be90db53b7..8af46f38fa5e 100644
--- a/drivers/tty/tty_buffer.c
+++ b/drivers/tty/tty_buffer.c
@@ -233,7 +233,7 @@ void tty_buffer_flush(struct tty_struct *tty, struct tty_ldisc *ld)
 
 	atomic_inc(&buf->priority);
 
-	mutex_lock(&buf->lock);
+	guard(mutex)(&buf->lock);
 	/* paired w/ release in __tty_buffer_request_room; ensures there are
 	 * no pending memory accesses to the freed buffer
 	 */
@@ -248,7 +248,6 @@ void tty_buffer_flush(struct tty_struct *tty, struct tty_ldisc *ld)
 		ld->ops->flush_buffer(tty);
 
 	atomic_dec(&buf->priority);
-	mutex_unlock(&buf->lock);
 }
 
 /**
@@ -471,7 +470,7 @@ static void flush_to_ldisc(struct work_struct *work)
 	struct tty_port *port = container_of(work, struct tty_port, buf.work);
 	struct tty_bufhead *buf = &port->buf;
 
-	mutex_lock(&buf->lock);
+	guard(mutex)(&buf->lock);
 
 	while (1) {
 		struct tty_buffer *head = buf->head;
@@ -480,7 +479,7 @@ static void flush_to_ldisc(struct work_struct *work)
 
 		/* Ldisc or user is trying to gain exclusive access */
 		if (atomic_read(&buf->priority))
-			break;
+			return;
 
 		/* paired w/ release in __tty_buffer_request_room();
 		 * ensures commit value read is not stale if the head
@@ -493,7 +492,7 @@ static void flush_to_ldisc(struct work_struct *work)
 		count = smp_load_acquire(&head->commit) - head->read;
 		if (!count) {
 			if (next == NULL)
-				break;
+				return;
 			buf->head = next;
 			tty_buffer_free(port, head);
 			continue;
@@ -504,13 +503,10 @@ static void flush_to_ldisc(struct work_struct *work)
 		if (rcvd < count)
 			lookahead_bufs(port, head);
 		if (!rcvd)
-			break;
+			return;
 
 		cond_resched();
 	}
-
-	mutex_unlock(&buf->lock);
-
 }
 
 static inline void tty_flip_buffer_commit(struct tty_buffer *tail)
@@ -559,13 +555,12 @@ int tty_insert_flip_string_and_push_buffer(struct tty_port *port,
 					   const u8 *chars, size_t size)
 {
 	struct tty_bufhead *buf = &port->buf;
-	unsigned long flags;
 
-	spin_lock_irqsave(&port->lock, flags);
-	size = tty_insert_flip_string(port, chars, size);
-	if (size)
-		tty_flip_buffer_commit(buf->tail);
-	spin_unlock_irqrestore(&port->lock, flags);
+	scoped_guard(spinlock_irqsave, &port->lock) {
+		size = tty_insert_flip_string(port, chars, size);
+		if (size)
+			tty_flip_buffer_commit(buf->tail);
+	}
 
 	tty_buffer_queue_work(buf);
 
-- 
2.56.1

