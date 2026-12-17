Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533489;
	b=tiNrmeUV6Wdoqh7r1Ab9KnXBmg33YL9qr6xfFVL0ZaGHOb56u1Tjyo0TKXiKiCHQe4kS
	 YHyT1G7PCbj78geOkEr/oD7rv8wve4v5T1WfU1Zm36DbOG8pZafC2DBsB4v4dndv5PPKn
	 hUsmlcVaR/nOiVQsnWnRtoly/H7rjFPojVQmvEQZd5FYQsa7dp2qitMzNw7FlerfF15jo
	 o418+HvYt/5Tm1Huv+g0njV/QDB7S1vFz1Q027J/GD+2vjDv4w6m+ZbWwP2APE6r1fevH
	 7FsBcBwkH1LF1ehiY7J9HvNF5rgGPhockYpxmDxfhsUz9OwmXV4U1O3TLTxhtKgqAcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533489;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=6RC/Gb5DdJhk/pPFfaZ6GW4UbkyIp1zov3zFL4WwgU4=;
	b=5BDSJmjLZKNLrCZ6qCVQD4BchRVkjU0jueHlbegZboVe8odRG+mvWCqbX5Ktr+H4jVha
	 u7hW3RHCEhsGy3zlivPx3dt/YOhH1PZxoas5odN+WZLnpXedTe7/jQ9et5aa3pFvaUzZK
	 cBGbqhCzQcMTeMHZ2v7gSaFEdFGkOsMoNBA4FfhsppIu9TgHOcQV2ZBQk38F58YBJ6afX
	 0b1/0ui21w9JlUVJkFpZJot6yc3vzKzdbpiQoUTiq/sEXYM5zCcqXU8ibSKBYzpS0Qsnq
	 F8ugUJACB9mhFyN2glFWwDb9PIWBb7kM2tetCv0bsL/XGTp1FpYCslwV9SV8aw3qyhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ke2/9G2m";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38C1F6070108;
	Thu, 17 Dec 2026 18:51:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ke2/9G2m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C16971F000DE;
	Thu, 17 Dec 2026 18:51:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797533489;
	bh=6RC/Gb5DdJhk/pPFfaZ6GW4UbkyIp1zov3zFL4WwgU4=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=ke2/9G2m5PxVUUVtawnHEy9hL5/nejQQNDedelb12OuYpXc+x7tdOy3btwzAXHuvf
	 IVoAx5fphNgexeNKD+EpiYs/4k0wjYZL5c8nRzfCCeKm6pUPgDetXQS09ixQG5eZEs
	 UJWRi2l+013ewyBZopDPApFmq0RPLU1xBmminYocCCV5oxekVTX4orHwuycXcG76O+
	 +9BC9EWXYKdOb1THy+wQgEEadZX0RKNbEprkJY2/iXZCgeubpWznWREdsbQBKXDL0u
	 vGBGJHtfL+6p9ifTDo7fEsLrdlm2wFW+cPy1DYGlbhQvKh8gDRxqHQE+NRvZh8eGsM
	 7HcvkfcfdkeWA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org
Subject: [PATCH v2 2/2] serial: 8250: Annotate hash_mutex helpers with __must_hold()
Date: Thu, 17 Dec 2026 18:50:59 +0000
Message-ID: <20261217185111.3570567-3-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
In-Reply-To: <20261217185111.3570567-1-lee@kernel.org>
References: <20261217185111.3570567-1-lee@kernel.org>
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

serial_do_unlink() and serial_get_or_create_irq_info() both assert that
hash_mutex is held at runtime via lockdep_assert_held(), but lack the
compile-time __must_hold(&hash_mutex) context-analysis annotation.

Annotate both helpers with __must_hold(&hash_mutex) so static context
analysis verifies callers hold hash_mutex.

Suggested-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - New follow-up patch adding __must_hold(&hash_mutex) annotations as
   suggested by Greg Kroah-Hartman

 drivers/tty/serial/8250/8250_core.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/tty/serial/8250/8250_core.c b/drivers/tty/serial/8250/8250_core.c
index ff6a28f612e1..9fc02de97b63 100644
--- a/drivers/tty/serial/8250/8250_core.c
+++ b/drivers/tty/serial/8250/8250_core.c
@@ -108,6 +108,7 @@ static irqreturn_t serial8250_interrupt(int irq, void *dev_id)
  * no more IRQs will be seen.
  */
 static void serial_do_unlink(struct irq_info *i, struct uart_8250_port *up)
+	__must_hold(&hash_mutex)
 {
 	lockdep_assert_held(&hash_mutex);
 
@@ -136,6 +137,7 @@ static void serial_do_unlink(struct irq_info *i, struct uart_8250_port *up)
  * - allocate a new one, add it to the hashtable and return it.
  */
 static struct irq_info *serial_get_or_create_irq_info(const struct uart_8250_port *up)
+	__must_hold(&hash_mutex)
 {
 	struct irq_info *i;
 
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

