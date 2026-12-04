Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380157;
	b=wvJPVoI8YwxaLi88MSoBkJv8WVs0UELWSAW+gb/Fnw0Z79F0J/KhGYhxyIhXg8Hcqolf
	 BpwkWiuaP3KHDvIZjx+ywNI8cBgQ8mY9Mv+35fp5WEmHtLvDyffw3JZbTtBJcAZocjaWV
	 jpfLj/gohnlhHhE44KJdEx+uEL2o79PKUPf2W9V/KiugjAptllogUKjtR7oNrLM5kZPwZ
	 Xelgb3I5dxWVUISEZyyOYq6Bh2rM2saw0haK9fKAQQmQev2IMq+NjlvZGDSDRleelwG4w
	 g/qvjJQFmKjOLNzU7KNuhibWQGi9ZsV6gv1CbMDzJZtwp9Bqmc4/VYCYYY3QT6YVR0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380157;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=50LCxLXq1ONz60+fBQWM97PfWNlYgnOXKUeuJz0wWmg=;
	b=JFpapX5F4kKvJhpdG+4I0ODgtntVESwTMfWYo+prev0WAx8ybodhrzZF/qIjRA0r2gwL
	 ORRS6VRtDRpEGKGgcvRiDV4lvvW78aAiYsnFooN52k0coV8v5jKYTYuw2YJ5Jv0V9IeMQ
	 ctlYe7EFtYqtxEVSNuPmRKka3G2/eQF04y+R2Hl+Nxjv6nLEg92sfn+TN8HJI0v4DkDQs
	 BkhMuBVEIeDevG3gg0+YduhnYlMW12drYWMEOEjuM4ZRfPJAl4yDpOuUk3D20xFFmSqsi
	 1PFM5xkxpiHP4s0h6JEOoRWDWf+f5QfWGVVkbhho50akDDlNF9I+wqEJh8iLj7Vp58g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rd5fy2ur;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A51F2606A687
	for <linux-serial@vger.kernel.org>; Fri,  4 Dec 2026 10:29:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A51F2606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rd5fy2ur
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-847ac7ccd85so501349a34.3
        for <linux-serial@vger.kernel.org>; Fri, 04 Dec 2026 02:29:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796380156; x=1796984956; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=50LCxLXq1ONz60+fBQWM97PfWNlYgnOXKUeuJz0wWmg=;
        b=Rd5fy2urz5Qoydr0tecGy0maU/1WvpgBXuaFl7M2P6mZabjpGEsJVg4W1HrSm+IBqL
         ecXifD1aUBFU8bkasAnsf9zOCH2bBiC9n6C/91tt/xTL3HcxpOUF8QfGvpiMSQt5NLye
         MBMDoJAljXmgmDI85TvE3FkSF3xksjf8CXFvAAEPACkAPDogEG1M40wfvikXt4rLSaCG
         3CKg4xJotojs9JT0hF4o6hSFr8KdZurezf7L2H9sac1bBkHVULrHduxiwNLr9V5uHAsw
         Xjtc1T3bTD/aruJeRglg3s8HODVyZle565/yZRXHigKnMwVuBG18hjydZyTq1ml0Ja3a
         MHLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380156; x=1796984956;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=50LCxLXq1ONz60+fBQWM97PfWNlYgnOXKUeuJz0wWmg=;
        b=gCLDTo7+4XeubKJwbZaKwBDAy0DsgzTQcekuwecL9s8NrLU+/dJ5Zr3QRGTO/RHjZp
         J7ZPClI00hUDxPdwIOumu4yLPe6+uU6C9IV2cJe59x40RiVGv2TrmHVccIBK5f2yxKwy
         9ReUyxYfbygAJV1+1kqOiLSsexTNLnfRXN8rUaqSZRrqmQ37xIO0y8Keq0KbqPTQD3IO
         ocfvhQFY21dY8npP1LSM/XdS5PVrbjK2idGRouaDzoLgGD9jCpwPTnlyCO3P5mkMhXXv
         LEUIyo54brLJ88cVGTsC0AGgy0e+t59mNMGFEWp2vlyko0RG9S4+27sSccsZyZk6+G/y
         D9kA==
X-Forwarded-Encrypted: i=1; AL+hErGJ1q5lO6XYJc1lS6GWWBcuZwuqp8ezN7dPU6AXz9gg5ZiA3ahFK1oUkKYc5IIWzXcuhLXKDn364+rLpKk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+nKNeh6zyrS9ddQBUMjY1HEqnbIoT9w+ewLd53V4wuLegZ67l/
	fILGQn97WWtPY92dM3oCJDvFLUFTEBmek/lYsGp72/VzYhctoMS0uXpjbQoiv4JmTss=
X-Gm-Gg: AZFdTZeXh/X3OqeCpQTBwgC6UUpE5LGsvALwc3LXbNr4U1HgI3TIr+Ayhlxmrmf9rtD
	2q8e3qnKBn44uUPS+GNwEgvU7Mnh/MwrgaUwznWQHkLlkOBQgT2cSDMmBw8lrzh6oOpAW4DlnwZ
	LoKX6Wh0faf9Uof/oLMCn5kEyUUnGveAWICwjZ9bGEpcGp+IcpBfqPu5HC4t1gQnRfRhMA7rBKI
	u0QZq3+YAaOYTurygvqKtKecsgqOcYGW6m0sAcjvjLbG1UplVug8s12sfEbQHaZlHY6JpO0cIt6
	3Act2YtMpQPk+MnFTtCkUFG6ixjiw0/E4RU0e1B6Is3cBdxuPmqK3impgOEHzgPudF2H/gTFUsk
	GTa0//twzkjycKSHB7vJoHZDtEq1d8hCJVwg8z1wFCqx3qknLGo/IA+UrI5/u7NziJ69RIQ5Q62
	iObOWp+pEB4nEvd3pal6Lw5WzS0Q5/qiEubX/O7gkbK/GUdgW44oaK3wzfqbMqHtec2TldeUKj8
	Ed4P1ptBo29fH6fO+qUBhvyqMjJdw6Vh9WkYPwsGbdE2lzasmgmeedwzMwzRPbcQmEz8qt+PAMI
	LdB7wUONrhS+miTvD1XQSN55GL73OS4EXaLSZnX9f+4PzN4PyKPSRJW7LGPcNP9o0EbB4XhuAnD
	Um7A2zpcsF1iltF7UhvdSazbLDeGPGtUURIo+nRsHKZRv/wfYky8YGVJwX41GGRH9tEBJfk+Ta1
	v0obksTAARftD6NKhJcwLTjxvRj9wcMY6I6KrWFZ5hURYEvxPrwCb9X+4zNw5bO0NDJzXiYswc+
	zo=
X-Received: by 2002:a05:6830:348a:b0:862:c685:84bf with SMTP id 46e09a7af769-863f892762amr1483240a34.4.1796380155767;
        Fri, 04 Dec 2026 02:29:15 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fad14sm1747533a34.9.2026.12.04.02.29.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:29:15 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 03:28:52 -0700
Subject: [PATCH v10 07/11] dt-bindings: serial: snps-dw-apb-uart: add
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
Message-Id: <20261204-submit-h616-uart-fifo-v1-v10-7-1a9fb4f79635@gmail.com>
References: <20261204-submit-h616-uart-fifo-v1-v10-0-1a9fb4f79635@gmail.com>
In-Reply-To: <20261204-submit-h616-uart-fifo-v1-v10-0-1a9fb4f79635@gmail.com>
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

