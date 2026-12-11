Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797012848;
	b=dkgtTxZn9Besqbuh3M0nCia3jDEfWNnudkq6oIsPiwlGZ0cGuZ7r3dPBWOZrzSlbcCvr
	 84d3zHc+782TF4kSr+/fcado50zN/w7LxprObBCYAwz2K8N8he+yyI02RpgBxm3Wtxn0g
	 y73ORvEGtb50l/iiR3NcI/gMbcmksyHsZ1hrRwYcXq1Y8t3g2/PYDs1YyC0ZzYaclmcF6
	 EKrZzrLPtxryJEvndW4x8q0aB7umsSa/huSypAlsgUWA8TmaqEmJwG9MLNi+CYYg5SLOL
	 rbz+AfeB9ExW4HtuJnrBuHK8edUQiWV8ZkB2kT9n4pwRZ/vHWf5EqdYvgm3MPG3tIbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012848;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=50LCxLXq1ONz60+fBQWM97PfWNlYgnOXKUeuJz0wWmg=;
	b=mxm5RWX6TUuBapf2KCEcpn8xvip6gyZx4tyBa+/Xm9t3r86kCDC4Rjn8eerRnybpvijY
	 qGgnhEiWyuH9E4ygHIq6QcDUNgkoiFS3p2fP+zpriauZWvB01PcZ8geI8MZIirPHX39gi
	 99RUIskkm1yhM6JgN29co4NkAIJ0MEwi76gZtZdNSQ5jiKwBP1JSboc0nOLLazYgMTq/S
	 gKEXVa7LnJ3xq/DoRAtY5zq2WvISGYD+9UZk2U1ijDwWzPNny+eGDCw2Xm3gcAV0cSD1H
	 cS3fN9Z1nNi4WMbgySCp7DD8+4n7XKskzbSJcmxHGVXSVsSE6b611SPgPbF++DEU7Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AqwbL2K0;
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB52860A2617
	for <linux-serial@vger.kernel.org>; Fri, 11 Dec 2026 18:14:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB52860A2617
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AqwbL2K0
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-864199c81d2so718847a34.0
        for <linux-serial@vger.kernel.org>; Fri, 11 Dec 2026 10:14:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797012847; x=1797617647; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=50LCxLXq1ONz60+fBQWM97PfWNlYgnOXKUeuJz0wWmg=;
        b=AqwbL2K0Ucpg/WV/fORzuu7dioHMns8UVkEq6/o0R9y30rtz9xLf+jOGXSEVAEOtLG
         rwiVUC+IDZvgB39UpwtYBDzWZfSTv4vkVz5v8F8HpA9NFrdCSrY95U1/ebrvc8pwhm0m
         v3QgFPg/Mvm+oiaSQ+t84GHkVp+UjiMvhY34WH472Uy13+3Q1PyH/2bEb+QLjRDp3iWB
         JqQL8wCbW9t2EYbjwq1DT7US4oiym/B1X9fwdGDSwijZeQZEx8HS/fXACoCNsR+6mjbL
         +zzJ4UpldYJwhw45DtvEDwy1TbIO17Plk1uL8ROmlWZDGLwPf1JPX4TLtAwiBsS9DRjk
         zrZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797012847; x=1797617647;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=50LCxLXq1ONz60+fBQWM97PfWNlYgnOXKUeuJz0wWmg=;
        b=IHzbko/nNRY9U60A/XR94+tXbe3sVfrP4ExcUzLHYKOM6wBv3tK+msSfSkdtS1fqLi
         VgosRCYi9V0AmhN42jnkb9qaS1FxRE1BacAcx20GcqvxD6Jyz1puVO3SlvfHQfwvvkXx
         4ewvF0yw1/WooPs63J6Z5HuR6UbI80BQRFKgz/mkQuQeeJYt7i/7UuONAZY5DuFp3MN0
         N7uGe+Sko14CMtAbUjV0WU9GdFTNVD+B26eEzodADcwdmrjjGGXeHWdtAoLOG7JZzKVd
         Z0wdMfwywL1DRfOJuTkHY6QBgKRWyy0+0VJ2WFu3Qsqs0R7y4V0wtuTrffclgEjGrJif
         C3Jg==
X-Forwarded-Encrypted: i=1; AL+hErGcn1CnBGGiVi2XaEPFurZG5cj0T0+KE8s7iU4PKgQ4NAAS5reCg+SU+M8JCYbYwABNMq90WO49VX3LFAw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9CO2e4zxkqcImpsMwy35jIOnh7axDdf1K2X1CBISR37Dg9rA/G
	Dqf9SWkHCkNympVYjotJUzh6irsp9Ar+S/I5aYh/LtTZtJN5cOqn3+hb
X-Gm-Gg: AZFdTZfGubD9L+rfLgPeaC0GUv7VG/sIsuCqq6+6dC/+/JfCFNQj1CeB4mfXE4PE+h0
	xlUzBmHKi0fCWe04tDTkLGTN+tCq60GkHuneoEVzoXu/hV6RtXiKXx/yKuYPQzTApMZzHmC/c9J
	Of/lECjpvWXfiz1p328sLrD47MEv6j4xjNaIwQxvMl8OZ0ei3nmwWrmfJNvdqROipTnEpJs6YgZ
	wNANNOMGO67uj+tVZAq4BO5HR9814XzUu3ZzPBHvAIGhrFo5JVhcRiWL0ZcRq23VXrM7jxbCIRZ
	04PUdVrN2wHqbkraRQRstdzwnODM9WTbCeh2NY3i7xBCmMxjqMGjdxu/WIq/gBzHeBMuubQ3wSv
	7ezTTWx9WyPd4ImQs1bNZGn/T14igK3+fP5kTw84CbWrWgV6oz+U6f8g4Or0HjSpqpZSsdNW/Vk
	U3ORsYSGQvFk/IzcvYr7Xxv2vF2eGRXKLTjH6K9JIvd6FU5Td/aGyng+/A/Xd96n/xp9sxVC/Eb
	MtVeW1zEBJgzfV5CSa8nolyybdop2JohQDa9YS9ulsOfzDNWEYg02WnXeoLZ48NdQNbmaCfwjam
	MBIYihKPceoimCjDYDXzs2odGocMN+pbo7uTPk/v1AZW/hKXWksQu94wzYW2r1twG9s3wAq7Rt6
	iKTpDElTJhsoHD+QCKT8Nb1aguqrvzu3oJnEguogpXU1o3X7BeZVogneq2nER4A1IE9NbAmoJ05
	nC2JBIe6MSUzExzOWF5xwyr3mx2mm83674csXwC5reMVqfNXgLsdf+DheW18kccsmIPa++UivM1
	xs=
X-Received: by 2002:a05:6830:3813:b0:863:6af3:7c32 with SMTP id 46e09a7af769-8645bfa8667mr3877034a34.29.1797012846779;
        Fri, 11 Dec 2026 10:14:06 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646bf3dcfcsm14214a34.7.2026.12.11.10.14.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:14:06 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 11 Dec 2026 11:13:58 -0700
Subject: [PATCH v12 07/11] dt-bindings: serial: snps-dw-apb-uart: add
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
Message-Id: <20261211-submit-h616-uart-fifo-v1-v12-7-baf5da5c300f@gmail.com>
References: <20261211-submit-h616-uart-fifo-v1-v12-0-baf5da5c300f@gmail.com>
In-Reply-To: <20261211-submit-h616-uart-fifo-v1-v12-0-baf5da5c300f@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>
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

