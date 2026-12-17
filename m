Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535762;
	b=pXHLs6j7OhFuojICd8PsX0TaS8JilTbT9cUJb6i9tmLxmRX8o78wiys16Feb/283ZAL1
	 DoxbKCsAkj+EIDaxOI0GbkYEa3Q1arL+ywTh3HB12zaV8TY/ffqSsrlkMS9qB8FQOYKFV
	 PzaBt8tyL+dW0bdmwNndb4aJ3zGu82BEcIObNMaVeUYpdBD69JtKGyw+Rq8PzHGOf6Kdp
	 aPfxpkPHWhKfhaV1jkU+wP5xd5oKRvBYOLFVaq630XgB5JKcBdi4MzeguI+ifngc+FxKK
	 PdQbtOZnxf+Pz01ybVrkJ0NuqxYyeT+Db/cLAdIBz0Jl43HcmbVgVq5kbAXhbe1p8Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535762;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=M8gY1aEn9hnSmpspxsELAWWYUOBzqyI07IGKh+Z240A=;
	b=QVlk/UVJHSp/frgO3Wu1fQDcLQah0jrJ3jWcN4iVHzqRiP1LRMuxbq3Ov/kvEpueABr9
	 kRkVCjKZO1W1gzRS5BOix+zSbHd9uclBDXWHQmGssS7sInQULxUREPbwS4cWjkUO1W1t8
	 rbF0+UOk5POGGOSYzAiMg7pROHMPFcu3vzE15tG20d8z4GOhZsILuAnx1VeXW7gx2/rsI
	 /L/E8mlotTcNbhktovkfiIMMkeOdN3UpnuFA9TEwdQqu3dHgmpBpdyHHsD3os0mZsvI4M
	 aqOGOBkrk7jRbdQD2bnP/oxg4xy7VPLYlRereRZx9R7Ah7d54bDjpEmy+3hRxOH6sqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PYKP6BwW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 425FF606A68D
	for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 19:29:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PYKP6BwW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E7CE1F000DE
	for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 19:29:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797535762;
	bh=M8gY1aEn9hnSmpspxsELAWWYUOBzqyI07IGKh+Z240A=;
	h=References:In-Reply-To:Reply-To:From:Date:Subject:To:Cc;
	b=PYKP6BwW4EXRI5b9e0noNpuKVdlRG9esJHbylPmKwtPH82bSaqgpuDl0H7JfdIejW
	 AFnOHlZb4GTNAaQh/p3mYZqaQsJ27BUFjGFdXrTfCEMUI5AWRxb0PB0wUTmDzxvFpW
	 OhbnaArfNBXzV20zKRggb6CmS0nc1Sq22+gSfVB2TEVDEhcizMTQWrwZXOCWDfJ5tY
	 xmmS4n6MW9bzxeTW2uK8M84CqTofbWbJ2+cTp6gLNRP94w5DWVkr7W1UyHszWB4RmV
	 GM47OFA/nywNyv1mUlxwl/fmrXcyaN/VqAoJQ08wZdSFKL/uuR1yF76Z0WTE5WzZk0
	 6nJVePtuJVeRA==
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3b2069b8551so10832591fa.1
        for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 11:29:22 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHPnMdN1lL1LjXZRQRUG5Yh859fy5SHDfp+048ifJ5zfmg1tJpDDSM94UDsMUkXqkHz8SPIkDipcTnKRCw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFNFO19XbKhZUTjtHOXYc16zWS4VJ5NEP6hbfwLpa16wGs5Yt23
	7WwLms4b81Abg2RNw/IewQ54Ulsa9h9eYbA/9dgd3G8d3/Bk1yzZm3nwoZb1d02lB3IcahyvfGE
	8Vz6oBvAouzrs8ICbWxK1INc3307lafE=
X-Received: by 2002:a05:651c:4417:20b0:3ab:3bf3:1606 with SMTP id
 38308e7fff4ca-3bba63c83a3mr5773811fa.24.1797535760609; Thu, 17 Dec 2026
 11:29:20 -0800 (PST)
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217-submit-h616-uart-fifo-v1-v15-0-61903c94db4a@gmail.com> <20261217-submit-h616-uart-fifo-v1-v15-6-61903c94db4a@gmail.com>
In-Reply-To: <20261217-submit-h616-uart-fifo-v1-v15-6-61903c94db4a@gmail.com>
Reply-To: wens@kernel.org
From: Chen-Yu Tsai <wens@kernel.org>
Date: Fri, 18 Dec 2026 03:29:07 +0800
X-Gmail-Original-Message-ID: <CAGb2v67wHb7FO5Vdg+G0o7N=HLtPY5+5A6w_G==1CB8b71Djqw@mail.gmail.com>
X-Gm-Features: Aa3M54pt1U7rlnTNVf6SMZoeusmH44lxF2A-VsavmZjfwPsDredfx8ZEZYekQ00
Message-ID: <CAGb2v67wHb7FO5Vdg+G0o7N=HLtPY5+5A6w_G==1CB8b71Djqw@mail.gmail.com>
Subject: Re: [PATCH v15 06/12] dt-bindings: serial: snps-dw-apb-uart: add
 Allwinner H616
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Benjamin Larsson <benjamin.larsson@genexis.eu>, Christian Marangi <ansuelsmth@gmail.com>, 
	Angelo Compagnucci <angelo.compagnucci@gmail.com>, Crescent Hsieh <crescentcy.hsieh@moxa.com>, 
	linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev, 
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Fri, Dec 18, 2026 at 2:58=E2=80=AFAM James Hilliard
<james.hilliard1@gmail.com> wrote:
>
> The H616 UART has 256-byte transmit and receive FIFOs, but its DesignWare
> component parameter register does not report the FIFO depth. Its optional
> register layout also differs from the generic DesignWare integration.

I had my coding agent go through all the datasheets I have and also did
some testing on the boards I have. It seems that the H6's and H616's
UARTs are the same. So this generation should start with H6:


  "allwinner,sun50i-h6-uart", "snps,dw-apb-uart"

  "allwinner,sun50i-h616-uart", "allwinner,sun50i-h6-uart", "snps,dw-apb-ua=
rt"

I mostly mapped out the basics for all the SoCs for sunxi using the
datasheets. I'd prefer if we have a bit more time to do all the SoCs
together, and not have to have awkward ordering (in terms of the history
of sunxi SoCs).

Here's what the diff would look like based on the current information I
have:

diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
--- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
@@ -51,6 +51,30 @@ properties:
   compatible:
     oneOf:
       - items:
+          - const: allwinner,sun5i-a13-uart
+          - const: allwinner,sun4i-a10-uart
+          - const: snps,dw-apb-uart
+      - items:
+          - enum:
+              - allwinner,sun7i-a20-uart
+              - allwinner,sun8i-a23-uart
+              - allwinner,sun8i-a83t-uart
+              - allwinner,sun8i-h3-uart
+              - allwinner,sun8i-r40-uart
+              - allwinner,sun8i-v3s-uart
+              - allwinner,sun9i-a80-uart
+              - allwinner,sun50i-a64-uart
+          - const: allwinner,sun6i-a31-uart
+          - const: snps,dw-apb-uart
+      - items:
+          - const: allwinner,sun50i-h616-uart
+          - const: allwinner,sun50i-h6-uart
+          - const: snps,dw-apb-uart
+      - items:
+          - const: allwinner,sun60i-a733-uart
+          - const: allwinner,sun55i-a523-uart
+          - const: snps,dw-apb-uart
+      - items:
           - const: renesas,r9a06g032-uart
           - const: renesas,rzn1-uart
           - const: snps,dw-apb-uart
@@ -59,6 +83,13 @@ properties:
           - const: renesas,rzn1-uart
       - items:
           - enum:
+              - allwinner,suniv-f1c100s-uart
+              - allwinner,sun4i-a10-uart
+              - allwinner,sun6i-a31-uart
+              - allwinner,sun20i-d1-uart
+              - allwinner,sun50i-a100-uart
+              - allwinner,sun50i-h6-uart
+              - allwinner,sun55i-a523-uart
               - allwinner,sun60i-a733-uart
               - ambarella,cv75-uart
               - anlogic,dr1v90-uart
<------- cut ------>



> Add a specific compatible to identify this fixed configuration, retaining
> snps,dw-apb-uart as a fallback.
>
> Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> ---
>  Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.ya=
ml b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
> index f380cb0237a9..35555f3bd309 100644
> --- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
> +++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
> @@ -59,6 +59,7 @@ properties:
>            - const: renesas,rzn1-uart
>        - items:
>            - enum:
> +              - allwinner,sun50i-h616-uart
>                - ambarella,cv75-uart
>                - anlogic,dr1v90-uart
>                - brcm,bcm11351-dw-apb-uart
>
> --
> 2.53.0
>
>
