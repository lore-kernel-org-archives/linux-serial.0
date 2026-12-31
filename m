Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798710735;
	b=OCJYWtXji6Jc+bcLovWtl/4RlU7CoD3qnV9xRAdaxhox4rD/ItlOwisuCkQnIkg2mEWy
	 x6+W4dSdbsLlMhLYH0urRlHg76tPB8BUQHM00I46hx5RcSwWoBXVUEShIzzIMkqjNHYy1
	 QLQnbk3ZumBxJmHd1eEO52ifUKOl3QOVlgAhPpz4i2JRiqtvbBSUfhbSPCCdColK6qDRA
	 X1smbq9qOxaIfLHezgWnVqfvcizOC13o4AVIxQHXm5PWv1peX594YXINEGZJ0/NCTKNEK
	 RtUma0HRuL4A6Lq1FGfACrQvYknszAVMhIHVW+XnD80wTXzjGdm//vxzzkkiTPAno3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798710735;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=6ea8deJtp8IZeT0tYXgTKO8/WtBcK20AWNIbgwWDphg=;
	b=u3rNtP+Epq6kS3u90CRsMwOZWhYsYeugmfZ4l+DyLn2+c1RZ7C0Sm0nqUz/nMjTDn8p9
	 i8zoT+S1WfLa8bnbjbSpSN22URbFdP34JQLeOOazqqPFRl3QnXmN1xJ1sjJ0Iiemvcaal
	 qHfQXRR3wUfpRI76la/ra+5wEGBbXU/QjDJFJGGardUacqq8NIzjwpEDTjLWGl2Rg1t61
	 O9LiZzIZGSDQSS/7zBs+1Odgyi846cy5Atu9j98efZKuN/e3GlkLA7PE8X5L/V6YC+YbL
	 UE6HsCST/44NgJu55F2Hf4IPQStu+E6IpTDT8C4wuyMS7ktKNR11MZDWj8HNFFroqng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=nVM5l5M1;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43529606A685;
	Thu, 31 Dec 2026 09:52:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43529606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=nVM5l5M1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=6e
	a8deJtp8IZeT0tYXgTKO8/WtBcK20AWNIbgwWDphg=; b=nVM5l5M17ZLKUmO2fp
	qDYCL9mT3PHo4RuqDmO6kUIKPtlmnY57SB4TQ+vN1iOClZmHsJg3eg6U/LEAQRxy
	DX9L7ZqYyJz1Xy8+vb/yQDhq384iTIR7t/zvOmem7N0YiMMxZhDiydZeoPVxrTGw
	k+//XCdkzD6ArYDYVpXNoeA50=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wDnf8y6JTZrNW2LRg--.53991S2;
	Thu, 31 Dec 2026 17:51:54 +0800 (CST)
From: Junlin Li <junlin_0118@163.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] serial: 8250: hold hash_mutex across IRQ chain link and unlink
Date: Thu, 31 Dec 2026 17:51:53 +0800
Message-ID: <20261231095153.2933343-1-junlin_0118@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:_____wDnf8y6JTZrNW2LRg--.53991S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxCr13urW5tw4fKr1UKryDJrb_yoW5uF1kpF
	45KFZ0yrWjqa1vgws7Cw4UZF4fXa1fCFyqkFn7Kay3JFs0vr4FgF1fC34YyFsYyrWkJF1U
	tr40qFnYka1UJ3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jAl19UUUUU=
X-CM-SenderInfo: xmxqzx1qbqiiqy6rljoofrz/xtbC+Brfc2s2JbqLSwAA3M

serial_link_irq_chain() acquires hash_mutex only inside
serial_get_or_create_irq_info(), releases it, and then manipulates
i->head, calls request_irq(), and on failure invokes serial_do_unlink()
without holding hash_mutex. In addition, serial_do_unlink() checks
i->head == NULL after releasing i->lock before calling hlist_del() and
kfree(i).

When two ports share an IRQ and one fails request_irq() while another
links or unlinks concurrently, serial_do_unlink() can corrupt irq_lists
via an unlocked hlist_del() and free struct irq_info while the peer
still holds a raw pointer to it, leading to a use-after-free. A peer can
also observe i->head != NULL and return 0 without registering an IRQ
handler before the first port fails request_irq() and unlinks.

Hold hash_mutex across all of serial_link_irq_chain(), assert that it is
held in serial_get_or_create_irq_info() and serial_do_unlink(), and
capture whether the list became empty while holding i->lock before
unlinking and freeing i. serial_unlink_irq_chain() already holds
hash_mutex across free_irq() and serial_do_unlink().

Found by LLM-assisted static analysis.
Compile-tested only on x86_64; not tested on real hardware.

Fixes: 25db8ad5c567 ("serial, 8250: remove NR_IRQ usage")
Cc: stable@vger.kernel.org
Signed-off-by: Junlin Li <junlin_0118@163.com>
---
 drivers/tty/serial/8250/8250_core.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/8250/8250_core.c
index 4231984..6ffa6ed 100644
--- a/drivers/tty/serial/8250/8250_core.c
+++ b/drivers/tty/serial/8250/8250_core.c
@@ -51,7 +51,7 @@ struct irq_info {
 
 #define IRQ_HASH_BITS		5	/* Can be adjusted later */
 static DEFINE_HASHTABLE(irq_lists, IRQ_HASH_BITS);
-static DEFINE_MUTEX(hash_mutex);	/* Used to walk the hash */
+static DEFINE_MUTEX(hash_mutex);	/* Protects hash and IRQ chain link/unlink */
 
 static bool skip_txen_test;
 module_param(skip_txen_test, bool, 0644);
@@ -108,6 +108,10 @@ static irqreturn_t serial8250_interrupt(int irq, void *dev_id)
  */
 static void serial_do_unlink(struct irq_info *i, struct uart_8250_port *up)
 {
+	bool empty = false;
+
+	lockdep_assert_held(&hash_mutex);
+
 	spin_lock_irq(&i->lock);
 
 	if (!list_empty(i->head)) {
@@ -117,10 +121,11 @@ static void serial_do_unlink(struct irq_info *i, struct uart_8250_port *up)
 	} else {
 		BUG_ON(i->head != &up->list);
 		i->head = NULL;
+		empty = true;
 	}
 	spin_unlock_irq(&i->lock);
 	/* List empty so throw away the hash node */
-	if (i->head == NULL) {
+	if (empty) {
 		hlist_del(&i->node);
 		kfree(i);
 	}
@@ -135,7 +140,7 @@ static struct irq_info *serial_get_or_create_irq_info(const struct uart_8250_por
 {
 	struct irq_info *i;
 
-	guard(mutex)(&hash_mutex);
+	lockdep_assert_held(&hash_mutex);
 
 	hash_for_each_possible(irq_lists, i, node, up->port.irq)
 		if (i->irq == up->port.irq)
@@ -157,6 +162,8 @@ static int serial_link_irq_chain(struct uart_8250_port *up)
 	struct irq_info *i;
 	int ret;
 
+	guard(mutex)(&hash_mutex);
+
 	i = serial_get_or_create_irq_info(up);
 	if (IS_ERR(i))
 		return PTR_ERR(i);

base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.43.0

