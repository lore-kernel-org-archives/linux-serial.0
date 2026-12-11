Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014393;
	b=Ce8cgNznHTjYTDlB61LKY4roBQL19mlZQv7FMvl8TXpWQzLDYnwar9HXGdJG43W7MRkr
	 vSwsV9or26zL3ZDgFJ9nwjMQ2evHw1XRNc1LDCwCavgWkeWK1V4OBHhrnyUZsR0wlwSXW
	 4hYJ7pInxWHChwm9yluTPzyFfoVPuZjy2aQvkcwcfCQQOcjYiutWyw9LsPEV0ywhxPL2T
	 nDl29DL1uyMLqYHwCZy/SMbWa1eUni5sPQeJDW5FxaXhWsbEgXkAEHpC0TEyMQX81FCGv
	 eYrrmd6eKUDOe39uoQWQujTjT9eROHTZbY3xQZzoJC3pO9SjVSdYaH54D1H+NEkwUuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014393;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wfcNILu01yX3orv+y7YL2dazv1D+HcfSUauCYSAcnms=;
	b=oKVghU3DFOLkr3lVVLQojz+Idumlqbfr/IU7vsHkU7kwSbKEaHEaavTWD4hsC1RGP07U
	 bh1AS9A+P2d7XGmcCgIA8Le5Tx1nFqsF0n6NvQ2JUgUMdWwdU7w4QQu59txmwYoTr0YYM
	 nnUAMG6EOfNHj+qToZE9quOde7xxYObGwp2O7vQ/GnKtP2l/QuHMj4hIRw52lnCS6G43b
	 qcuIgj52FJiRU1VvDTnTZkj9gQMJCmnJlOwu0cuwWTb7MJefEB1xhqwm8LWA/z99YanKD
	 vAOUnZNxE1Ij/IZ5K6mImj92ef6rbVx4tm2wh+2miJdBpYKE/M+YhKS5DB72DpE4bvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BvBSafbV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF7CE606A329
	for <linux-serial@vger.kernel.org>; Fri, 11 Dec 2026 18:39:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BvBSafbV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77DE01F01562;
	Fri, 11 Dec 2026 18:39:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797014393;
	bh=wfcNILu01yX3orv+y7YL2dazv1D+HcfSUauCYSAcnms=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BvBSafbVRo8HBZz9oSm5ZvUHo+JTeU+Qz0qFHzWV41dqlYETW4xO4x0hu02E+3+LT
	 tqcYcjMyW3FgrZUYO4MgDnqw7TxX/lOZpW2XGHg5Yev4daNRqlSsWDW7OFCmRRgGky
	 8u/ZnT+eyEmGTnvhzWroTnZKecowFcJTPe49fPYFWch1vyuiZLWiyNfAKMmtqRKdae
	 Lnc9uHed/ddMrgpyrTKt4aG2ZUMrfje8qYMFQ1GtYN4HyriABpSHmlybT05dYDhdzW
	 Nk9ehZ2XlFBbESFtvLUw0CgYP1ubC6357EcspT/8sBCtCNQYca82y/s7RXbPdn9Mgh
	 46ecDB7r4cK0A==
Message-ID: <sashiko-outbox-264301@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 00/11] serial: 8250_dw: share RX trigger setup and
 describe Allwinner UARTs
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261211-submit-h616-uart-fifo-v1-v12-0-baf5da5c300f@gmail.com>
References: <20261211-submit-h616-uart-fifo-v1-v12-0-baf5da5c300f@gmail.com>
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
Date: Fri, 11 Dec 2026 18:39:53 +0000

Sashiko has finished reviewing this 11-patch series:

- Patches 1-5 and 7-10: no issues found.
- Patch 6 ("serial: 8250_dw: derive RX trigger thresholds from t..."): 1
  potential issue (1 Medium)
- Patch 11 ("serial: 8250_dw: configure RX trigger thresholds for..."):
  1 potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 6 and 11.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-submit-h61=
6-uart-fifo-v1-v12-0-baf5da5c300f@gmail.com
