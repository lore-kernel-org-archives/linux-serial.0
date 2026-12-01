Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796152738;
	b=Rt0MAYRj0mB40tmhM+uJPzO2mb7ekX3KBDi9n7jRlos0Kjz7o1X3EC8hvOY94P87Crv3
	 u1X5DXDeKO3nPqsi175AXDWn+X7sjH1tfFTMzt4fnMsEs7ZQptCnpAusL4Ak9ZT55EswA
	 pYGMxo9jn9j1x86TXwZp4KBefqKATnbMg+ox8r5J0qUiHIZpdGTjwsifUbU4isx/xIOOS
	 zRzrzQrwGwLBpenICPbLHTA3HEivEeZ4tHaOjFqA0WrPWftzKb9kLkJEQEL3/xL2TxgDh
	 21BSgI0LD5Bgy972m3R3kSUApBIy83JY3Kn19jHY2/BZdWAIAgFhB+p7EpfBDKEE+fg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152738;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=wiQcH3eNoVaakl3S26slt27VMAjbERLEXD41tD8brrM=;
	b=MuAgagZx7cqqZkVOGi+dca6AkiTkhfAPXXA6bJN75atnv8a96GPJHR+kB7HG+i3EIuUW
	 wplxyOBCXIJIzQAV1RXO19lA7kkrXM/fCI2PEk6FMge40pUK2OZMEGVAVOM5pjA9CA8xF
	 mfAXziE0n2gfPi/92a7gksDtOLOorrs3vCXazOOBe6Sk0TXXvGv48/7+tpEE/r3tCQVsU
	 aR0sEEA+idg/l1xil9bjjnI1X3mC7fBBjOqz6LGzhAgFJgbUMiVbQvJGXzSQRmSskVeiE
	 4I3hsGWhrGEAeIYY7Lmo3JpKam58WBwtH8ygSSAb4CYgOyllJ+HS5XOGNiAOkkFzqgw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HmXVk9vw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 681A6606A31A;
	Tue,  1 Dec 2026 19:18:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HmXVk9vw
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796152737;
	b=zdiK3TaNtCMvIt++jXxWnY81UMlMo4rrk+mq9hTlCavKguP0ZPtC/Qb/Uo3LV+wfuvhW
	 UJ1GidXaIyj+iIrJuRnIn7ZzLiEw3R34ipHBge3k2s+H2wEuckiEiapEP0QLOMdF1m7sr
	 OAH5YFI9D1VdR3Q/6E058G6Ul2PHjVcXhC0029dQTbde1qYmMlrLhm6yfs1f+9FX2DQ2l
	 N++trlbu0cOD1PzyQiMrConyEic4ORfFWwyUzbTLz4PyrCGzLTre7fGZIA7zm/71sHsmY
	 p/hMQemh/R9Szvj/LqhNhMsEqsjTH2CJJyzqmehK+/574fF76iAVOCgoLoxygmgrgsw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796152737;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=wiQcH3eNoVaakl3S26slt27VMAjbERLEXD41tD8brrM=;
	b=jXO1XwrRiHYU+d8EMFMi5MTKXGNlx/xNyszL6Uxc3CfBC/giigBNKV3FP8YXeGErtZCO
	 y1EI3y5EasfcFQCtttU6lg3pw6vzRYUdNmqkkEULUmqrSi7HB1XOrJl3GEuWPVSTmP22W
	 OZmDW0woQnDDxZM1ts6i/riU0XJ+h7Nldw6mp0yxYAZi8om95bF8ymEJhA3KAfVHryFt9
	 dyc7pEWYiej+VZSxS0cBzpAO8nxGxHkGurCK47aW2OrzZyHNqRZ7J6+lcs/Xy45eP2mjj
	 PLRXQe6xHF5FaRv+DBlZ4IatR+SZeyDirmPSBd4zV6O3jwKo7KqbIobFvSv5I0UsROw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EC9551F0092B;
	Tue,  1 Dec 2026 19:18:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796152737;
	bh=wiQcH3eNoVaakl3S26slt27VMAjbERLEXD41tD8brrM=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=HmXVk9vwYoNfrmnb9VSB1SmMWrLPNAPx9vAazGyPc1EHvqGMxxgX7uYRj7PquPci/
	 P5ln+V0EnDDl0rVhMy+di6d2GYYGyr9PEY7ITxn+rPWNyV2xG193Go9eN8M8XibPdU
	 aUc1QnHezlLIek8cVT/jtOVszbheX4rADYWdZoMLcg9PKKTHhuZz3hE+8dJnLmACG2
	 HJU6uLdzwl1PdJHz6iy781E6yK7y8Nddl29ZqF7cd4fw5fmQel6cUOawV2PANUbaZ1
	 790dlftFdOwX9VC7sEEbiRo6On9/Vqkf7Kpbun358OUwCD8//fO6YZ5lbzrCODXcMm
	 w28ftgALI3xOQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B59754EF3F;
	Tue,  1 Dec 2026 19:18:51 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Subject: [PATCH 0/2] serial: owl, uartlite: undo clock setup on probe
 failure
Date: Tue, 01 Dec 2026 23:17:50 +0400
Message-Id: <20261201-s2p-tty1-v1-0-731a5142143c@mbzuai.ac.ae>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMSwqAMAxF0a1IxhbagApuRRz4STUOammqKOLer
 To8cN+7QCgwCdTZBYF2Fl5dgskzGObOTaR4TAbUWBrURgl6FeNpFBHqXltbFlUHKfeBLB/fVdP
 +lq1faIjvHu77AdEPtRVsAAAA
X-Change-ID: 20261201-s2p-tty1-ee20b0ff657a
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 =?utf-8?q?Andreas_F=C3=A4rber?= <afaerber@suse.de>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Amit Singh Tomar <amittomer25@gmail.com>, 
 Peter Korsgaard <jacmet@sunsite.dk>, 
 Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-actions@lists.infradead.org, 
 kernel test robot <lkp@intel.com>, Dan Carpenter <error27@gmail.com>, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796152730; l=1090;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=DLxifTmAAGKi2fBcm7TXInnm6bU4yzThQR4SO4onmyk=;
 b=e/9ICmByHHXXMsSF5APpMoyWlaUrpfwig65AxzzB+7svsEqyF4jGsmBJYsVoVum6Oh44uGSG/
 B3Ag7GRKMVDBwI4FUXAiFbTp9FeAC6+OVNO3zenRdrQvx3jOdDjZ1Hr
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae

Two serial drivers leave the port clock enabled when probe fails
after enabling it. uartlite also leaves runtime PM enabled.

I found these with spec2patch. I model-checked the probe and remove
paths of each driver with CBMC against formal specifications of the
kernel APIs they call. The specifications are checked against the kernel
source, and some of them are proved in Rocq against a transcription of
the kernel code. I also checked lock usage separately. With the help of
an AI coding assistant (Claude); I reviewed the analysis and the fix.
Compile-tested only, not tested on hardware.

---
Arina Kharlamova (2):
      serial: owl: Disable the clock when uart_add_one_port() fails
      serial: uartlite: Undo clock and runtime PM setup on probe failure

 drivers/tty/serial/owl-uart.c | 4 +++-
 drivers/tty/serial/uartlite.c | 7 +++++++
 2 files changed, 10 insertions(+), 1 deletion(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261201-s2p-tty1-ee20b0ff657a

Best regards,
--  
Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>


