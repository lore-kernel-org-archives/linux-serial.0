Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796079733;
	b=ArmI774QKes3/z1UazmAsIr6cts78MTXm1F5KLzslJgJsYTEbmNwMbFiLYcTbI+hHynI
	 Ctk+d3+jZNoOxGEcqC5xovQmQcW0nNUORLXl5WrQ4Q877zTvX4g/n4VosXX7YqB6U0Fp+
	 xv4Klz8pvxOctPH0O8JAlkZApnU8iQ9UmFdaU4QVtKebX1WaWFPf0AMfaqhgmFy4hZFly
	 4Mb3Kj1JMIiCOmCl9LoqcVueEB2PCvxLFnYtmBrpJiQEff9yQ3NTchfDNFrUIWnh4fRBN
	 IUJ0g/t8xvJvVjBP+q0u1JohbCaJUdMjs8jjF5yTYtVs0JEoRRSuMKJ1QFvB6FKBS6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079733;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=FgzUkVKWMYOP1Ai05cLX2D2salJJFH6q7TjI8f8ou+A=;
	b=36MbYw4o3ChrtMkdB4PxtBsROycFy9eL5PDTw1XaH/ESnvtyd9cpWbVS774Q6A1xRyj9
	 w+r0B+QO6GzHJvx40aujMsuDvxXHm381dkso6Or9otGM6Zw4c2x7SqpX/PF847I5KC1UH
	 oVES8qX2IRP5zQc2hOuZrr95tIRIaclAodqHrUsKjrXJCXU/fO7/n0WkEI3Jm41YTBhae
	 +/wZupMmVHEM+qx+VrfRRjiRnS9DsB0oRrhmQzxyBJde7XN8IBGbVR3sGNZFq5zmfZRf2
	 eUt2fr2HLtO7GcF+TN2LsTT87RP1stztMYbwT8S0SALLImsFUeaB/Q79LnEDN8xGTbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kc+mMk9+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41410606A320
	for <linux-serial@vger.kernel.org>; Mon, 30 Nov 2026 23:02:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kc+mMk9+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1BAB1F000C1;
	Mon, 30 Nov 2026 23:02:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796079732;
	bh=FgzUkVKWMYOP1Ai05cLX2D2salJJFH6q7TjI8f8ou+A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Kc+mMk9+jRwM1dCCDoR6InTc2Lw32IMwiP8G3OsXKAxmMPVGHjzbPDde2+11yPmLE
	 +u0lKevdMDaFLZpecywOK45QzXL+DTboVt78qwMXzFf3lrCVrl7Xmoa24PPudhKwz+
	 IV1GGUhaVF5fzEyv2o/5S3wFP6/mHxDR7BeJKxTxYDPgtqR+IFA4OeDrxBajI5xr/d
	 p20gJf26/222RSOhV3FN2rcIiZx5e6m6eH4Q2jbI19d+y5x/8N/yhFa0JiGv+bNvim
	 Je6bIyBoMVQZjUQZbYqk4JXnqUcntJ18cCUbqdt7X8BnrXJlyTRMv7VvpppwwFcwzo
	 6ly8M8m0eZ42g==
Message-ID: <sashiko-outbox-242182@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] serial: pic32_uart: fix two error and remove paths
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arina Kharlamova" <arina.kharlamova@mbzuai.ac.ae>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261201-s2p-v02-v1-0-3d50322ceb25@mbzuai.ac.ae>
References: <20261201-s2p-v02-v1-0-3d50322ceb25@mbzuai.ac.ae>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 23:02:12 +0000
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201-s2p-v02-v1=
-0-3d50322ceb25@mbzuai.ac.ae
