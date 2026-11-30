Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796055482;
	b=n8wVSpNmQifRGGHMP5YbMuDpV5KrnQP7HXDM0iZNiwRR1wjuxGtjU1GkcD+92vudB3Qc
	 XT7BpXCNblcMPcAnnaHFpPNy+dwD8KGiSS2z33oFTSQt0khfMBfyBwBHN3T4gSu68+/DZ
	 1NQplanN/PB9cqUkzagehDR+vI7psHLm2yH+dFTX80bqN+ULXoX6A44GncoSBVyaPeOU7
	 16/VpFwAdBDvs4jg3bZ0zqtiQmmPgpoUY+KBn5Cda+x7+GWg09cNVW4/LZ2P8wJv4/Q4d
	 ul8KkaO3ihls3chZwaV/S/73ehVD7hO5h4tc1Lw4//1ezRyTSA5hgxU1OtljXM91lbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055482;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=SQLonTyVZPpYg25WZILYzs5OeWOj/oifS9EZcgAWt1k=;
	b=LgNuQVvIVUGoNTeOncJ0oDlXs6E7V7xXgthu3/Rn2XVbd8GMdLOoYuUIJumRA5yE7D5Z
	 ob9ZOvRj5rsIWBUD4/vc/nT4WaH1Z8Yv6GqZJZEVW15RZRHQb3ttCutYRh9g1oXhklWHv
	 tWPw/JApciiCdEUbelepYU/F3/z+sdOUOqnpVxpHza+i6AFcY9nN9hvigbgecRjec44Fn
	 mv4Gs4eL8a7u+hcQO82CYexFn1sGkng7l6GBGugLWN5US++zC6kivEQnFOxGs6tWgcNdC
	 R8c7/N7PrgfHWnIBAPh/3iZkraawo7D67ShFCRTsBlRWH7FGgw6C2S7JYzgFU6KABoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=gHc4hb+X;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3F44F606A31C;
	Mon, 30 Nov 2026 16:18:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F44F606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=gHc4hb+X
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id A462E1477;
	Mon, 30 Nov 2026 08:17:58 -0800 (PST)
Received: from [192.168.178.24] (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id E52873F7D8;
	Mon, 30 Nov 2026 08:17:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796055481; bh=0rObJMyb/L9/xzuUdTEL5Pf+qOPs7GBgOFjbNgItEYI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=gHc4hb+X9jfcCJY37jwkoLGg8Si2mohEtFD3JaolnjH9Gf5dK7mrbfU2UiztRfDFO
	 SBecV84uLyduiLEAVWj1JH1w+3caFaaN3GisjSI+BGQqBASgvnTkjECXosE2l7Olgo
	 gYHRGuxlhIVZaHBx+CPyRKMOHqxt9ILFErSse2M0=
Message-ID: <a101d9e1-2844-4a6c-9acf-0ed622b7170e@arm.com>
Date: Mon, 30 Nov 2026 17:17:57 +0100
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/4] dt-bindings: serial: snps-dw-apb-uart: Add
 Allwinner A733
To: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
 linux-serial@vger.kernel.org
Cc: gregkh@linuxfoundation.org, jirislaby@kernel.org, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, andriy.shevchenko@linux.intel.com,
 ilpo.jarvinen@linux.intel.com, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-sunxi@lists.linux.dev,
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Samuel Holland <samuel@sholland.org>,
 Enzo Adriano <enzo.adriano.code@gmail.com>,
 Conor Dooley <conor.dooley@microchip.com>
References: <cover.1792439398.git.vinicius.eduardo.pedrosa@gmail.com>
 <09f3a181436e6f19317224e583c2fdaa787797d7.1792439398.git.vinicius.eduardo.pedrosa@gmail.com>
Content-Language: en-GB
From: Andre Przywara <andre.przywara@arm.com>
In-Reply-To: <09f3a181436e6f19317224e583c2fdaa787797d7.1792439398.git.vinicius.eduardo.pedrosa@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi,

On 10/19/26 22:06, Vinicius Pedrosa wrote:
> The Allwinner A733 UART is a DesignWare APB UART, but it needs
> SoC-specific handling so the driver can avoid stopping its clock during
> termios changes.

As mentioned before:
Regardless of any issues that we may need to address in the Linux 
driver, we should have SoC specific compatible strings for each SoC 
anyway, to prepare for any quirks or bugs that might need fixing in the 
future.

So my only reservation was to use the opportunity to add more strings, 
but in the interest of time, to not block the A733 DT upstreaming, let's 
just go with this one first.

> 
> Add an A733-specific compatible, with "snps,dw-apb-uart" as the
> fallback.
> 

So regardless of the rest of this series, I think we should take this patch:

> Signed-off-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
> Acked-by: Conor Dooley <conor.dooley@microchip.com>

Reviewed-by: Andre Przywara <andre.przywara@arm.com>

Thanks,
Andre

> ---
>   Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 +
>   1 file changed, 1 insertion(+)
> 
> diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
> index e2ca126d58ba..532392dd54cf 100644
> --- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
> +++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
> @@ -60,6 +60,7 @@ properties:
>             - const: renesas,rzn1-uart
>         - items:
>             - enum:
> +              - allwinner,sun60i-a733-uart
>                 - anlogic,dr1v90-uart
>                 - brcm,bcm11351-dw-apb-uart
>                 - brcm,bcm21664-dw-apb-uart

