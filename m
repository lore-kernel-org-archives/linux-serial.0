Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662794;
	b=yjiTO+RdJC8SX9s95ctQHD/ahB5v2Ap3PPRY/US4lInr0t/wzRfRdcqZShyecGlXUxls
	 KZW5+BQn7t30IUJWUQVmDfBvTp4VDB5NvB05bPnfQ62UEVi5ipo/PlJoDb4qc2xMJHgJY
	 QicoVxul4UVjsBclLdeRNtSGCq6q092i98ozMLGlpZPJo6BOVCurBSS98kHIflUyXSw8d
	 KP5zYjpF3WNP5hG9o0Wbnv7Fb3fQ8UpAOoTlEWqAwXNJWZEbzDf22pmgwVGODAKf8mmF1
	 mv+lijSG9qRB1t7M+5edes3bI1v9BDQBshlJpIMW1/kixvgaEh7XnhgfgQb7zXtbsYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662794;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=w+RgwUyGOT2eXpScT58u/ifZURn2bqHLJZ+uNL0LolU=;
	b=1UY8ANfO4C/NhKlC0on0S8Zwhe+jKKj9AmWai+0x61y0HOWZ/O6TUpQ1TuIn8GJEixkZ
	 e7+CM29hH8CSX9DEyYMJLWuDMJuYFfAwvjpUStxzZVBThI8SSl5rwAkunXhGakuFuOmkM
	 q2qtatmWCcoTwzSzwPL+zTL9LJ6Ff1NmFZ8zZ7or3MuAEeyZ7pEyI1YKQljhXcgMJbM/8
	 r7E6qLnAAkqrdgBXPE1s4KnPDfiOp/pDOULtzkmfvACpEI3UMoBRfB7L6KSlsNpVTXG/j
	 +5Nk70JVSTHi25+qc8QedlD31EJmOKW21ExKGVoFNR0VFo85gMGTLHnuisF2kJ88AAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l1cgcbP9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56A7D606A338;
	Mon,  7 Dec 2026 16:59:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l1cgcbP9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 858511F0093B;
	Mon,  7 Dec 2026 16:59:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796662793;
	bh=w+RgwUyGOT2eXpScT58u/ifZURn2bqHLJZ+uNL0LolU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=l1cgcbP9v9ntA6otNc8Y/RvQc4aEjUSmILxiWudT7s2H85J+HsozhaTIIYMq+Q/GQ
	 dbN6+b8CJ7pVX8Cd7eAOB8LkR414A/EzaJI8lT4Yqlgu5R6vsWsT+3su9tTjGQtC5K
	 9Oy1lxdZ7q3U4rwgdsOMFJJ5g+xAed30uChg47rjxUoU8e6fbfUgkT5gCpxTpl0BWp
	 914iv8uHqdw5X0/pCsWnHnyJCRGCTaMCh0vHtxxpZGHRq4s6bgefx6/+Yer7l90qsg
	 tT7yp6micMCCMTOliliw0Bs/rYWOS1USwr6IwsV/V0q7uWCbmyxzcKlpPBm9YNtjxq
	 nw1STbJyRQMsQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Ingo Molnar <mingo@elte.hu>,
	Alan Cox <alan@redhat.com>,
	linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH 05/10] serial: 8250: Hold hash_mutex across serial_link_irq_chain()
Date: Mon,  7 Dec 2026 16:58:22 +0000
Message-ID: <20261207165913.619240-6-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261207165913.619240-1-lee@kernel.org>
References: <20261207165913.619240-1-lee@kernel.org>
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

serial_get_or_create_irq_info() releases hash_mutex before returning
struct irq_info *i to serial_link_irq_chain().  A concurrent
serial_unlink_irq_chain() can therefore unlink and kfree(i) before
serial_link_irq_chain() locks i->lock, causing a use-after-free, and
serial_do_unlink() on request_irq() failure mutates the hash table
without holding hash_mutex.

Acquire guard(mutex)(&hash_mutex) at the start of
serial_link_irq_chain() and assert it is held in
serial_get_or_create_irq_info() and serial_do_unlink().

Fixes: 25db8ad5c567 ("serial, 8250: remove NR_IRQ usage")
Closes: https://sashiko.dev/#/bug/linux-a01c121e-7710-47c2-888a-d9a510eb9341
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/tty/serial/8250/8250_core.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/8250/8250_core.c
index 42319843cb5b..a14e31d3dd75 100644
--- a/drivers/tty/serial/8250/8250_core.c
+++ b/drivers/tty/serial/8250/8250_core.c
@@ -108,6 +108,8 @@ static irqreturn_t serial8250_interrupt(int irq, void *dev_id)
  */
 static void serial_do_unlink(struct irq_info *i, struct uart_8250_port *up)
 {
+	lockdep_assert_held(&hash_mutex);
+
 	spin_lock_irq(&i->lock);
 
 	if (!list_empty(i->head)) {
@@ -135,7 +137,7 @@ static struct irq_info *serial_get_or_create_irq_info(const struct uart_8250_por
 {
 	struct irq_info *i;
 
-	guard(mutex)(&hash_mutex);
+	lockdep_assert_held(&hash_mutex);
 
 	hash_for_each_possible(irq_lists, i, node, up->port.irq)
 		if (i->irq == up->port.irq)
@@ -157,6 +159,8 @@ static int serial_link_irq_chain(struct uart_8250_port *up)
 	struct irq_info *i;
 	int ret;
 
+	guard(mutex)(&hash_mutex);
+
 	i = serial_get_or_create_irq_info(up);
 	if (IS_ERR(i))
 		return PTR_ERR(i);
-- 
2.56.1.915.g69d5ec7298-goog

