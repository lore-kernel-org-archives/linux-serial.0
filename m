Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663183;
	b=1WpI9wT57/y4YdrOhZdTvUmngog70f0cjP63tgCZeqaf6Z7Ulv5RocNJtT7tY51QV/Eh
	 8DBVqE1PVJUJkQYpU44GvLqpXCUdVKd6azIELjXRKRdEmsge2TPr0AfehsdCx4m3HGu/9
	 m8wIKo6PMMdS/3Ifooi5lwDmDzngT/H4NPUzUdZ/IfZ7sJF9dRl9pKaTdugzIsEsNvVhO
	 6HHZrnWCTLxvFEP94ZzeJuXGvsR9k/77se5EcVOij7cVsfKDzw1gckROzwBoJ2udoyhmU
	 PLGkd1fy0GB/QbcAXhG2rXPz0VlSn4ktzqd+YjHjX4NetsJPWX+WT8/8iZtmzBJRxSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663183;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=8G6svGEl7yMMGY7TPIKsXfaOFT5BbepZlMLJAgioipU=;
	b=3KhP5OcndHC7ubF4csAk5VSadP93+asY7TZc+FKw7sNGp+WiQ3saahI7qWAKQJopBZw+
	 1ItGZI3Sdgbw7bp3eBdX+3mS2rPo1ZKDCFPJQs/l8pmWB9Uuk9XtRlXonVZCC15X4C0wZ
	 acJaPhZfJzsFYt2XbGaZS5tKy0NrpDH+YFMdJIZEcIfRDOC9ptFJkD0AQ7Jkl+UDpBASj
	 MuAY0RvdqE12vUBQVCFKubyQDEpCUhYU6oraXSR6i4lUa4AwH/tNmlilAHJsLdDlEusxY
	 ZZ9QXcxSoTsnWtThozcRu4eLCKOmUXcQ6Ii24oyo6aICjB2/hmf2cjY9VNeNQKnog3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hjkYQOeJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26877606A321
	for <linux-serial@vger.kernel.org>; Mon,  7 Dec 2026 17:06:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hjkYQOeJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E89B61F00A07;
	Mon,  7 Dec 2026 17:06:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796663183;
	bh=8G6svGEl7yMMGY7TPIKsXfaOFT5BbepZlMLJAgioipU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hjkYQOeJVcBXExSI3sVa977kDukzVPLp6QteTJ8YWKYsBZpXQl3Ty9h3IDI4DRrdz
	 GsCpiKIk9C3Ptz81A0lf7Qs9t5uuJdAn1YXV5fGJV8C81AECPCaG0XXVtPrv3blbkr
	 w/r1Qi+FiY60rgA4SVT6IeAoy6t/R4idvsiBTz5WztKSUuU33kIBuApli7SH0+rZT4
	 oMH0k4m9zE+xsRrMlEcDt4NYY33jO/wtovW9blN8vUFUF/GKCfLLiqKxAFu+FCI7FJ
	 3rmNptAKNZ0xN1X0mKndFbL2s5e6194HtJ5ff6Es7JIL96dSESH1QHCArBIeuTaVBJ
	 0x8tUiaPFWn1g==
Message-ID: <sashiko-outbox-254545@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 0/3] Fix transmit handling on SCI/RSCI ports
Reply-To: sashiko-reviews@lists.linux.dev
To: "Diogo Ivo" <diogo.ivo.sx@renesas.com>
Cc: linux-serial@vger.kernel.org
In-Reply-To: <20261207-g2ul_sci-v6-0-0df23f74433d@renesas.com>
References: <20261207-g2ul_sci-v6-0-0df23f74433d@renesas.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 17:06:22 +0000
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 3-patch series:

- Patch 2: no issues found.
- Patch 1 ("serial: rsci: Enable transmit end interrupt in rsci_..."): 2
  potential issues (2 Medium)
- Patch 3 ("serial: rsci: Simplify rsci_transmit_chars()"): 1 potential
  issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 1 and 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-g2ul_sci-v=
6-0-0df23f74433d@renesas.com
