Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798884081;
	b=XfC5+ONBucaZNXMauazc+aHdULCoUdzebO+Cy2lJPjlijIPJUgzSnANXemFDbc/c8akf
	 LTrjRmGHas8ln1N5s2TRZFIxNxAiAK7D4X190toW+nCbhtduesqE1wpDUDSyRRyG77NaD
	 t6wJZ50cM6yKSOFPl07P69Rx/vFdvsBkZE6U5hkt4CpfAYBfylqTx7myog/rIMwmyn3Jt
	 yK8g8YAQxGkh3TiuGc0T/1x2/i2S7acA1iJTCmjasibksJgiV/wqILepxwS2oTJ2B7dlz
	 XUCOLvQY7yyyHnnDKWmFTZO8cuFLOAhatividkqBHUlcbER2YpDV7KwMvbsLjuJLYNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798884081;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Xa3yaVvccNtC0c2FLHpCCPHlYT57pwyXCVgugCOBlVo=;
	b=NwTXBFkDm4PGdylf10H8n40ZvZev5m79Gq6If7LABEgXSYczQYxLLnzPfJhazJSO2NZD
	 3bLh2j2Uh+6DDZXTS3etY+g1rhvkVE7bJgxAXclYVcneFswWboM4b3crNNmpgH3NN6MqY
	 YcG5/pMfX7LYX36wrn3pMW0aLSZbZRZVL5sJE/pWSYAo7nQhOuknVsD7/XVXI2j13V3l9
	 ww7Xf2FAI6bIPojeuFEf9iM/qLnZECuAil/dYlObkcl7SyebnlgLHBMFN5hy7T7hvIzzs
	 HsnPyIJuDpejnx4KsUW/DR12qfp9uO7H7PB29ziydM/4XAfE7s4wcQQHGODUxmh0a8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hpUCWbZ9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26421606A31F;
	Sat,  2 Jan 2027 10:01:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hpUCWbZ9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A85B1F000C4;
	Sat,  2 Jan 2027 10:01:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798884080;
	bh=Xa3yaVvccNtC0c2FLHpCCPHlYT57pwyXCVgugCOBlVo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hpUCWbZ9er3HSQdBlCUqPrYgnxhk8eqepJ3rZSLrTkXDpEL9i46tDngstLY5BEC61
	 LzVqlLRAUg8D9htZ1bzfsG2dBwUOZC1TFcvSKIxXJ/zlf7Cc/w0yyQcwdfzTe/V3Zn
	 tTxlz9/yX+UBDN0fBB5lFg7LEuo/FSfpsnK45fc+kDY6JNtyCJR1Q8Za6NvgQ1xJD7
	 wW+oW0bj7Yg7FbszCB9IOa/7nmWMvV7bSy8cUXDcDeBYzyO/lz92jwz3fMxOPr61iR
	 7e0UTMvK+tuxDiYReM/cM+YnhXiyLtbRkoTRzk2pkMRTyJbw58LX3n7o48UV71wPXO
	 4OJGsqr3laZ/w==
Date: Sat, 2 Jan 2027 11:01:17 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Erik Inkinen <erik.inkinen@erikinkinen.fi>
Cc: linux-serial@vger.kernel.org, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Rob Herring <robh@kernel.org>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, linux-kernel@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, 
	linux-mediatek@lists.infradead.org, Jiri Slaby <jirislaby@kernel.org>, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	Matthias Brugger <matthias.bgg@gmail.com>
Subject: Re: [PATCH 05/10] dt-bindings: serial: mediatek: Add MT6763 UART
Message-ID: <20270102-neon-adamant-boobook-19d39c@quoll>
References: <20261231-mt6763-initial-v1-0-5511d03af302@erikinkinen.fi>
 <20261231-mt6763-initial-v1-5-5511d03af302@erikinkinen.fi>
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
In-Reply-To: <20261231-mt6763-initial-v1-5-5511d03af302@erikinkinen.fi>


On Fri, 01 Jan 2027 01:45:57 +0200, Erik Inkinen wrote:
> Document the MT6763 UART with the MT6577 fallback so the existing 8250
> driver can handle its baud rate generator and register layout.
> 
> Signed-off-by: Erik Inkinen <erik.inkinen@erikinkinen.fi>
> ---
>  Documentation/devicetree/bindings/serial/mediatek,uart.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




