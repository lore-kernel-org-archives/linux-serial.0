Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796079451;
	b=22xVKosDBMVN/HrIRGZophlfP8FuwbBSmaro2fwVxdJ+fIvTB+sfJWsZTMenbsfyBtuy
	 SwrRv102A9pZ1PO8TZEliDt4BfvfdFc9GxsGcefS53ftGpOHFceQfn1TeMrJsoTl+I7ZU
	 PiLa/u9co6CM3Jv7Ibusxv4yXniJQ0f/88MW8SsXbaVqhLZXQf2DshuboLLhQTbFxL7MA
	 996b2SyurHEQxzrdWISQEVVnjUkqEMhlx/s2JPCgvgYslxXKTx2xs9flad0FNK0MEMByN
	 K3wT3I9WvmuWYfIybI3RnbreCxtvMyskednZ/+tsnCqcNDeB4U7LBr/zpPoGTsPvTvw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079451;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=sUJikSPpEhzA3Vrcty3kXgytMQvfzr1M/UjQjzKzXVk=;
	b=V8zwqO/AwvpnEHXmdSw6YbusBmVyMpBSIM1GMCbBcZY8wXch2d6Mr1J9frSgUSz6pKTl
	 Cjc/1aTyvZ5GNkQTf0lolIDSxsgtGZkds+f7mxchDAx64r4zfosBteoq5K4VPI25EPf81
	 QI6QFITqcNlBU2nwQCfqKlUqSxtqaGmEhymgjkBxubbU9DAbPsZKTArMuob6Oy/VPz18U
	 Q0+1JWUOQbuWyNoN/e7ADSmzbvr5djztkMsuj3/DqgT6qgrqCfhYSWdpJAXUJ9U+PUDcA
	 8U57MNSbhN3lr//fQSyy+lO49JI2lnBNe4xH3u3lu7Dar782d2VNrnGKiNfewyux2mA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BQd/XDYZ";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45BCB606A31A;
	Mon, 30 Nov 2026 22:57:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BQd/XDYZ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796079450;
	b=wD8jSIyYRzP4deTSxJCjzl65CluhSC5TZZbWTm944vyk79X9Nrir/qwCKey2ztp2theh
	 0uzZBzX22CAn9nO2t+18Au6UnUpyiZ0lEY//Q9bkE1ZygnWteQAYRFrpYQVKi4XwKk1u3
	 YZH6n5EcX3GfWANpIxV3x4Uhi8oerKthjvSLOQfo4G0F8qNIp1S7ljjoHlyACrg5dUSq5
	 E+0nzjkiTTWkFwOGD1PYDTrCjanRD5Dr6UKpvBm3Pw9BkNwZuIoQlXxuxx8Zg/Un9ULqX
	 hht7F+DiwgRmdn6Yr3SmjYS9V5RDqWs8+33ed/75h68Sl5aUC30gs2AFx4qJ2UI/xlw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796079450;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=sUJikSPpEhzA3Vrcty3kXgytMQvfzr1M/UjQjzKzXVk=;
	b=JYyKaOjB0pSvk9WN6OBmEMi9R3+pKOrhP9vgPQC6yIewjsYAywH8sJ3XuOpLoyky0Sh/
	 pfVW4Xhi7Gyd/hln2PIOHCk995aA9x8oYfbsglJfiDsWqrw4IMZTHYVq8DELYImKajxp9
	 A8RLNCBwa8gYqYUqwRNvye6968VWcfCDiCAqjhxe4kbHStCxe3Xyl1C/0hOup+0eiZFf8
	 ufzIHK5Ic89eYakWZ/eoXVIqtdeUlXUxRz/lRUSI8WroT9zhXRFSa9DPjThh+aD+sivr/
	 ZGWzqTEUWoW1mDT4+Z8URog+fE9bGxhv69j2uilplCXGLgv/L38DqKqhxpUrFyQZIRA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 99CF41F00919;
	Mon, 30 Nov 2026 22:57:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796079450;
	bh=sUJikSPpEhzA3Vrcty3kXgytMQvfzr1M/UjQjzKzXVk=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=BQd/XDYZTiq+/2uG1PmQzSOqYWMX3LbpijfdXWq/iS+0MPAHRk/dnxxX+f6C3bDKq
	 DcYZBernlE3lFJahEYc6qmz0QFlm1TUh3KzdV0MpwVrKt/Gz+51gm7rtJOrbTBn/Jp
	 9Uw6xN+9aQO963LXMTtH7psQ29ac+uBKMkGy3Ar3qIXuRdfDsNr0WQaEHV2xxTbmHY
	 R/hv9Hx4GQqK02BFI2OYtPb8t8PtgqavJan3YB8EPmLptDl4k/3xOR8EBjMFIaRzIp
	 hFP8OyCLI30PC3HGK5M9y5+U+Rfeq8SyZURdD4S+6Emub2lNJslJ2MwaaMX2b2TMlM
	 HKLB6RUwdWi5A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 25B9C4EAE3;
	Mon, 30 Nov 2026 22:57:20 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Subject: [PATCH 0/2] serial: pic32_uart: fix two error and remove paths
Date: Tue, 01 Dec 2026 02:57:16 +0400
Message-Id: <20261201-s2p-v02-v1-0-3d50322ceb25@mbzuai.ac.ae>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ5AQAyF4atI1ybpdCHhKmKhFLVApohE5u4Gy
 y/537vBJKgYVNkNQU41XZcEn2fQTe0yitM+GQip8J5KZ7S5E8kxErOnlpERUr0FGfT6nurmtx0
 8S7e/c4jxAfXErtZrAAAA
X-Change-ID: 20261129-s2p-v02-b02bb12ab0b0
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Alan Cox <alan@linux.intel.com>, 
 Joshua Henderson <joshua.henderson@microchip.com>, 
 Ralf Baechle <ralf@linux-mips.org>, 
 Andrei Pistirica <andrei.pistirica@microchip.com>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796079439; l=794;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=nLBFC3XTziVtYb/hC0MwWVv2mTG19DbS/N3ItHj3SxE=;
 b=Mh7UBMZ4J0tgwLF+ziPXCpShpA3D5hGXsLT7oRoobayu8eNT7fSN5bieLFGuZiEDHXBQeAF8P
 7WWffk3+GjgB9hBmeaWgFPSe7MmLxlscCbTzdqwRs0AzKOzZxbF42mz
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae

Two fixes for the PIC32 UART driver. The error path of
pic32_uart_startup() frees the interrupt whose request has just failed,
and pic32_uart_remove() disables a clock that the shutdown of the port
has already disabled.

Found by the spec2patch formal prover, with the help of an AI coding
assistant (Claude); I reviewed the analysis and the fix.

---
Arina Kharlamova (2):
      serial: pic32_uart: do not free an IRQ that failed to be requested
      serial: pic32_uart: do not disable the clock in remove

 drivers/tty/serial/pic32_uart.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)
---
base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
change-id: 20261129-s2p-v02-b02bb12ab0b0

Best regards,
--  
Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>


