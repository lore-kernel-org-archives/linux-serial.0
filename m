Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797392585;
	b=CgDaEQ8oZOiGjXnpOHcqDeagF20dnhf5yh04lxtz4lnEmvlu6z0/6qvaeTnrmGfV+xjh
	 dkHBYn3Pz5tfEHm2FbdvKakvvvnfvH0NKKPMXVy2FG/Z4+QJiT+jnNXSlcRInnrnvJsRy
	 tISZlDILldl6aqX6Gv9kWFdJuej/3gtQByVsiBVwk+j+lyTf/HSp/kfV/FFP+5coOdYXJ
	 nUTLI818W/xNpgHSqen37o/Ciha9yNTTAFGPCNqfwh8Gtd4yHJ+DG/Cqu3uc6kGozKVxd
	 1feQ9H1TMcXNxKY9dX4FTEd2XLIgQj9xrw072rp3bg9qj4BChzZ3aciHg7BkYA9yEEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797392585;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BDkTJp0HS2+Wi32wiwi05vjGveVmswQXOgLtzP9lugY=;
	b=YnlqTlufSDfF6mnaPaALedO2xO6Yun0vXEF0iGUBh8MO7xYAVmL0+XJWfJNuphj8kqNF
	 yuRaUaYSkiMPhb15pM+n4zOFolJn5WFy7rZyV52v730uJNjjsCYCukvVaClGMIsGzFH12
	 MRo6A6WojJHOOiekExQW+Hk4wvF0Fg2v9gobMnJist64v3MEBxDBg2FNYOgJy47ATan01
	 HAsED5MH3Aun+DdKZkhfXphhTtN8lwzr1d8xxeiYkENWVhRV2mVdajZGkkxhUxokR6AGb
	 bNeCZ47Oyk3lyEBnQ0ExX97JLnEDbXQpyvn2ZDckKycUJab1bb88Bbni0gXg+4LVrXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l06izDKI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FFEB606A31D
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 03:43:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l06izDKI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1FD601F00936;
	Wed, 16 Dec 2026 03:43:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797392585;
	bh=BDkTJp0HS2+Wi32wiwi05vjGveVmswQXOgLtzP9lugY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=l06izDKIW09LqW4dUJ5YJNOxp7iWlVNa/jjrZUAXtSFZCb7BN9nmzsrZSaiMJgIn8
	 I6j8Mk2k5HD4MwX18vvz5fNSEKpKSxWpIawIwDktocHPvXvi/QC3IAZdc0MbHr0ENd
	 baJXDNydPJ8TKfTZB+qrHV5er+dpUXUekU2dq+0VAvGmRWT3zQT/NsmtDc7W54NITi
	 Qw9fDvdwOYSLGTuI6bSYG5MmyoH6ZWlVJlj1nYIM6r7NT3rgoqrjiRlwrSyPxSoIML
	 e5fHfVoPngb+ukVir2GDjOsVxrkgBjNbVqYuzqrRyvQ9vGDh2CbmSeGFIs7ucifjOJ
	 dWXu7YE6ilRxg==
Message-ID: <sashiko-outbox-272009@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v14 00/13] serial: 8250_dw: share RX trigger setup and
 describe Allwinner UARTs
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com>
References: <20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 03:43:04 +0000

Sashiko has reviewed this 13-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-submit-h61=
6-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com
