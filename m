Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670536;
	b=lp5jXSreq9xdSRKkTGjgLxDj8RDQEGQhRNxndEzJg3gY1id8CNBP9Z2+1/lfYDmiddwq
	 3JT9Z4HMYFjQ6eaEmxUQNJ2+YtG9EEVmyfzGcYPZtbhAsZJ6qhN6iB/1dVwNclhpCAej0
	 xj6fqvMmdEsla+S7itEuJNA0y4Wd+/A8Y06jdehmAQQN+abfgc0LWCm9a+1ybkOJVWDxj
	 QsV5l2HVyFHfDM9xW8xriJdse0nQ6zKCXU95+MbYTF575aXT+XP/uUgPrCyXHEWYd0ix2
	 U+KkUtu4drorDRsgT4H8FCIaEkKMRjU9gj5yDC1QRf7ZEyHp9T+AZDQW+yrBuCp0ltw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670536;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=PDlRwZq+Td6oIWCLYtEzKezPKwOVvBHjdQA88N++lKM=;
	b=w5evr9PwcJAjAiBcEkI3+3CrXmwhzGq3pFeqcXQOBHTmIdd0n11SngCom0kskk33SCnP
	 qYNCPrlGR3CTFGfA1j4kLKO87ZHZ3u8DPvarCk3jMi2JqgBE5v4og23n5Wdsi8zZQbrzG
	 A0noU9Xjmn5ND6KlQrPkgc3qnUNN7nr1xMKfqOhjp6m/vvT0xDRNxFLe0tjfbzn2NMEpm
	 0tKCbEC+oMmrBQFA6BQ4JxlOoR42H7jgL3XfZaY0UF/MtSMEL5Vqc54e5HeeOETL/N2Ny
	 loc3YVN4nyY30fwKSbkxcA69k/VwHXG43tHk+j6j3ZCwNJlaTaYw171kk3GXSxIJtsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nUSKFGl+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8862C606A31D;
	Mon,  7 Dec 2026 19:08:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nUSKFGl+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 041091F00936;
	Mon,  7 Dec 2026 19:08:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796670536;
	bh=PDlRwZq+Td6oIWCLYtEzKezPKwOVvBHjdQA88N++lKM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nUSKFGl+sLzOi7VA3Fai1nHs2UEGCPmNBfUf43wSTGHu2B3IB1bUCZAvX2qz2Zxkq
	 FAQMJmO6dmuKA0Yn3bDwTOAR82CZEGSjmdCEfJI3JSGDLr16JClRl6AWfz4G77/vMJ
	 PtU9dV0rEhF5oUReF/z7SiwFUEFPefKKzjWR5sBBO3ed63ecasYG+I86qi75colrrq
	 hIx50twAUepE4wo/5EY33Ut/ZbNMEPYEyyvqV4WgbUtGDUJ6yh+TO8QFviOD/4E1L/
	 1j2+xNIVXTTsnK3MB+huphvjvjm153h2zUjqGm0xGXbsYEk1rLHA0j9V3rLjJJ7ew3
	 j56hPs273WpPQ==
Date: Mon, 7 Dec 2026 19:08:51 +0000
From: Conor Dooley <conor@kernel.org>
To: Biju Das <biju.das.au@gmail.com>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org,
	linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
Subject: Re: [PATCH 1/8] dt-bindings: soc: renesas: Document RZ/T2N
 (R9A07G076) SoC
Message-ID: <20261207-unmatched-sharpener-68e5178122ad@spud>
References: <20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com>
 <20261207-t2n_bringup-v1-1-16d01baa330a@bp.renesas.com>
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="JE7Eu+FWNJGsjVvg"
Content-Disposition: inline
In-Reply-To: <20261207-t2n_bringup-v1-1-16d01baa330a@bp.renesas.com>

--JE7Eu+FWNJGsjVvg
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--JE7Eu+FWNJGsjVvg
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHQEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxcEQgAKCRB4tDGHoIJi
0s5FAPj1hpuRy4DrhT4NybPUXYOhwu/9G7hMhNYgcXHl6/q8AQCy4BV61K6uNQ/Y
Ur0j7wS7Vz+zBbP82t34KR+XvjzyBw==
=/Is7
-----END PGP SIGNATURE-----

--JE7Eu+FWNJGsjVvg--
