Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381580;
	b=dLVjqRL/gq7RDSkWlnEBQoBMElyqQwN2iZwaQDd6e1ZsK+zaRymDM42ac2AEToa0itha
	 xE+x8+s+oeZ4u7xdLkfRu0eB8AB1vKuo/Wl6KPlfCKDHtAWG4qNYJDfKGmMN54bwXvGUb
	 NV5r5B7uEiNr0OmTg+ykYZE35+3IZP8T36K9IF0Om+lYct1pAyOTErbl11UAdXluikaY3
	 rO6PRV8Vv0LgrZfh3Yg+eQbuT0Ld/WRv1C/jRlt+CAST+6ydcqVxhGqLFQ4PfPDP69tE9
	 woa8+Rk9Z5c8DA+DthOlK2DHzaunAVSol+LhpQUogTPRbfM09Z3yn9EDJEZNKWpWzdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381580;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=2A21Ou51Y0LXta3f+zJmsLX4muyaC4TfLNEjmlWYs2s=;
	b=nCnBlKgDLp0OkKDjQrHg7eaxVrj+XRL/7zp+usYGbLZ6uuaKjflxE+f0Fne6GryvZebm
	 D2cyReS1rfqycKjvCUFV1NIvAfLhFXlmyq84/uVVwCPqtP+51X7KQKet2YXOkeBDMv/4N
	 Eq7MnI5PM+mOLRHXMN7DUuZDM1LWnKnfkAyVZr9b7bIhHekJN0zKghV3kCtzguazy3Zq3
	 dKAO3G7ZaltyT3CHIZSskdZnobg6sQRaZeca3ZxA3OXOakkQW/Xqk7ZBI1O9BntCFPVkO
	 +tqfzWxk8mQ+qs8Gf1uO7ECMIyK92OTDX02cfnjduD2BzA2jqGySURDIed0NmSUhYUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IFH8ER0x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3177E606A32D
	for <linux-serial@vger.kernel.org>; Fri,  4 Dec 2026 10:53:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IFH8ER0x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D96A71F00935;
	Fri,  4 Dec 2026 10:52:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796381580;
	bh=2A21Ou51Y0LXta3f+zJmsLX4muyaC4TfLNEjmlWYs2s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IFH8ER0x8iLkq9Aqh9V2gJlwe/aL6MP/ilyKWjF0rvp9bzIGjqY30nP6VNzXXw8jN
	 AERD1ck8Y7M72izxBzJYCt33TLVJS6a+VqoKXWEj4ym+bGgJCYOGgwOe9cli2ddLFo
	 R/r7BzXigzRb5EvZqM6QFRnvZdBMdW7i47C1ZGH/DavbAHBP8ghj+QE4macmzh1z5+
	 mCrbedCxAwByRqmn0BBRM+1GnQ8HMjnpfnMyKUkjhpqNsbWNkRRSNN9ZChc+pVYtmb
	 RBDeEZ3OE/9VlHySjCNcsevwaUHYpkG3P85PcX0VSGtQqTbSQZf2uMaTLXgJEFM1xi
	 LQq+TDQU3JvMQ==
Message-ID: <sashiko-outbox-249638@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 00/11] serial: 8250_dw: share RX trigger setup and
 describe Allwinner UARTs
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Hilliard" <james.hilliard1@gmail.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261204-submit-h616-uart-fifo-v1-v10-0-1a9fb4f79635@gmail.com>
References: <20261204-submit-h616-uart-fifo-v1-v10-0-1a9fb4f79635@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 10:52:59 +0000
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 11-patch series:

- Patches 1, 2, 4, 5, 7, and 9-11: no issues found.
- Patch 3 ("serial: 8250: widen RX trigger byte counts to 16 bits"): 1
  potential issue (1 Low)
- Patch 6 ("serial: 8250_dw: derive RX trigger thresholds from t..."): 1
  potential issue (1 Medium)
- Patch 8 ("serial: 8250_dw: configure the Allwinner H616 UART"): 1
  potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 3, 6, and
8.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-submit-h61=
6-uart-fifo-v1-v10-0-1a9fb4f79635@gmail.com
