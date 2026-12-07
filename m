Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670877;
	b=vAU+139XDaZ8UrQJUSrVw/RsT9dTY9A+N/2lBKvcmYusU4kL08adLhJ3lGWkIpVJN17o
	 /2/1DTXoHxROe6jt0z6SB1Mv4Dq7X8or82insy+So4v2ct3D4T5nrxXBLn0SJzOr49mpK
	 kUhA3Q+jy75Nq3F5TBoPxWyFWG/45nDV8THlwxkBJZlWxVB1hwGO018jAkdhMhbWHLBV4
	 yXd4+1AOp+nmIPXqO0izVgI1d7GSP4Ju0HpFKVimRyoMf/gMiC+USvWpqvZy66ObQQIzf
	 YMAmxVWnHp+a3QwZZ+q9hQrEPncyn/pwpUrxkAgNVZ6u4WSzHxwbeECccGmbCGLaP1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670877;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=PvvIDvMlNl1JxNbQSIHeq5Alo96rzeSltLFuw59+WaE=;
	b=qDNHyLdmzBKBpORtMURN+fwKBrfAV8kX5RL3RQ/6MUl6mljpoqT+fdAFekNLliq79uCD
	 VWxdWTAWL6Xyds33w1ME4MSJhhR7qpN80vj153W3cO+yte5HJ67nALXaPaAqlre6kCMlx
	 lm4VRoLz+qYxFLvj8wp41udcuherbWJ2+yvLNeFmKy2EvrwtOQztkUnXMgxMjhgUo+5Lq
	 MOUfidWJe8tTkX7VeiMHbue48rnmaZRsO7Q3PfDHbaBhqVaKet1BpTrqsPJHMkSUn5T5R
	 IMNBAvwn8MbkkDdS7iJ2sihgo29Yl0aV3iSU3PkEy4NlLCgA2ML86wteMjn6SOzOg5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bAW0DOXP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9F69606A31D;
	Mon,  7 Dec 2026 19:14:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bAW0DOXP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CC711F00936;
	Mon,  7 Dec 2026 19:14:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796670877;
	bh=PvvIDvMlNl1JxNbQSIHeq5Alo96rzeSltLFuw59+WaE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bAW0DOXPRBs4TVloHVCurgZ+/cNL6ivIp4YDIvVnjvPrnU9jfrMOfSt0d7DCUNr26
	 UVNtbHbrqdU6PI9JNSYwhvC+YpncnP4cBLP06ZDxDeNTF8gKJn5Uy37gWI37TstBzb
	 oKob3qS5xjD6reJHSGXKEv6IeciRCUp9M/CwRSEpBOno4oVXaV2NvgzOC8g2YgJmgs
	 5YHs3T3bbUQcsqLhyNA7XXbcH7By7XZe5MLlIi8YesIHy/2pTfVq0xHgO2R5cJTmIn
	 LaVmPAwui2ZFJISrPOoYXrn7gi6Aq8Ppjlw5HvJketJPVHGeZigHWfcBv+9c50vTZq
	 z0WJzZRPFY+8A==
Date: Mon, 7 Dec 2026 13:14:34 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Binbin Zhou <zhoubinbin@loongson.cn>
Cc: Xuerui Wang <kernel@xen0n.name>, Huacai Chen <chenhuacai@loongson.cn>,
	Haowei Zheng <zhenghaowei@loongson.cn>,
	linux-serial@vger.kernel.org, Huacai Chen <chenhuacai@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
	loongarch@lists.linux.dev, Jiri Slaby <jirislaby@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Binbin Zhou <zhoubb.aaron@gmail.com>
Subject: Re: [PATCH v2 1/2] dt-bindings: serial: 8250: Document
 Loongson-2K3000 UART compatible
Message-ID: <179667087369.2489239.7372148223767502097.robh@kernel.org>
References: <cover.1795761142.git.zhoubinbin@loongson.cn>
 <c429fd68b6c08e3bf4f9af2bbed40c699cf205a9.1795761142.git.zhoubinbin@loongson.cn>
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
In-Reply-To: <c429fd68b6c08e3bf4f9af2bbed40c699cf205a9.1795761142.git.zhoubinbin@loongson.cn>


On Fri, 27 Nov 2026 14:53:42 +0800, Binbin Zhou wrote:
> The Loongson-2K3000 UART does not require MCR/MSR signal inversion,
> unlike earlier Loongson UARTs. Add a dedicated compatible so the driver
> can distinguish it from the existing Loongson UART variants.
> 
> Reviewed-by: Huacai Chen <chenhuacai@loongson.cn>
> Signed-off-by: Haowei Zheng <zhenghaowei@loongson.cn>
> Signed-off-by: Binbin Zhou <zhoubinbin@loongson.cn>
> ---
>  Documentation/devicetree/bindings/serial/8250.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

