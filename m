Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237755;
	b=Fo0anD9kar/GEvBa2yFBz70AVfUDEvzhzRHX7ZlsXOUFBFlZBR5+JyfsmvGZqa6u0YeE
	 l7vJFa4LZYK4Bn+PsQyWQu9YojGxRJpn5FkYE2+n18+/4hEmfcf8ogofQ3bGhm2O0JP3V
	 f6cY5BqdignoNijC7SJmAUQFUPawziHTMZHUL9Vkr0IvFgSYGEUATg1mft+oEB4afTNXR
	 tYlaUtNd4UgTvA5BPFyMBadeIcAfi4jkDKzltYYKw7hL22LAfyCHDssLoXpSdtB5eakv5
	 ksQoJ6DYFnRWI9VgC1qQWRD5WpAmGkY9wUWK3YNsXxeXjH/8u7e0yQTVI59D43FAZMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237755;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=50LCxLXq1ONz60+fBQWM97PfWNlYgnOXKUeuJz0wWmg=;
	b=h3Mx/MkvE/QxyjWCPm/1/Bqft8My3yByzkXGsNGQTR9Wq7XnqTLkfKi35HJIRt5QZoPR
	 D2JBAHJa/Xd2Nbk00ow67hzuh3oxc72e2XOAMo3ERL0gsRPkkuGtZEtLWtSuzjky6YnfQ
	 vwVtBkDtHHpvaefODXBVMZZbSDyBNB3+TcqIWvFAjyzMU0YjBEoQf5K/IEs7IQ88QXG64
	 hN2vxK2NAP4a9rieUAtcdmUrsO+15WonwSEhFkxq1ZgXyK+24xHD4KzJPc/6l9UltrpJn
	 PEHrpRNaJd0AdeafKRHH0t5Ue+rQ3XRr4pz+TbNt4fyeV29+3RWBFdUVyy7Ou1Me44Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="uA3/upRV";
	arc=none smtp.remote-ip=209.85.167.175
Received: from mail-oi1-f175.google.com (mail-oi1-f175.google.com [209.85.167.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FB90606A6B3
	for <linux-serial@vger.kernel.org>; Mon, 14 Dec 2026 08:42:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FB90606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uA3/upRV
Received: by mail-oi1-f175.google.com with SMTP id 5614622812f47-4af173320f9so1816910b6e.2
        for <linux-serial@vger.kernel.org>; Mon, 14 Dec 2026 00:42:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797237754; x=1797842554; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=50LCxLXq1ONz60+fBQWM97PfWNlYgnOXKUeuJz0wWmg=;
        b=uA3/upRVwdBHwKM8YfPpYqW9vAyC9iO2i3lEx+3WRSK4+W0j8TkbXRZFyNrOuDuL2c
         2zzYRlwNxFQm6Efe1Tu9NidjXnSVNUGk1fB6bQw9qbcwk0yVmDRS5RdLWhixk1651qD4
         pKK6gdng7rO+9K2i7xBPq+v1YN8pKnucwBw0xJAQqojEMKIpip0pp/POfzXdmxYLIYum
         rfSA/madHs2MhCk2WIQo8SyniTjm2T0Olh1eV5FFN+9dfsQOrWsbYMvpek3eZRmUqbJ4
         hKwa3UGemz2y7NyMvPzG3OUo0fgGlUZtrBEQBGQLsIyeQi/dNz2Yf4PQxAzVOwaHjpe7
         l2dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237754; x=1797842554;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=50LCxLXq1ONz60+fBQWM97PfWNlYgnOXKUeuJz0wWmg=;
        b=zxTB1X+JWO76Pijx0JDtkWSVRL+szELW/+CCNf70gJUq0QUd2GnG+j8AZzjf0dqQen
         1Cc8jqC1sfdZMFIilj75eFSJUl8p9l8Dfxl9GgQ9e8gb5T5hDERugxtQZtsUyfRHuhNI
         qSgyblRikL4MnKg7d2QkqXEsLHW34soNm/7ko14p3KLKatpn/1OHhuy0lzqHzMPAmhsW
         pKBiOFY0I7xNMnEAshhzZ5SNbVENec1zF4dTOnn/DuGjkq793PU9jeErVYwTVG9uXgqW
         H7Uek4bVVl5YGuQoTDlOpEXAjd6qmkL6Qq/2dnBie3VcHLC/hS31ToNbNAXj19gQsiF6
         cKVw==
X-Forwarded-Encrypted: i=1; AL+hErEtHIvuXeio4djMq6KzsCvHlrfED3nn+/2TW1FSrrAr/wUArHSgE1aoAkiPLu1aFHTO0Ag324SrOH5uYF8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8HW5vjcGRdbwyyr1BIoJkZlUYb1GZ6RAJ7ZICkTN0Bud8KQgfy
	aNel+HnZVdI2ozWCgQfzyURYAGnLKCPnO2G51aP4ohQJYHMrqbZf3MX/
X-Gm-Gg: AZFdTZffa3Tg7DvVQaYB7rHaYcXw7bvSlzFMXzbclVL6J5rBaRGcycQVr5YGQVSJZID
	aLhoPjGzlON9TKSleMUtkNrIolo85jKA/kHvt4Gkue7LgcbGK29Os/pH8zQNLtsypZsONGEPJ1u
	5m6QGkODh0B/n1c/s77rKbYV3hNbaPErPW9nKZ6rLgV+z9oZ9o5xPRkG00MwyH11WX6sZMfm/40
	EqzsZVFgsYjyFLZG28oDDB2UwmQ4kJViPxM1G4VaFQH451yJ9ZcewmSg6fIaa2FpW6fz0KqEQSk
	rsaEa8COVcww5awW3DFBs0bXWVZxXwQ1oH+9Oz5oxvf+s2wysfwzDRxljjdwAUWV/TWx0y7e3mI
	xvkGDUa7SdKMtbf15Vu/vkjBVjH8GdeQhdOmksGo5E/TvB23db5FnfuI7OQB5qd+DmBACAB92je
	JYH+lCdCV9+0bAvCJN34s1OqSluaZs/4HPbXB7mdzmU89Y88HSx/AhTnWg4kvscLt8iUwmZTZpg
	KrgdwN6ksoT3kJyLMQGYLPqviltYjNpaU8NQsFNLrrA7JhFmSKE3BI9yIvPZY1XUwmtRlJ9fq3f
	ns8sK4uJh7KMxT0N3X5n10KfgwVjoZau/RSHIByiYPnC7U5orQjpPAEPTvy2VTG2XltPZNsEzqD
	3GiLsBLBjx29OU8ij4RuvdGxz7imsyaZKfTXo5UT43jkHhQ57xg/otuAglMd8Ajcj53+j8UqGG0
	EcdkcY6ZOcoLWB9IkfcV0WjMwpMWTYtgEnz+7HCMIjISVP671fvY0kF4jdqoshvAk6uBbnau11U
	Ylgn23lURmvIgPFA9SvEllRMg==
X-Received: by 2002:a4a:e90b:0:b0:71b:cd75:ea0b with SMTP id 006d021491bc7-71c621cda7fmr5855503eaf.5.1797237754312;
        Mon, 14 Dec 2026 00:42:34 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5dac5283sm6852446eaf.6.2026.12.14.00.42.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:42:33 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 14 Dec 2026 01:42:23 -0700
Subject: [PATCH v13 08/12] dt-bindings: serial: snps-dw-apb-uart: add
 Allwinner H616
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-submit-h616-uart-fifo-v1-v13-8-e5ffcdff34d8@gmail.com>
References: <20261214-submit-h616-uart-fifo-v1-v13-0-e5ffcdff34d8@gmail.com>
In-Reply-To: <20261214-submit-h616-uart-fifo-v1-v13-0-e5ffcdff34d8@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 Benjamin Larsson <benjamin.larsson@genexis.eu>, 
 Christian Marangi <ansuelsmth@gmail.com>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.17-dev

The H616 UART has 256-byte transmit and receive FIFOs, but its DesignWare
component parameter register does not report the FIFO depth. Its optional
register layout also differs from the generic DesignWare integration.

Add a specific compatible to identify this fixed configuration, retaining
snps,dw-apb-uart as a fallback.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
index e2ca126d58ba..fc1289073241 100644
--- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
@@ -60,6 +60,7 @@ properties:
           - const: renesas,rzn1-uart
       - items:
           - enum:
+              - allwinner,sun50i-h616-uart
               - anlogic,dr1v90-uart
               - brcm,bcm11351-dw-apb-uart
               - brcm,bcm21664-dw-apb-uart

-- 
2.53.0

