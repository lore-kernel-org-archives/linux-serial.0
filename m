Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796160091;
	b=It3zDoxKiGqXwLxIfu4CUKw5Uqi0u5bR/hX8/FF2UXT6YwiCs/tJ2bZDO3JFFjTNfRiB
	 Hm5JTz9Jx8DpUYktbCAh6zz/AEjl9CtUBZ0htZ068h9uisR+EkNBW+4FwWlkY4L04H3s1
	 OUHOFJS/Dd+gydxvsKGAr0HF2xpaeaHOjSInW998ZUNDV/AYK57JwfA3HUZUQ/gCqdUh6
	 Zkyj7HXpeGba69MFC+f6t1GFdtv3suqfaA3cx6c4Pi1P9QUi29ZTN1Cr7GTyvtjyKNUq5
	 SScw9DQ6vL623R/+eNEykrMa6N3lPSmupgfjBt5W2FqjitS4hQAgR/ShR4+nwIQROzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796160091;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xD2awqU8fZYDX3FaVp/Kif/qPmMZOim3ZeBpzr4Te00=;
	b=SyBlt4Sgk1sWKmH5XO6/XtWr469TyLlxHG3GrSwtK6dAGn08X7SDXZrAUnNYEP4iOnXT
	 hIegklrtP+Lc3Q9ZDv10zAG3D9xZ+7ScccH1y1hY0jpOuNuTrR3u7klqeRr8Nm3JZROaO
	 R+s1MXGPFJpRECavUqWMa4sAg/ZCAn7T3NiaXPebJJiRfbP975ddwFn4SoMfEuNJe1M8N
	 2wABzk0RAnq219e5zGuxe/q1yE4a/hWQqUb1oy+WGO+5r1TIE5Ttg777P0GINRdx+wi0K
	 rEr7LLn2L+k+xLsEG6WYBVkysUk3zTrVK5qNwbFf3khPLrVJVCeIIb/XELyGyGhpuig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=zQDEJ07D;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 426D6606A320;
	Tue,  1 Dec 2026 21:21:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 426D6606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=zQDEJ07D
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id DFDC64016A;
	Wed,  2 Dec 2026 08:21:18 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796160078;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=xD2awqU8fZYDX3FaVp/Kif/qPmMZOim3ZeBpzr4Te00=;
	b=zQDEJ07DB1+JsMPymSbzrsDsUqQFAoAeuCY/DU86Rj4PzETI0gEgzZohFrAXV79RJQefdf
	rKBeq2em+fFy+YNWtPwfPY03bYRdRXpy/anKC2WuL51o9Yc7dm6pgCJuPVI4bKq45lqlsU
	QniJUPsZ/PAMNafh6cByJkTHjr5QX3f6O/SQxpvZo+dzNchVYt0zGqkNp7+3N2fJXD+WvM
	IcR96ZHNGejFfc0rKw+txWLMOl91qgOpn1Leb0E3ZvW31qrpmKN7dJ1H5wjVpEBnDrOz8K
	tjD3LWRg3AKtEA6s0CRNu28whEoWzKHQvqXJ4K8JG0yhvhrSLS5zj8PhHRuSzg==
From: Alastair D'Silva <alastair@d-silva.org>
To: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
Cc: linux-serial@vger.kernel.org,
	gregkh@linuxfoundation.org,
	jirislaby@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	andriy.shevchenko@linux.intel.com,
	ilpo.jarvinen@linux.intel.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	Andre Przywara <andre.przywara@arm.com>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	Conor Dooley <conor.dooley@microchip.com>,
	Alastair D'Silva <alastair@d-silva.org>
Subject: Re: [PATCH v3] dt-bindings: serial: snps-dw-apb-uart: Add Allwinner A733
Date: Wed,  2 Dec 2026 08:21:18 +1100
Message-ID: <20261201212118.1769978-1-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201105034.19895-1-vinicius.eduardo.pedrosa@gmail.com>
References: <20261201105034.19895-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Tue,  1 Dec 2026 07:50:34 -0300, Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com> wrote:
> The Allwinner A733 UART is a DesignWare APB UART, but it needs
> SoC-specific handling so the driver can avoid stopping its clock during
> termios changes.
>
> Add an A733-specific compatible, with "snps,dw-apb-uart" as the
> fallback.
>
> Signed-off-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
> Acked-by: Conor Dooley <conor.dooley@microchip.com>
> Reviewed-by: Alastair D'Silva <alastair@d-silva.org>
> Reviewed-by: Andre Przywara <andre.przywara@arm.com>
> ---
> v3: send the binding on its own, as Andre suggested. The patch is
> unchanged from v2 3/4 and carries the tags given there. The driver
> patches wait for James's divisor fix [1].
>
> v2: https://lore.kernel.org/all/cover.1792439398.git.vinicius.eduardo.pedrosa@gmail.com/
> [1] https://lore.kernel.org/all/20261027-submit-serial-8250-dw-divisor-v1-v4-1-41714a75e15a@gmail.com/
>
>  Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
> index e2ca126d58ba..532392dd54cf 100644
> --- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
> +++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
> @@ -60,6 +60,7 @@ properties:
>            - const: renesas,rzn1-uart
>        - items:
>            - enum:
> +              - allwinner,sun60i-a733-uart
>                - anlogic,dr1v90-uart
>                - brcm,bcm11351-dw-apb-uart
>                - brcm,bcm21664-dw-apb-uart
> -- 
> 2.43.0
>

Tested on Xunlong OrangePi 4 Pro V1.3.2 (Allwinner A733) using the
"allwinner,sun60i-a733-uart" compatible on UART0 (2500000.serial, ttyS0):
- Transferred 2,096,508 bytes over ttyS0 at 115200 baud with echo enabled
  and verified an exact CRC32 match (97c6ee5d) on the board.

Tested-by: Alastair D'Silva <alastair@d-silva.org> # OrangePi 4 Pro
