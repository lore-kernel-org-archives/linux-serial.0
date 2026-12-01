Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796152837;
	b=J6PcBnxg2x3+9kVobyx0M5BfnVI3LjHqwcoJdAbeZTiqOExbid74g3ATgV5ylgCr29dC
	 OUzBUGK3A1fmRK/E0T3G5IYQ71x+SSJDihlnuoa7TEZbsW0ucTI6XaWlmP3llb/7G7aaf
	 JED1SE/H8iTelmYyGG0m1x32pt/JRgsjVmuc9+LI9LEz9yK4mq1yz6fMxts45WgVJF+kz
	 NA/Q0ypQdEPjS8UEw+lJbodN626Df4JLCnwtkNKDWTTIoN3ujZhfZO0hS5QaOsqqsqued
	 KwStH95eXl/SM80MvntXxZlrEtV8zbtwee9tAIH6ago+7/RR+VoGE+cBDOhL9hZjoHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152837;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=FtfLeh4YqTnk3qktCgudajDdb4btxbcjh8DiwIKrYuY=;
	b=GQHtdE/xExOWGkW1eY5dywU9C9oZP1JthuqtCuVDi1jbEKYD/wJFUxTRqi3R7TWnwa4x
	 oybM3NftV0MRRcFqhNnNQXWHjOmzNZ6cZunw6jUMnkgeuaA57hwv/mco/yfaYizTdSN+T
	 AT9y5d3Mhraxl/tyur0xqpmTpx2giA/NqPP45Vh7HDTjicFCAR/znieTm83tuvqfEpGSA
	 tfxeGLRPm3D3r8IjC88iNDTWGFuC3RVdNcuG89o63NW62lzKir5q5FjrBz3wbu/01316C
	 2+LMOZ/YGGwWJ5fLGfwCgFkkbPBwxaxH6BHtCo+EQupzuVNgZJn58cQ8tAy6ndCvrkw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hsfe98fM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FBA0606A337;
	Tue,  1 Dec 2026 19:20:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hsfe98fM
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796152837;
	b=qBQcgw/MPWKkfGGZM+fxuaa15nbKqUl3lS/18Frsz71Srm3bIE68HsOcxmHwtIadTPyk
	 zSCL/tqhjyJQmx6ll4lI91JcuguMGaxMMDfwCN9CMf2Zv0GyBFRAkJghcz9DF5HAN7nN+
	 AyraOF4nUdJHQ6Ids7Hoe8us7Z6W9/pY6vjs32L3zBieGEbSkvYkPnUUNHJ4f4rkIggVi
	 McXVZqsuQcpZ+RWuN0cPg93EwJXfu/VKEFub7o94Uoqx+YFLIIgGQQSJS1IkWow00dTtN
	 h2wwn8M82yT/2DFC3mfR+LObfEUploxUmjTcs7I9PjNJMTrNXsRdUQZBw5tLpJ6yYNw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796152837;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=FtfLeh4YqTnk3qktCgudajDdb4btxbcjh8DiwIKrYuY=;
	b=OkXPhQFWMhNQxri7G2C4OVzd1JrB1d1Fix6GaBlaMPhbp/LP1OHJbw+sNswVtwR7xpbC
	 PBQOcNRUt8OWu+NQYsZR4VOH+f4+Z4ANn1dq9IAP2wly/9lwVxl+z5DRUV2dkWc7bC9lI
	 JNaeIYgbwNzJW3BS/3qcA3ysYuxyAPz0SSVheMlD6S6PAZ0IK1L4UuDSip8/YTEAVdsJS
	 OBGCs48Ux0Ew8TMBEDAElBCsa1109XW/3EGw5IBqxwpoySce2oQWdoJ0f09QuYCPB/M5W
	 pOv+x8vFto2MgBuGKCiqhjzMIz/o9gU1RbKog2gL3UF5TUVTPbu1kInzsrnIhFcOSsA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 07B851F00897;
	Tue,  1 Dec 2026 19:20:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796152837;
	bh=FtfLeh4YqTnk3qktCgudajDdb4btxbcjh8DiwIKrYuY=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Hsfe98fME7KELvNkG9pgLF+do/i6S+fE4BhCqZOdrEYKClhomJyZh9FRsWZL7jjZl
	 KvlIVm9VlQvHBiLgHJkxAj/KrDf61JpRrVSAjeiv8pDLn5friMf6aQpMxsHBwnva0N
	 S3fPwN/EZe0yY+7hsL6vM8H7/9L4eymLblQXr3jlYVSRKS6wz+9GH7K8hv/c5F5K0W
	 7ZtXsr/5jLKlY9osDlgDcsYk5RuzPKZ/VdXqqLK0EItkw8quwoPwN4KgblwIjhrydR
	 X7pYu8sULxO5fLQR7NpjKfqGEO2oiT3ZfKkkcT6EoXUYsmLtkM9cOKeVcEoegcns4k
	 geJJ0xvNjfsow==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8C5A64EF59;
	Tue,  1 Dec 2026 19:20:27 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Subject: [PATCH 0/2] serial: release the port resources in release_port
Date: Tue, 01 Dec 2026 23:20:23 +0400
Message-Id: <20261201-s2p-lpr-tty-v1-0-599ae5139f12@mbzuai.ac.ae>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwND3WKjAt2cgiLdkpJKXRPLFCOzZNO0RAvDFCWgjoKi1LTMCrBp0bE
 QfnFpUlZqcgnICKXaWgBhQfqTbwAAAA==
X-Change-ID: 20261201-s2p-lpr-tty-49d26c5fa81d
To: Jiri Slaby <jirislaby@kernel.org>, John Crispin <john@phrozen.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 stable@vger.kernel.org, Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796152826; l=1218;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=EWTC6ehCUBn1DYc9gYbPqz76VFfXJeHISzdVDv7Gw7M=;
 b=MHZ5Jwu6RSqFNv/P4qCQM73FIhbP40tHzaUW5/fpa8pIDaMFZudClruL7+SDSG6bXcS3iU4H9
 Fmlu06WewpdCEwAsvcv1krLaGhK4Qb4BTEODhhKTzsafZz7POXNgHcE
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae

lantiq and pic32_uart get their port resources with devm in
request_port and do not release all of them in release_port. On lantiq
TIOCSERCONFIG then ends in a NULL pointer access, on pic32 each
TIOCSERCONFIG leaks a mapping.

I found this with spec2patch. I model-checked the probe and remove paths
of the driver with CBMC against formal specifications of the kernel APIs
it calls. The specifications are checked against the kernel source, and
some of them are proved in Rocq against a transcription of the kernel
code. I also checked lock usage separately. With the help of an AI
coding assistant (Claude); I reviewed the analysis and the fix.
Compile-tested only, not tested on hardware.

To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

---
Arina Kharlamova (2):
      serial: lantiq: release the memory region in release_port
      serial: pic32_uart: unmap the registers in release_port

 drivers/tty/serial/lantiq.c     | 6 ++++++
 drivers/tty/serial/pic32_uart.c | 2 ++
 2 files changed, 8 insertions(+)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261201-s2p-lpr-tty-49d26c5fa81d

Best regards,
--  
Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>


