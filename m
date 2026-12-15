Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321660;
	b=lV1SKuD1ueZeIhlq/REo+SpJxc8sHittNe9ykuvvNEr/VseRH2T1pcYYfq6Q+LSRZy3S
	 fUJSO8VAcYcG8sDamiKnzIdzt+O6sTAWOu5QsQr79k4F4VESVl3ad12S4YomFnJoK/R2k
	 TWpL7RGbgi8VxhUO0/cw58eZ5SLhFzu3F/6G7VwSPjI/ng0aaEFWYZk4L+OSKX9ZGxQr/
	 yFtbef55Tme8LdE9HJRNcmB7r8yXOOmGh6+ZZtHPhdFA2Fin37rGwr2ZHo0ruSXa1sp91
	 vqWGbIxouwcX/aUL1DnHftvIdwDxyrdPOTDxb77DLolWvb7e8gqW+KgisnTMOhJ0t3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=KjWWDADzXYyvwEqlFK3Tdum+PkmDQ9Ig6SDqP9RZQwE=;
	b=vHG5tN0cov6gux7OXVPEYTUKeia0hfVNf3PKsi+LBwntjVSX8+glN2BlsRCu0zfCNudR
	 YIRDzKl9VDUvzj5sHVES5nAxhwSMMOAfZpGQ2//U/lMzphihtQX5KDemRk37ST41l1omF
	 4d+ZmSrP5WQGOepwP/H/xSgZf+TdeIJj491pXBAyVr8cJwbdnlU5pP4TJfJP1NejgrwDr
	 NMUx97PQ1ICfvj3zrz68HW30GOm2mwBArL9wAQagDgr3ULX6NewEeo0ODMboLMOV8Rfx6
	 rnVaG2IticwGnUrcva/1zIlZM/0JTFV1VpQdJIRGbD9YaSbEw0wtAIE8oaWtTFV/jPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AmegG1u9;
	arc=none smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C08CA60A382E
	for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 08:00:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C08CA60A382E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AmegG1u9
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-716c0217635so473402eaf.0
        for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 00:00:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797321659; x=1797926459; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KjWWDADzXYyvwEqlFK3Tdum+PkmDQ9Ig6SDqP9RZQwE=;
        b=AmegG1u9qgf3h4M4dgxRrn+dJEm2KmjEUIhjPYinLgoSU3JcA4hdCet8bQkpcMN9Qk
         omYe6KfauqUt/rWBHFo4PtH+5EldKuhRafw0x9AEDzLsMWizCUByXoGJZD0Y2P6UlNNb
         zIM5xNagsiwk1QGYtkNkuB0ZiCSvM/DoJskKPV4gM9fx2VMjk9F5LhKutO3GoKvjjxNy
         VSm0Gr9ybvp3Bcm7ghX5O8Qee0+d2V7MIGJ0ts4K/5KEiYNgTptTxbA4HFfUirx9QVsC
         fuvnmNTWfXjvYVcLnMIX6ZCKWRKcK7IT599A5La+WXBmouT+SZWVOosk4FTMvx7L2Dq0
         9mAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797321659; x=1797926459;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KjWWDADzXYyvwEqlFK3Tdum+PkmDQ9Ig6SDqP9RZQwE=;
        b=WJR26JjCiOW9Bv6i22jUQ/mVj21tRsslf3YfMqa2ogP/KZDR1jhw0aUWNbDt+7imG/
         c7hE/XjTtW7LOJvH+Uh9n1fwkhWKgkarmrU+l4z0hS9vfJkLGkjjouWwgfywN77PkK5O
         qUqd+Nt0CU6vEZxxhJkcQ9mgm0IkR6Ob5HbyIS36q+fr1uVGj5ESD5T64ndmXyrH4y2l
         2CUiCQ/CHj9BfM5puFrkvqhWwTF0AMhv12s46Oe6t6QiRQicYeXv7NWuWhlPEjvdnhZO
         WPwBhEhethtJzItpS+AOabgDY7Xd9GkruHjNKb0f3JXPwBGspNmmoXAD/tLYQrjsHoSd
         /vLQ==
X-Gm-Message-State: APuU4Z8S7QoOWGxDiXMTs5ct9vv58c+rzj+pkpfTnWEV9qP0aHRCHK1E
	xywfjBK5WBtw1F56DRFQ/3gPpzfUUIV+1u/LBcMTVPAMFWu9lDnw3mdS
X-Gm-Gg: AZFdTZfPy1zzbxtscic+NEXRudp8BdJwXYnT6dBP5rzTU/HbLd8B0TOQEV9lEEQNnbE
	LfMav85cBHOUknRW1zmBSYE1YkRzp6MVHgSf7+kzlq9ylGmyjblydE/MtmHga01exh3EHjt8mYX
	nb1BH7wK/uNV5mY6ivl/cPRdjPD1CRqD9bczS8xJL+JQq13NRES6JvqRFrZ4AaWxchm441IMKPv
	+NHY2j3tFIiaQxpx4bQFtfVdSvkbfdNU7ftW826IcsDvx65/26TZATve+3q6D88fF4o6wzE79dC
	ckcwYaUOP31fH4wBPfZeUFNK1lO2Z++IHPgboGEIn/jc0WPgXIovTG18AtkSspweX4+njzF2RXP
	L5qCOsrCn/QU6u2xapWrwt41CjC4lgiPBjSWwmC3ePTE5N0dZOx3MKjHjIatGmNMVsP9vn/aNAI
	SL96Ue0RVt9t0pH0XmOZ5GQ/ELFavOw1Cfy85EEXR0sQja4zAa8TtOS1He503jXlVSxReauBsfE
	yuQ2LcxUp4xk2f20nu6/fqoDS751Yig6kM5WDCGFfbiQM6wXqeWetpOAzcV+0IqnEytqocTALsz
	g5OmYfywoG2ux/s/mfsZ0z6oaqhF6swtYniiFclV3DKRxsU5wqSdPk91Vw1spNifRRKGhZebbQS
	BYacEY5qNYgo0g+hFNUuuPkwilxd/9yICUOkUdQaZApSqtpV8usaCfbcuB6dsmpe6ZbfuD8BZzv
	cdX1VLbZMromedKcolIw94PBzfHedjvuS94k80zKnlQNvzU4y2esTrghUmAOP46JpcdXgLeP+dR
	iZxHC6KjBx1Q+6gFSK5ymaaow==
X-Received: by 2002:a05:6820:80c4:b0:716:f261:d8c0 with SMTP id 006d021491bc7-71db0b95733mr1023960eaf.2.1797321658721;
        Tue, 15 Dec 2026 00:00:58 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71dfa2d0271sm1076671eaf.9.2026.12.15.00.00.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:00:58 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 01:00:38 -0700
Subject: [PATCH 13/16] serial: 8250: ignore stale RS-485 timer expiries
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261215-submit-serial-8250-fixes-v1-v1-13-3bdc9adf25a1@gmail.com>
References: <20261215-submit-serial-8250-fixes-v1-v1-0-3bdc9adf25a1@gmail.com>
In-Reply-To: <20261215-submit-serial-8250-fixes-v1-v1-0-3bdc9adf25a1@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, 
 "Matwey V. Kornilov" <matwey@sai.msu.ru>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
 Tony Lindgren <tony@atomide.com>, 
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>
X-Mailer: b4 0.17-dev

A delayed RS-485 timer callback can start transmission or switch back
to receive before the programmed delay expires. While the callback
waits for the port lock, another transmission can rearm the same
timer. Comparing the timer pointer alone then accepts the old expiry.

Check under the port lock that the timer is still active and has not
been queued again. Clear the active pointer before acting on the
expiry. The TXEN workaround can call __stop_tx() synchronously from
__start_tx() and arm the stop timer. Clearing the pointer afterwards
would discard that new timer.

Fixes: e490c9144cfa ("tty: Add software emulated RS485 support for 8250")
Cc: "Matwey V. Kornilov" <matwey@sai.msu.ru>
Cc: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: Tony Lindgren <tony@atomide.com>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_port.c | 30 ++++++++++++++++--------------
 1 file changed, 16 insertions(+), 14 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 326554739ef1..0cbeb417acb6 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -1325,6 +1325,19 @@ void serial8250_em485_stop_tx(struct uart_8250_port *p, bool toggle_ier)
 }
 EXPORT_SYMBOL_GPL(serial8250_em485_stop_tx);
 
+static bool serial8250_em485_consume_timer(struct uart_8250_em485 *em485,
+					   struct hrtimer *timer)
+{
+	lockdep_assert_held_once(&em485->port->port.lock);
+
+	/* The same timer may have been rearmed while we waited for the lock. */
+	if (em485->active_timer != timer || hrtimer_is_queued(timer))
+		return false;
+
+	em485->active_timer = NULL;
+	return true;
+}
+
 static enum hrtimer_restart serial8250_em485_handle_stop_tx(struct hrtimer *t)
 {
 	struct uart_8250_em485 *em485 = container_of(t, struct uart_8250_em485,
@@ -1334,9 +1347,8 @@ static enum hrtimer_restart serial8250_em485_handle_stop_tx(struct hrtimer *t)
 	guard(serial8250_rpm)(p);
 	guard(uart_port_lock_irqsave)(&p->port);
 
-	if (em485->active_timer == &em485->stop_tx_timer) {
+	if (serial8250_em485_consume_timer(em485, t)) {
 		p->rs485_stop_tx(p, true);
-		em485->active_timer = NULL;
 		em485->tx_stopped = true;
 	}
 
@@ -1482,15 +1494,6 @@ static bool start_tx_rs485(struct uart_port *port)
 	struct uart_8250_port *up = up_to_u8250p(port);
 	struct uart_8250_em485 *em485 = up->em485;
 
-	/*
-	 * While serial8250_em485_handle_stop_tx() is a noop if
-	 * em485->active_timer != &em485->stop_tx_timer, it might happen that
-	 * the timer is still armed and triggers only after the current bunch of
-	 * chars is send and em485->active_timer == &em485->stop_tx_timer again.
-	 * So cancel the timer. There is still a theoretical race condition if
-	 * the timer is already running and only comes around to check for
-	 * em485->active_timer when &em485->stop_tx_timer is armed again.
-	 */
 	if (em485->active_timer == &em485->stop_tx_timer)
 		hrtimer_try_to_cancel(&em485->stop_tx_timer);
 
@@ -1520,10 +1523,9 @@ static enum hrtimer_restart serial8250_em485_handle_start_tx(struct hrtimer *t)
 
 	guard(uart_port_lock_irqsave)(&p->port);
 
-	if (em485->active_timer == &em485->start_tx_timer) {
+	/* The TXEN workaround can call __stop_tx() from __start_tx(). */
+	if (serial8250_em485_consume_timer(em485, t))
 		__start_tx(&p->port);
-		em485->active_timer = NULL;
-	}
 
 	return HRTIMER_NORESTART;
 }

-- 
2.53.0

