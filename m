Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671095;
	b=uoGXwBfzRE++XCrhyUz4tSKd7vOznbWuVWuotaKQ2mf89y0wcefdpfYismMK3YVT8SyF
	 LOxgy4yaXPuTwpbMCSVDn3gdOx73qQiS8JTCMnNMlOhtajpDtKHI5r4r2VSmsYSyWCaqC
	 tpJp24nXOY+mAy21BJ8amCqMwvxliI9j4knC9cdGHZqHOctks4L8HKUPI20OfqPoxupQ0
	 CAgnZ4Na+XBQQ3cwpqVsbVByBkhV5l9004XMt7a0gqZ7BMI8R+hNIW7fasZLV8XKQ91Qg
	 owS5NugoYvQRCa9igdikUIUQlVabCuJYWcEHFKJeyciExXlS3FoyiD+5fux1McJcHrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671095;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=VzLoB3Wsl7S21yTZ9J4Ry0b1xHF2pD4TW0m0q8KMwdI=;
	b=oxyY3DZIFU72/DXPObixfYGkbBdpxzvxOGyqrzCAJPvmGzAVjnr0+yZE5cJRSmEuOF26
	 KUYwJzH6NtVzQy/trQxuFqfRpXe/XVX4iaveRzoEbub9IApBcBnfiqssHp9M7D9NMczxr
	 xk5B7Lq2LJmTomYTZKBSV89yzgDrsNEuZIZ0nGUerD9riy+nxsWO7axVSkfTRz7EErW5+
	 ukZpaUnxHCB61f3aDtT8/9n4ivS5IRXhcfZ2RAldMC297P1yOBU+vuhh56Kkx0Y8B2JfF
	 A7C9Ey+tEVZO/qcQ1wr/2gFW96KFbxZcC2Ngl69sQlXsMfaWyEC/TRvCS4QzROKZNuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hi9G01Vc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66AD1606A32D;
	Mon,  7 Dec 2026 19:18:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hi9G01Vc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E38511F00936;
	Mon,  7 Dec 2026 19:18:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796671094;
	bh=VzLoB3Wsl7S21yTZ9J4Ry0b1xHF2pD4TW0m0q8KMwdI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hi9G01VcERHDxbHqaQZGAl13uw9WiXs+//NQjP/17H7YTxPt+urhZd8rHdALWIJj/
	 pu0jI4tW1LH2tCo3+w89YyQco2bpPu9WIBbKTWWoEisVlbMqHKpmXraJ5hH9AhQ2Yx
	 tDV0BgYEnj9W0GBqs30NPbhIKM3vUs5gRkwzBM0d7+yWX2b2jNf3wexd0edeL20VRo
	 kgl2ohTrBQw8Vs3nU/faPfpI+wZ5hWJbbGbFAd1kW9ReRD6SSeuEKAkyk3AzqcArMM
	 cMnB/brNAsoFOxvt/5hkIC90ylKj98JTLDiR/nC13dzl+IfCCEgpxW1tmPbnbVp3up
	 WnX9wZxToZrvg==
Date: Mon, 7 Dec 2026 19:18:08 +0000
From: Conor Dooley <conor@kernel.org>
To: Daniel Golle <daniel@makrotopia.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>, John Crispin <john@phrozen.org>,
	Songjun Wu <songjun.wu@linux.intel.com>,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org,
	devicetree@vger.kernel.org, Arnd Bergmann <arnd@arndb.de>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Subject: Re: [PATCH v2 3/5] dt-bindings: x86: Document MaxLinear Lightning
 Mountain
Message-ID: <20261207-pork-caucasian-fe09c8f68581@spud>
References: <cover.1796654085.git.daniel@makrotopia.org>
 <159bb135295a1b6f004ba81067d20d4ff19b5b9c.1796654085.git.daniel@makrotopia.org>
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
	protocol="application/pgp-signature"; boundary="Zldl8ISeuXos3T20"
Content-Disposition: inline
In-Reply-To: <159bb135295a1b6f004ba81067d20d4ff19b5b9c.1796654085.git.daniel@makrotopia.org>

--Zldl8ISeuXos3T20
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--Zldl8ISeuXos3T20
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxcGcAAKCRB4tDGHoIJi
0rx8AP9Ui5yC0ctlPjRcujEJnHWkiV7r+CysfQITR5pQfNpJoAD9Hh9pi+iT0S/4
3Vz5whoFUu/uEV8vv3EFs80K8l2Z4As=
=acBv
-----END PGP SIGNATURE-----

--Zldl8ISeuXos3T20--
