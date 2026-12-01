Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796166512;
	b=Mq9sjgHnr8A2hgq3BWdLc/JOmn+fETgM+azfkUoxm1yw2eqwfLkpIsIPdXP/m2LAakgJ
	 vQSggHgTmHvG9uGxMynQzu0cM63Q3OHtZbtF5wKyRxMMIWEpRkzmlGmDo4r85Obxty4Cr
	 QcUiveHykdmsb0h3qMWUPl5YnZ/rFT0/rwZbB3mG4UaWpMphNzEmdKu9Mt/zjjfxjMpGg
	 YMjQgfO698buuIu9rhgiq7vMhp5Gl2ot2tCpSVC1DWVDjW9f9dsAfKNHNOfFUo9eBt5q2
	 TmH0BXZuF36Z7OTt540pQZNcdhHfn4HaMvh2OWjBBQDh0blLTErtWO3Lgua6xnomc4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796166512;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=I5+EtboxWaOy2qWZ/ePS6sLoKG7fN6+d4Mgnu7loso8=;
	b=1cdpyc2lVLqH5kTPvNNCpkQgm2RL1J3VjXpeouCCHavEXVXgRuT6N55UM2s1O+Nkln5y
	 g3iA0ZpMc8PA1l2tr2CY3id8JFO/DFmEL4PEofVNOKQQjejBal9oYXz9MhahpZR2FBKfP
	 0oBstyqKP/td5Bvtk0dt5IESjvn1nPdAEpQI0EopH2fJW5jsEKuZpT4+vvnUb7CyBqouy
	 1R51MQbbpHMGciEQLy5VCPMq3EyjdpCHfdlsP95gf9t9z0PlDrzQFQ+tEsJAV1q/oMSxh
	 kJbfP7EYFJOO3Xp5HiM/m+H9DHiU8Cn5ZaMo5zx9zpo71Gf01FtX5Tw41yvKqS2LNfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AVUyle4n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A87E606A31A;
	Tue,  1 Dec 2026 23:08:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AVUyle4n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 348931F0089A;
	Tue,  1 Dec 2026 23:08:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796166511;
	bh=I5+EtboxWaOy2qWZ/ePS6sLoKG7fN6+d4Mgnu7loso8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=AVUyle4nI1ITnTFRDyExhY4l7MmZvRahs/jHAbD+CttUQtJcRA63+HsNsfSUEwx1Q
	 g9lg5t2/iBpjYcp5JBgv2uRUGk3aioqSelkt2LrfXCl6J0NM3Zbh6F/GVDHOkdqEs5
	 vCkObepjayPW8HYJ1PQwUd0Nuw+vreWcLlXoQirju5hG7ZgSON8PCodphlbLVGDgt/
	 SB4kgi86BeLjz+AV2eMBjhRgVHsz4+/EZq/ZP9xaC292XyWL0gx2FhnRJxd1LLUgsT
	 JWrR25dyBIZ8WpuE2f/bWg1Scqtcl7YAOpsWECOFawMbTS4O7jBJ8o2KzZLnzTE0Ud
	 0aUH+GNiApZjw==
Date: Tue, 1 Dec 2026 17:08:29 -0600
From: Rob Herring <robh@kernel.org>
To: Diogo Ivo <diogo.ivo.sx@renesas.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Thierry Bultel <thierry.bultel.yh@bp.renesas.com>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Magnus Damm <magnus.damm@gmail.com>, linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org, devicetree@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org
Subject: Re: [PATCH mainline-linux 2/4] dt-bindings: serial: renesas,rsci:
 Document RS485 properties
Message-ID: <20261201230829.GA476474-robh@kernel.org>
References: <20261120-divo-ssgrlpcsrc-2996-rs485-v1-0-a989baae3559@renesas.com>
 <20261120-divo-ssgrlpcsrc-2996-rs485-v1-2-a989baae3559@renesas.com>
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
In-Reply-To: <20261120-divo-ssgrlpcsrc-2996-rs485-v1-2-a989baae3559@renesas.com>

On Fri, Nov 20, 2026 at 03:49:25PM +0000, Diogo Ivo wrote:
> Reference rs485.yaml to allow standard RS485 properties on Renesas
> RSCI serial controller nodes.
> 
> Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
> ---
>  Documentation/devicetree/bindings/serial/renesas,rsci.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/Documentation/devicetree/bindings/serial/renesas,rsci.yaml b/Documentation/devicetree/bindings/serial/renesas,rsci.yaml
> index 85ebb3056066..9adc7878127d 100644
> --- a/Documentation/devicetree/bindings/serial/renesas,rsci.yaml
> +++ b/Documentation/devicetree/bindings/serial/renesas,rsci.yaml
> @@ -97,6 +97,7 @@ required:
>  
>  allOf:
>    - $ref: serial.yaml#
> +  - $ref: rs485.yaml#

This won't be needed as rs485.yaml is going to get ref'ed by 
serial.yaml.

Rob
