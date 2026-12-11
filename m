Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979817;
	b=j/mM9plTJZ5RNLU3bGgNArLZWeGmlFTMSIXTzTcopl7Gm5pfOcH8MpjjeIObLino04oD
	 Ezw/MQ0iHt4LLaBpMEZNEuJtDXtNhoxHhn+yAPZcVlXE2dTDftmg31pq7CPQWOrodaneK
	 D7X+CtOotQgGnrb6OpsS3xe15N7zJlxmbk6yg0YvQsWd59ZZ0Z2EIoQUkG3gjzPLve001
	 BZ3JCPV3LzgJucJOtrBzi5V1EyrD/9fKnlTwz51OHkjytzk0es1RB3JjdMFyLWghlS/Dc
	 WQZMKBm7AVmFk+X2Y/D7su8281nXJ3XajPknBxEf7gUJasI6xP9n9MUpeiQs/J4zjhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979817;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=MFWGKycl7sWGSJfZNFDpJKs2mnvQoX9uOJWfRBVB+Qo=;
	b=DzKir5QkdYdgYEto8mGymz1pI1o3l09R1aoZHfqnv5KSWxKGK5+9FcoAdzRvDYhwoyJU
	 7x5UY6XQZF1gkmDQQHPffvS1qwwKKAexQYd2r8kezTaWjA0Bbb1wdz+5qyRBY2OIHIgE8
	 d87LAZyz7qpPNlCYCzcdUX96FfwHmawZJmPbp2rUUEEgVCuqDbChEI6moh5ZZamUxc2wU
	 R/kWzs4JKSFyAY/BPg8bI+DLmkbhs0elNH23iMC9i25D3/MFTxiFjpEuAIle6aJoJ0/2U
	 eu/3JpkUAP9ZJMVplTCF90bZEEtjZa3OfYRDo041QsKhmJ2LBprshuXWp5o/b2VO51Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="UuTWOL/8";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 633DF606A696;
	Fri, 11 Dec 2026 09:03:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UuTWOL/8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEB1E1F0092B;
	Fri, 11 Dec 2026 09:03:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796979817;
	bh=MFWGKycl7sWGSJfZNFDpJKs2mnvQoX9uOJWfRBVB+Qo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UuTWOL/8KDvsLTpIIa7mllQMKui0evn7GXoMa0pVUhBv9OVUGgj4VGU+ZWUKs2SCy
	 TzYOm6/YAQyPBBoPdK/SeUeaLc6QhaUZF0WPfr19TDvUZvg067dLw+UsoIZWq2AcbV
	 NlHrOnlIV7WwgbjX7tsI4JIqXfWdwnFho0TbZd0DtAOOO+Hi5NBMOUTSptUsWaixXK
	 bW5l725kgKdGc9bjGEGwxK5eLO8J9ti6G2TXDC0Y1yfgEFPoVU9rXaah+UbekGoPd9
	 dgR1qhTgeFu6kYJduTCTzFFB7F/ZJsKknwC7/kGkUV2kuJTDjUwXWz2LqMW2JtEj9Y
	 0fNsrMeRkauyA==
From: "Jiri Slaby (SUSE)" <jirislaby@kernel.org>
To: gregkh@linuxfoundation.org
Cc: linux-serial@vger.kernel.org,
	"Jiri Slaby (SUSE)" <jirislaby@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH v3 01/11] tty: amiserial: do not start up a hung up port in set_serial_info()
Date: Fri, 11 Dec 2026 10:03:21 +0100
Message-ID: <a19f84efc5366dded7b855a0eb79feca3db8e473.1796975541.git.jirislaby@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796975541.git.jirislaby@kernel.org>
References: <cover.1796975541.git.jirislaby@kernel.org>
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

set_serial_info() calls rs_startup() if the port is not initialized.
But TIOCSSERIAL can still be in progress while the tty is being hung up:
tty_ioctl() is past the hung-up check and the thread sleeps in
copy_from_user() in tty_tiocsserial(), for example. rs_hangup() then
shuts the port down and clears port->tty, and set_serial_info() starts
it up again afterwards, although nobody has it open.

That leaves the port initialized with port->tty == NULL. With CRTSCTS
set, the next vertical blank interrupt dereferences port->tty in
check_modem_status(). And the xmit buffer and IRQ_AMIGA_VERTB are
leaked, as nothing calls rs_shutdown() anymore.

So refuse TIOCSSERIAL on a port which is not open, i.e. port->tty is
not set, by returning -EIO (similar to uart_set_info() on a gone port).
Do so right after taking the lock, before any of the port settings are
modified, so that a failed request does not change them for future
opens. port->tty is set in rs_open() and cleared in rs_close() and
rs_hangup(), all called with the tty lock held, which set_serial_info()
holds too.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Assisted-by: LLM
Signed-off-by: Jiri Slaby (SUSE) <jirislaby@kernel.org>

---

[v2] new patch
---
 drivers/tty/amiserial.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/tty/amiserial.c b/drivers/tty/amiserial.c
index 60f6060b893d..1a5827f5516f 100644
--- a/drivers/tty/amiserial.c
+++ b/drivers/tty/amiserial.c
@@ -921,6 +921,12 @@ static int set_serial_info(struct tty_struct *tty, struct serial_struct *ss)
 	unsigned int close_delay, closing_wait;
 
 	tty_lock(tty);
+	/* hung up meanwhile? */
+	if (!port->tty) {
+		tty_unlock(tty);
+		return -EIO;
+	}
+
 	change_spd = ((ss->flags ^ port->flags) & ASYNC_SPD_MASK) ||
 		ss->custom_divisor != state->custom_divisor;
 	if (ss->irq || ss->port != state->port ||
-- 
2.56.1

