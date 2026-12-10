Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896355;
	b=vnZ43BJe00WV+TWzLF9rEFXqGV86m9MLKk6/DgQb0ghovwPhhdO+8UNmNfwhWLcqY5fN
	 zpbEIyU31PBecGkbSjwBYhJNY7ChnLWIBcVQfxnZcb2FlrfewurMqrSE6aVlc9VMz8ATP
	 JF7boI1Nbr3nw9EnHxCDl5y/YiGRlXadwVPuYvJYQIyTzSRghmxt4Ix4PDZiB1IkbtXDU
	 zFdq0dwqNlL7YPPEPa7XSMHKaUutihhk5oswIcT65k8vZ2Vp7YdkkAhSShlJQowg+zI0K
	 RG0fEjMxWPIBIu528Us1V66nzpALHsO5Q7wE7AoQnxZzc3wGlFt2kvM6WjO2yDYwnqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896355;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=dTgyXW5Lq8tk+T+M1ISwIiadUb5InQaCEcnyLq2IXLk=;
	b=04KRuZIkiLnI5YUBJDk4MPnD9hBznYXxSCyo3OLJ3/sJFTvln9zlwsDKygvOAYbsKbyU
	 Yq7VOnRo3nuJNp7C6YSwefTN/JftO2KhEkjBxHZT6z3R8u3qE4kh9B+mqGDjuEsIuDGS8
	 Ib3qnodZaaCFsg/QLAYok+oy8lMBuU862Sr2NMwgQL9BkOY6DmVTt7I2J99du09oZFied
	 xIQH6n73lLPQyXwvQLd05Rym4Sn4tvhucZl22niSJoAAZwdGk2t8z83ERjYrOnQaQhGnd
	 lvfX7VMbCMxnnqBnvNtcVJiiNwZWqdPs6W9l/HkCYjTV6a6oefWEFHU4ntk3E8bYn8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ozYGpLL2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id B89C0606A31A;
	Thu, 10 Dec 2026 09:52:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ozYGpLL2
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 5ED581F00A06;
	Thu, 10 Dec 2026 09:52:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796896355;
	bh=dTgyXW5Lq8tk+T+M1ISwIiadUb5InQaCEcnyLq2IXLk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ozYGpLL2K6Ic6Hb9JpaoOycyKk8v4j/FoEg8o9bGCQ2Y7ofxQmoQLQ2WE0u3b6AZj
	 WjyxU8dKmv8bFYmTzTpkNjo+BcX3tqNLE6Em7MaPxJqTZQgDq5tUD4ndUCmWWpPmcv
	 QX4lp4++jMvMgtEVHE8w/vL/bWBdWlijdT7ovR9GK4LI0DWt159dumalr09Ul/OHyh
	 ZI/5KtppqjefurzdfAW9XQmQ/HoNq2qlpmtNyuVQCURLJolvsNrvJLpGlKTTHvGBXq
	 XN9/4s4hwpY6kOZLMM/II3jYnZ+4tRCF0RROT8P98kYZU+y78iQi7u58aWoUI1mSyp
	 VWENBLHGkFTJw==
Date: Thu, 10 Dec 2026 10:52:31 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Yadu M G <yadu.mg@oss.qualcomm.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Praveen Talari <praveen.talari@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-serial@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v3] dt-bindings: serial: Add compatible for Qualcomm Seca
 SA8787P SoC
Message-ID: <qlfwmef6m2dq7wnog23oyqn25f5lqhdhio3wmnfexiwkqkz57o@otew3r7box35>
References: <0ad61e54ae14ecf042b85bf073f28f22dc9730ce.1796844750.git.yadu.mg@oss.qualcomm.com>
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <0ad61e54ae14ecf042b85bf073f28f22dc9730ce.1796844750.git.yadu.mg@oss.qualcomm.com>

On Thu, Dec 10, 2026 at 01:02:30AM +0530, Yadu M G wrote:
> Document the QUP GENI UART and debug UART controllers on the Qualcomm
> Seca SA8787P SoC, where they are managed by firmware over SCMI and are
> compatible with the SA8255P controllers.
> 
> Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
> ---

Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
