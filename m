Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797388022;
	b=0C+O7CVIUzXpEuMeHaDBROjFLSyqOeiuw0JkxL8xPohtbvz/O15utE9grsXXPc43gatu
	 pHmF05HvhkG69Hbsp/2nKEipJr7nhY80ln+hiSRZA7x3b3bRnNKaRN+oDybjWi3N7djsJ
	 Sq2Qjs4CoXG+6rlJmYSjVOFIF0JcW3BwzvuHZdD/Royuo8J6zIx/jK7TcKSx1Vm+LQeFc
	 Uf3q1Tjc9ZW/XDLR6zOUpeI3VZ4LAXyMlsr2hznOV+kHYxdtTU0kjd8gaVB/FmRsq3USh
	 joeflJQlSPoG1HGs4LHu/6b5c+YR9Ha3sBXI96GedxYPfJAoMusZCXoCgQ741ozHXnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388022;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=KjWWDADzXYyvwEqlFK3Tdum+PkmDQ9Ig6SDqP9RZQwE=;
	b=3WKQ4omNvSA275XX6oJc1zjEzLv3fqVIZTA/TgG9SZidR5VfodssU9qGAOBH6Mwnr6WR
	 cayLhIo+OI2o4s8PegaSUtk2lScUnY3DGS21TFXPp4VvzO1xesfeKjtWNzwhhNpX9m8eb
	 n/FzUQFyLj5zgzbkTHsn7c4UPDjOxf+HZMlCX/5ZwtggFOTo4Ess3UPPX8WWRoVubX+Na
	 9m9J5BTcafTC/8H09lsmHYCWeel3NP1uLs5l7hnR+tBXLjkfTMFPfLjhpXCqQn2010izR
	 RIsZB/RSVtlZ9thV+NeSUgdCpoPdaQEBFL8n71F8e2Rl4bj9F2A32N+6zlsRpNpL+ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yV3jQEpn;
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83EBA60A2614
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 02:27:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83EBA60A2614
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yV3jQEpn
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-8654b652497so904989a34.0
        for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 18:27:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797388020; x=1797992820; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KjWWDADzXYyvwEqlFK3Tdum+PkmDQ9Ig6SDqP9RZQwE=;
        b=yV3jQEpn4iH95uWmChsH80pl5w/Wi6oFIZBbRN/JURn1RCI3wIyIyzLrEcz471FUtw
         xnsbC3Q7lfu//n+bK+sKW554QaN7+VMImvWKWKVsPAftw1b/ocB75MMH4TYy5/jF70TF
         LgcN4JsvoloIXsNMRSQSv7ub4YyK7vPUUzr0Cc1aFLLOijXfsiOIU+WtLgoqWYtjvDkl
         um6QpI09b70zInOurNQOAoZFA9B87XyA7UdVPalwOOQDbHS43P4j84EC2Vks3M/b2zj9
         Ar8QI57ypTRi48C1cgc3BH1iD+yfgm1L0JfJ2qJZxR7IQlQDrEW9ABfTnir97oko2h/R
         Cg9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797388020; x=1797992820;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KjWWDADzXYyvwEqlFK3Tdum+PkmDQ9Ig6SDqP9RZQwE=;
        b=D46iWLrPV7bqTNFHghHnyIzK/0DqAHCfcA0BxhQMeZ7imgjxSRbBPbwXSSotUV//UV
         4vBF/1kd6WU7UlxIxnv+u6vheDDlrnhJ8R74u/xB4Sn04g57f/yssGg639G6AqKCjq8d
         2FKUJdzSBX8+JG1P+3YZIBDrA4tIpGvrp2SbQ/83uKiThfrNjxAlapdU2WmF4pqtGZyV
         qA0Oblz9w++Kv0/Udm2Qv1n1hDuEehgp1axLL5hl94iljZXgY4t53qMZz6UG17uqAsn/
         O9UROu0vR0hu+QC9Qbno7CCKK5by45A/4wYhN9+kI8AEe3ys0PO8piLR8A6gHuUaIp5x
         cJYw==
X-Gm-Message-State: AB4q+uGsSrgmZ1oLTGml8MEDTj3M+v77+s3yoKfqzs/xf6qEx0DJeAV1
	COv1yMR+k0Ba4WEH0e4tQ/cWiHTGZMgGTKsRwewddy1PaRC0A8R42vRI
X-Gm-Gg: AZFdTZfkdar5NBBIQmu0mL8ReZr/XhWUFjgzGYBUP1REhafGfkr5Qgjv242rseEUXHJ
	VE0+5t7bnGms0IsZvHKSHQ4cYE56pZxSdze+ecVyj1p/1rNL6mo2vMuwNm1sKEqkEVTjDg8O6lQ
	dF1XIJzl+MGyk38loluNJygrdn2F157GWrI/Qplqtq8i2jLHU9u4RqsGk3sWk8uyz9cc2Hy9GOg
	Kx3Z+2Ew5JNfjFyCrXBx5eL/DSSgUnOA/DXzJNgJoS9eMN0OnCI/o5X2XOhry1QPBrMhUFo40aF
	9hNxIhVbLPXAvMSlVndJ87YUVti6dwWhDyQ8odZPni/0hqFm1oFJwCpvWRKYorhJUloExwEuJGt
	ZyHZQiKj8xqh/cd8sV9JWNqy3FazV0IkhEpK2c/TzrYlZyJYn+B2+LdE5yFH7G9syK8MBWsq+NR
	ujnpThfhlNw7wkasG3ztpQi4Z3tHcmpzdtRJ0mrH2WKPEUjZMJYR5BRO4VBWYJLNLMakEQIPrXt
	85YuMuBH/RtaNv3l+3T0bLwzA3OpYwjBetK2tZj9o5UlVGXRoTD9H5NT2BGmqvRlUIHh0/pwnTN
	fIjmRdcy6udE8PMMT94KTVDy5Cyr3rgJrEpD9/6ew5UuM4NxOB1LhiMOp2RnC7/I0mW/IDQqcoc
	l2LnCF1oo3Dnve2anDuBshRDEU4oUfkxLRMyCpz90rcKPj7aCt8DgSI3jPGhwvA0WQTA1efTze6
	Eh8wud9TlfwuWFZET0WLpZ3WOvisrqGFuxjUwLeuRGiFrAjAhMzGT1DjrWkoLlwO0Tonyyh0P6n
	Yc=
X-Received: by 2002:a05:6830:6685:b0:866:1c15:a463 with SMTP id 46e09a7af769-8661c15a5a7mr712933a34.17.1797388020507;
        Tue, 15 Dec 2026 18:27:00 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8659617c483sm3885920a34.10.2026.12.15.18.26.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 18:27:00 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 19:26:50 -0700
Subject: [PATCH v2 13/16] serial: 8250: ignore stale RS-485 timer expiries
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
Message-Id: <20261215-submit-serial-8250-fixes-v1-v2-13-db317bdfd2f9@gmail.com>
References: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
In-Reply-To: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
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

