Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535222;
	b=cQmOzEb0OMuxa/5GGvIy8XG3yNQXnu4HldVwrDmxUJPuY5e85jJ3eBJIRHQEowyTocbK
	 loPjJ7oQGHhvQ+zdqUAHdmGRs+fAO+UhDGXhftdII86yiYPUP81hpYRWoYaLrmyyhg3GU
	 WRbYhmfpf4UX+URy7CvgXsxtKX4/G6K690a5cXetuiVWfpkoJw/gk15B73l83aTYRjvv7
	 eNQ6FMdH3NI1ZX2tJmryr8oPpg1Rn1G8QEWFTxCOGbPf/0/mbRpsNchqIrDFU0V9gL8mJ
	 hKlaaujhOpgTqcTzIiIAX3TLhu6e1EuW8WeV8EIBYVBUeJb5B7cqyQ37SHxgLy5wXbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535222;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ojQec4aRnp76CTdT1glCtj/+VV2aXn8vqNTJthqVOJU=;
	b=3YJXTcS8jV2plftTwX36DS1KDvFxl8K7IV2c8CownZgUbcEA/3yUIuRdAD7GKzKRF8zh
	 GMfSSEo9E3khGf/wVoiJNA61BTBEPtL8ipsJdU1KBdWTUDs9m83/K4y//hS7WXRJyVjh2
	 zZODNmFzkko+BWINcrx4VOUOqD3qCwS8jbFiOYcQP7nDLE15Solcm2TrTcnVVWo8MVspc
	 03ltyJG1PY/V2osqTxtoO+efJyhHczl/FgCvwa2jSoMemo8ftBziYFvPML1oz/KXuhCXO
	 n/a3DABRFcqbNpyKFNXwmgK6xDyK3+/60Bp/oOiSzExcXRIQMNbmrr5ckL7l41f3/qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NU6pF+uT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C441C606A33B
	for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 19:20:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NU6pF+uT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86C671F000D9;
	Thu, 17 Dec 2026 19:20:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797535222;
	bh=ojQec4aRnp76CTdT1glCtj/+VV2aXn8vqNTJthqVOJU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NU6pF+uT8dAPK48fbfn+Af1ZqUgXcJxwdy0+OM62+V0PCfpH44tBWBRg/C10idrC0
	 Sb1wB8OKvGbo/vr5xTi0ttq9mncmBHrHD0DSEu6La8g5upEGVMi6LcQfCCT9nzw7MK
	 El29NxqczpQo+EOx9aazT4h0mxObUQ7BsU6lxptwzTTSPDyupB6n9pPAABl3G6okMP
	 9xlIF88C35yXUcBi62ClSJFX7D6P16HFvqt4Xld+3AMa33jTnPwBO5zSPvQnR1dASd
	 VJ0wvOsUcbd52CSkSg7zne5bHJO4VfQEI7inPXiK7GpadghbDwKWyKHCPPiXyEUQNH
	 vDekQuGwaqPlg==
Message-ID: <sashiko-outbox-276038@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v15 00/12] serial: 8250_dw: finish RX trigger setup and
 describe Allwinner UARTs
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261217-submit-h616-uart-fifo-v1-v15-0-61903c94db4a@gmail.com>
References: <20261217-submit-h616-uart-fifo-v1-v15-0-61903c94db4a@gmail.com>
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
Date: Thu, 17 Dec 2026 19:20:22 +0000

Sashiko has reviewed this 12-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-submit-h61=
6-uart-fifo-v1-v15-0-61903c94db4a@gmail.com
