Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890850;
	b=JGWi6sELrYbjCizD9xSa+AzWQymMY+gsvUL9nd+o4zb8v6UErUnVnUvIbkreb9ZgqZ0j
	 oMTsyxZVzaRzE6ddfd8oeovioVMj7Q8RHbVuqd0iymXX4GcWxutWItJUvsj6XD0PUAuGS
	 m8WyeOcpKkY0Zb0LCxSzzzN6rfbBs1KRJi8A4YC73gaT0/16u98GwOj4SPUMxFHzTfj/h
	 SzjrrvqCcI3D2Yu+Gqc0uKU/FuL7mcTiw7vJ5mNHl9Hwsk1c+wj4nOAKot3AlZwGWKwyp
	 qX/lm+/Gc7MzBnA54WFF+dTUE6m8XdP9+Zs6+5fMOvOpgCVRPgnO0oi8ZLIctY9aUfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890850;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=5hkaFSypW1r0U28pueccRe4go2A7pEXV3ajAItjlk+Q=;
	b=5TVyjiPPuaTtyBE5wBa9GVMS1mPeT5LIJjeUH8AFddOl1zgQ3sJ6/RL28lwBgqIpbxx2
	 YlOmfZt7zLluemfGfk10pAjk19ZIo6Oh4zD3MUvLn6D52Uz57tbOrgGIJeYPBsEfHps40
	 BQCCcMKMajIkNNAbpsGa0ajlZycu/Dd3LJQYD5zbvEe5S1cLa0YkvKDsRoXflNR5MEbA8
	 m/5n3SIeYdfteR6CFVmlvymm1UGoUm4WGZ8jN9a1syN67+Pw5JZdn3yf+vkEwyUlGGyrF
	 iBzEh4Lolc5KsXcNOOImINdW4fETvN/DawUJ5peDNcR0PZesnnQdxubfuUuFximHeOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CrLhmCwe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08055606A31A;
	Thu, 10 Dec 2026 08:20:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CrLhmCwe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E9E71F00936;
	Thu, 10 Dec 2026 08:20:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796890849;
	bh=5hkaFSypW1r0U28pueccRe4go2A7pEXV3ajAItjlk+Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CrLhmCwehHoCEaiYM0CbibE8LiLMl6qIf2pDyPYirOux3qj9v+X4cXVZEe/uhiVai
	 TmddOePNOmexFWAI7rS71npLlaWhznelC+W5JZowVG0wvCvPYDXbWOJTmZjt3PQh/L
	 SRFr3j/rzPEu26/+DMoVUY4p42O6ZYG12DyzaiKrIk7DQ9PLs7b5/5mR7uQTRm+fvC
	 noh/xzS4Uv66OHfGL7gxCyVtp9zgc/Mmv3E2VzSqtUETgmx8cs12kswMQWjlmiooKk
	 +goJ0pKdw7DKjgysZk2HucRdooWrjyNCU4PG37hj4v5KAZq4BLXLOeUSzG4EMTUzQT
	 6uZTiQzfZgGhw==
From: "Jiri Slaby (SUSE)" <jirislaby@kernel.org>
To: gregkh@linuxfoundation.org
Cc: linux-serial@vger.kernel.org,
	"Jiri Slaby (SUSE)" <jirislaby@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH v2 01/11] tty: amiserial: do not start up a hung up port in set_serial_info()
Date: Thu, 10 Dec 2026 09:20:34 +0100
Message-ID: <b285de77b4f3652d6a4ae51beeb9f0592c0cd66d.1796890694.git.jirislaby@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796890694.git.jirislaby@kernel.org>
References: <cover.1796890694.git.jirislaby@kernel.org>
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

So start the port up only if it is open, i.e. port->tty is set, and
return -EIO otherwise (similar to uart_set_info() on a gone port).
port->tty is set in rs_open() and cleared in rs_close() and rs_hangup(),
all called with the tty lock held, which set_serial_info() holds too.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Assisted-by: LLM
Signed-off-by: Jiri Slaby (SUSE) <jirislaby@kernel.org>

---

[v2] new patch
---
 drivers/tty/amiserial.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/amiserial.c b/drivers/tty/amiserial.c
index 60f6060b893d..6bcdf2e508cf 100644
--- a/drivers/tty/amiserial.c
+++ b/drivers/tty/amiserial.c
@@ -974,8 +974,12 @@ static int set_serial_info(struct tty_struct *tty, struct serial_struct *ss)
 				dev_warn_ratelimited(tty->dev, "use of SPD flags is deprecated\n");
 			change_speed(tty, state, NULL);
 		}
-	} else
+	} else if (!port->tty) {
+		/* closed or hung up meanwhile? */
+		retval = -EIO;
+	} else {
 		retval = rs_startup(tty, state);
+	}
 	tty_unlock(tty);
 	return retval;
 }
-- 
2.56.1

