Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798884583;
	b=gS4L86V6Cb238IuPiNmqK72jK3Dm3TOfEsE8T6moD7Z7Fd5aBo9Rhy4fsYcOMyieMw1C
	 vEAZ08L7SHroGYgZcW70Ibjd1lhDVIKidjy8MMF2WrDMJjf5PU7XVFissHgbpziLZvcC/
	 saOD+7jo8WyaftshfKotWaxnH5N9VI+Zv0WlpYv1OY7gW3a14UyWp5iTXUAEeA7XYZoR7
	 9NaGvdrkmZtqdlUakwUCs8cQtuEEc6MrPr2usqsfjPAN4dv0kHz/4cakZb1slk092i05E
	 1iexjcNX1SdJEoRgWLw0cJHkJaCKYklzG4MuGG8rZH9vsG6Y7icsEincBP6g+gKDCow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798884583;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=fyhbVnED6vMRqVrDUOm47M4ZMVXQHUx1M7m3WJiFvGE=;
	b=D60lJa2xAbhVagM+4GzgSDxgBRzhBFRKkaB16vKSspaXlnOAtVualKbY98juJ1CxtpnS
	 Zg6oNj8pdlJtyQXpC969hCb21nz+wmH71SxSNHE3+8Q9sGM0fcekuI+41KSDDOImX5R4P
	 NN7ZkQ80aBcvzPcqdIuqZbr/bBNmdcMYrfUry++OOW+Ep27d1O+baYcesJqiKAxHZpyG4
	 /FrCbPQqgWTT/oYNyc9cUogKjPmO0QnjEhG/oDSjOnY9p5DyjHJ+qbjL/Mxdsr/vbo5Eq
	 +kJqt5ym/yGFtwdpImWj2c15OizTOpd17M8hpeoEoOArLakZhUY9PgjwB0wsm8mFTSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RC4GIlMX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D980606A31F;
	Sat,  2 Jan 2027 10:09:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RC4GIlMX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 245D51F000C4;
	Sat,  2 Jan 2027 10:09:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798884583;
	bh=fyhbVnED6vMRqVrDUOm47M4ZMVXQHUx1M7m3WJiFvGE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RC4GIlMXxR2flBeIn/uZzB35T4/wdGS5WqI4luI7xeY0/mwBr1vz5ITnTOq88oySC
	 4goiXMbOrxNJONf+Nii7W4YS60Y2FChLwgqtS1J+ijMxKEm9dyid/9FOSfm1L+p6vN
	 2Re6/CV7ISqzSkbuYJ+S/bF8hVeP2u8HkpGhLOvEsgFsMGXdxTt0dkg/+7ZoFu7+Dr
	 bsRhWL+q7PAvesz+8jt1s0NgonK9qmAx2E79CpSdiuEiKunEkGc3aRUwomCQbef7AJ
	 L/z+5enK+W2XqclHtBsX158XU2791EAzDkWudMKU4cBEXTbCzx4cf5HC2f9CqzcRmg
	 EuJdI+/tg0FQA==
Date: Sat, 2 Jan 2027 11:09:38 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Erik Inkinen <erik.inkinen@erikinkinen.fi>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Jiri Slaby <jirislaby@kernel.org>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Conor Dooley <conor+dt@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
	Rob Herring <robh@kernel.org>, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org, linux-serial@vger.kernel.org
Subject: Re: [PATCH 3/7] dt-bindings: serial: mediatek: Add MT6877 UART
Message-ID: <20270102-tangerine-scorpion-of-debate-b2ccda@quoll>
References: <20261231-mt6877-initial-v1-0-f92ca163cf21@erikinkinen.fi>
 <20261231-mt6877-initial-v1-3-f92ca163cf21@erikinkinen.fi>
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261231-mt6877-initial-v1-3-f92ca163cf21@erikinkinen.fi>

On Fri, Jan 01, 2027 at 01:54:21AM +0200, Erik Inkinen wrote:
> Document the MT6877 UART with the MT6577 fallback so the existing 8250
> driver can handle its baud rate generator and register layout.
> 
> Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>

Send one patch, instead of four or five different patches for UART.

Best regards,
Krzysztof

