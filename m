Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797273214;
	b=2AucNcnNJeBuJFVmaUypD5VBmflb3aBb1ESrMD/wrmnLIYVX4WVVCOpafRmc8b3Fgi3p
	 2Hqpd+vmv/0KZgS6UwfGA95bvNlpnmRiu8vniUPHofnyA3KNf6i8SWRFUuKXsx5fhb0EC
	 CqBPchXOEW71kic6hntc8uyrEiORexgL74jS36Bgwfx7DT/nQpUS2C8AtFwEY+MnVRFn7
	 cnklb1oSTANQLEGJ8Rv6peRtLSsUTSOeO1HyIZcfVIo0r/wKuidr4ZzOyEUqFm8+2qJud
	 OiV/n7aa9rDeyKWK/GmvWvqA1JlBg4ekMCnWv9lBGPyc5d+kHx0LMIttEQMg7CFek5g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273214;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3v2KsP5SjZy5uQLn2mkaMhk/NsSiUMNAcgbNBFRpfq4=;
	b=1aNPYuEoHqkrskiqruyK30zEME3KkQVUuZPS/Xe2XurZMmBMR7XGeCivWA/f3BiuSY6S
	 UvlTYj6DoVDdT8dO3zVJBPPwG4BtptxXTF1jbnvjlhXxKVq7JTVdUTqxXXqJtvNcVgNyp
	 cJAz1FWl/BJqQ1RIllUS8Zntb2xxBW+FBFiXgADM4SIsMDbRHAqG2SXRRLeNtGvXFmGWG
	 Edrm2a64Is0LlO8VLlGOL2XqhQugjfncUTXBu2nh0yzhkuoc3CBBd/3A46rV7g8lwyCVR
	 M1ohYNfAgr3HNxO+3J4r08POcU5lDPK7ah5rCUrzUS5ZkI7HeUokDWdOMEufyLi9qQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nzYj+pM9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11FF4606A31D;
	Mon, 14 Dec 2026 18:33:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nzYj+pM9
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797273213;
	b=uT9E/chSN/MaDoYUjsJohM4bVO0uPmfHBITSOtmY48oKzgyPQ58Olcn/Us6z14PR1l/b
	 QEnjtsb7EM//+fPfq0pa6Brh+ufNbjS44ydIy+y4exKGRsFqTB8IeJI7l/Rq3/uXPFvGW
	 CcNsm0ViMQ9bn1DAyOrhUYqXHwfU3TKtP8wEllmSnEQwhwO8oKCd7SosHD8HVb7BSDbPw
	 MAvk3jtDLJbXDPkxg0/vNUESzYSLPdO2uupgRnyDJaNiBY2phCrjGM9TjVZGvpgXCb8iR
	 NaRWluddfdeEJbwphvZJGEOmi5gnO1MCkkz0V81NvYt06uIKWrm5Wq5K98uPQPZu7bw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797273213;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3v2KsP5SjZy5uQLn2mkaMhk/NsSiUMNAcgbNBFRpfq4=;
	b=bCr9JMzjShCJXi7p2+3jnAqjCjVHfkckNeINVULRMUa87396bBZheyb7IXq4twpeA0XD
	 r9WL6I1Q7YTrJ5TPTrxPRjyM/P0Jwk0m3TFJPKz3wGPqIUMMkE4f9BoEKFUdCEeOvqGiu
	 55ta4fw4oi51sEDgE85Rux1j0QZ1Q1QFEdbXApsSHEIOsql7fjRYJBe1S0x5u79L1zvsC
	 ceO4Q+PJjL+lxo3jk6gakIXhzJ2lSjzVhZ3sfmQybNmAMTpJ3dhrEv80+IVTbuB6yjrFz
	 cOi9xTTG1Hkut0x93uuimcGgYh0h6s2ODWzlj9BBeCZuSFQ/NRE1RBt95XASaD+77lw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4D5581F00936;
	Mon, 14 Dec 2026 18:33:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797273213;
	bh=3v2KsP5SjZy5uQLn2mkaMhk/NsSiUMNAcgbNBFRpfq4=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=nzYj+pM9mz/QTBZTgjtcAqSTSgi+yEMzfNI8VjItjJ522CCgE8EAnkoGVUOTbM77Y
	 7MHC2+dzmPMRWHlLMGnwP8BOLebbhVwIQb0R3nCXStNqeZpm+eNEecy83idTV7Jeuu
	 AFjidQbrkDVHIcsTyRN4h+FuYR0Wf4erguY/0A4dLxRzPNaxz0Lv92ELjHraBxWqA3
	 Qgo+95wjoZ9EpMH27anRNsGpXn9m+3NoDxmHy7mNKMGufRcQ+VjR9b6f6kt+6YVjHA
	 NJ9PXQKOIKRVNux0oS+E5tO0+9n3SPtcWgttGniFO+r8JFXh3DXGordT0TxhZfB2vW
	 1wnVfg/l8YaGw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BF33053CB6;
	Mon, 14 Dec 2026 18:33:32 +0000 (UTC)
From: Anubhav Gupta via B4 Relay <devnull+anubhav.gupta.rubrik.com@kernel.org>
Date: Mon, 14 Dec 2026 18:33:33 +0000
Subject: [PATCH v3] serial: 8250: always disable IRQ during UART_BUG_TXEN
 startup test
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
Message-Id: <20261214-fix-uart-bug-txen-race-v3-1-0817ab67779c@rubrik.com>
X-B4-Tracking: v=1; b=H4sIAHw2IGsC/3WNyw6CMBQFf4V07TV9EBRX/odx0ZZbqEYwbWkwh
 H+3xZjoguVJ5szMxKOz6MmpmInDaL0d+jTEriC6k32LYJu0Cae8YpwKMHaCUboAamwhTNiDkxq
 Bqdo0pjxyrhVJ56fDRK7iy/Wz/ahuqEO2ZaKzPgzutZYjy9w3Um9FIgMGpawpFaVoDlSe3aicv
 e/18CC5EvmPh7FND08eRE21kYyiqf48y7K8AVZU0kUXAQAA
X-Change-ID: 20261203-fix-uart-bug-txen-race-1b9fdf4822cb
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 Peng Zhang <zhangpeng.00@bytedance.com>, stable@vger.kernel.org, 
 Anubhav Gupta <anubhav.gupta@rubrik.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797273212; l=2999;
 i=anubhav.gupta@rubrik.com; s=20261203; h=from:subject:message-id;
 bh=vnDs5dzhz2cBZeoMZK4/VVpo3dkSWanDOn8wP82lIq8=;
 b=6ffUGQ0QNH7A6yzlUitaeS5s87MmiRxAMccgU6of51TM+46fCl3pheowA8cEALhVuaMeJ1lfa
 w2f/FCPYOvDDsVb2TpeehOC9Gp2fSVQ9vH0fNy/TyNwl8kzPiyEk1QS
X-Developer-Key: i=anubhav.gupta@rubrik.com; a=ed25519;
 pk=SrvaJv28vz+1w046msUeF6SgDLZ6dshk9u9HNx0hy6g=
X-Endpoint-Received: by B4 Relay for anubhav.gupta@rubrik.com/20261203 with
 auth_id=1730
X-Original-From: Anubhav Gupta <anubhav.gupta@rubrik.com>
Reply-To: anubhav.gupta@rubrik.com
Content-Transfer-Encoding: 7bit

From: Anubhav Gupta <anubhav.gupta@rubrik.com>

serial8250_initialize() runs serial8250_iir_txen_test() while port->irq
is already enabled. Because uart_port_lock_irqsave() only disables
interrupts on the local CPU, enabling UART_IER_THRI during the test can
fire port->irq on another CPU, where serial8250_default_handle_irq()
reads UART_IIR before taking port->lock and clears the pending interrupt.
The test then sees UART_IIR_NO_INT and falsely sets UART_BUG_TXEN.

On an Aspeed AST2500 eSPI virtual UART, falsely enabling UART_BUG_TXEN
causes writes to UART_TX before UART_IIR is read, which can leave the
edge-triggered IRQ stuck high and hang the serial console at boot.

Disable port->irq around the critical section in serial8250_initialize()
when port->irq is non-zero, matching commit 24b98e8664e1 ("serial: 8250:
always disable IRQ during THRE test") in serial8250_THRE_test().

Tested on a Supermicro X11DPT-B (Aspeed AST2500):
- Before fix: 146/10,000 false UART_BUG_TXEN flags in cross-CPU probe
  trials; 21/6,047 boots hit the race (14 hangs, vs. 0/6,026 normal
  boots).
- After fix: 0/30,000 false flags in probe trials; 0/10,118 hangs or
  false flags across warm and cold reboots (7,107 warm, 3,011 cold).

Fixes: 55d3b282b906 ("[PATCH] Serial: Mobility's 16550A ports need a helping hand")
Cc: stable@vger.kernel.org
Signed-off-by: Anubhav Gupta <anubhav.gupta@rubrik.com>
---
Changes in v3:
- Rewrite the commit message to be concise and readable.
- Link to v2: https://patch.msgid.link/20261211-fix-uart-bug-txen-race-v2-1-eec0cfa10ef6@rubrik.com

Changes in v2:
- Update Fixes: tag to 55d3b282b906 ("[PATCH] Serial: Mobility's 16550A
  ports need a helping hand") so affected pre-6.1 stable kernels (such
  as 5.15) are covered.
- Link to v1: https://patch.msgid.link/20261209-fix-uart-bug-txen-race-v1-1-4a900343d70a@rubrik.com
---
 drivers/tty/serial/8250/8250_port.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/drivers/tty/serial/8250/8250_port.c b/drivers/tty/serial/8250/8250_port.c
index 36b2b0a2c0..7a5b5fd92a 100644
--- a/drivers/tty/serial/8250/8250_port.c
+++ b/drivers/tty/serial/8250/8250_port.c
@@ -2319,11 +2319,18 @@ static void serial8250_iir_txen_test(struct uart_port *port)
 
 static void serial8250_initialize(struct uart_port *port)
 {
-	guard(uart_port_lock_irqsave)(port);
-	serial_port_out(port, UART_LCR, UART_LCR_WLEN8);
+	if (port->irq)
+		disable_irq(port->irq);
+
+	scoped_guard(uart_port_lock_irqsave, port) {
+		serial_port_out(port, UART_LCR, UART_LCR_WLEN8);
+
+		serial8250_init_mctrl(port);
+		serial8250_iir_txen_test(port);
+	}
 
-	serial8250_init_mctrl(port);
-	serial8250_iir_txen_test(port);
+	if (port->irq)
+		enable_irq(port->irq);
 }
 
 int serial8250_do_startup(struct uart_port *port)

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261203-fix-uart-bug-txen-race-1b9fdf4822cb

Best regards,
--  
Anubhav Gupta <anubhav.gupta@rubrik.com>


