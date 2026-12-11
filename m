Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797012849;
	b=pKJ6tNMKc84QBYK+VHoVn6V2KAfdXi2P5l+1g6qi6vv3Li89uY1Ef5y/7ZdkuA5Jg1eq
	 mbKwudn7edsdjKVTRspEzKX+HDQ2jI4ABPLUkp6WHma/sTByArlGrQmbWWrU8yVlOOU6Q
	 JbI8g3LrhEwKaHLeAvyJeJvhbhkV5+Z1Srzepyl/lOrZOYkO9vmHMEXJ3qiXuS+Y6ZuJ5
	 lKwW+Jql/eEznqCkJtixFhr+is6xFlCJXbhPlL19u7Rs7nSXj40vGTpbMDcqn7NLlRG/K
	 ptcPaMERBjM3a5DHHn2IanzBjMtSwzMUr7k9qbp67uUvni4LkcW4Ulr1e0CHmqUA0FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797012849;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=ZsGYkHSaF8D1INVVG7IqcJD0MRHplG6cSUzvau3umEk=;
	b=XnNBRxEthRPVYDsmbYRkMEY20PXKjOKim5a14ntC6iu0HB6ffT5Fe90ACOyS+1IFhLZf
	 PFvrrIdi6x2K03RM4bspDRhFUjxuyZCaT5ywVHSUNHI/MYIfNXqmoEzDwga0DtqIiScbU
	 cXeQBQBQ76URdOnsaeTDrlsUt40V7Z4UBTrsLRnCyqm7zo0U4kIG8UXEKZFug0PjAI6y2
	 uaJKCxvrsL0KvgS5JBBakn8eD9Ld/6/SqH9ZPCCQcZOI644Ka7UlHA1GMH44IahdsqB0W
	 0+2XAfik3KVOF39YvPEVI6t4KSgtZ0Qhwztfr7MDbExauaZpZMsio7Mmaa2PLg4Urqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eqLN7HdH;
	arc=none smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9338160A2638
	for <linux-serial@vger.kernel.org>; Fri, 11 Dec 2026 18:14:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9338160A2638
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eqLN7HdH
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-71ae5389c00so786909eaf.2
        for <linux-serial@vger.kernel.org>; Fri, 11 Dec 2026 10:14:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797012848; x=1797617648; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZsGYkHSaF8D1INVVG7IqcJD0MRHplG6cSUzvau3umEk=;
        b=eqLN7HdHJmlV7HaNUj0pf/xVAB81U9P4gS09Mn+ZGdxIa1DEX3g1FQG4e2wiTvxi1v
         NEEvDfloXwftxM8XKYT2zwYU6BP64oZpRCdczF9ToPwZYqd31Y3hdsIM+QTJv6CnLCTC
         dQPabPJmatJ/WKbTVD/F9xxu0hDvsVfQQS/r+Mglk3ItRBtMtOybFnYb4fySj6YRE7hL
         G0ONczaYl1YeSNauieVWcikWEaczOBh4Pz2cYv6tlc+CRLEfDL3jbEA1tql8MLJHOK9f
         bir1hoos6NIp8k1vAq+5dAP5/OuwANJimkjHMO+TZ1lgKWNYTDXemywdGPoroYIEqOUM
         ukJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797012848; x=1797617648;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZsGYkHSaF8D1INVVG7IqcJD0MRHplG6cSUzvau3umEk=;
        b=gGmnU9sxAg34BE0QPSiMpfpLpJU7k7OpxQGeIF0xw0mY6unAyn5AgJIBkgr4NE9wue
         7dQlC9ranMAs/CSoJe9wU+KtUVA0zdorAP0GDLcqO36cHIAjU3G+w+u3t1kEFc4hRB/v
         Z10GfAQvavvWES2IrVtLl1R1ys/nKwbW6kihGrUk1TJrk1WdlTjcG/R+A0maB6XGwsXG
         OtnrEu4vzrDfRLdMXtGbIYb1po7DlSo1K/1Q4D6g0wFU3a0rZvZtWCGYcFol7/C8nmWO
         kmWzqbHMV9jX1KWENiFNU3R1fA/dhYcPH1wNiXIIHR0AKdbGHi98ZXIVguxcPH5hEv/H
         zZ/Q==
X-Forwarded-Encrypted: i=1; AL+hErHpkY9wvmLH6evv/jI9YqcEyosWYVQk+x0slnthY8uJ4/7Qf82a5+Aa0//eRoJ3RuAYTA1+UhzS3CUo2BQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z96x39Vm5wLhslMFkfKvJRWejWjCLv7tPvr2uiSBI0o9jCI9NFt
	Ry7eW4LE7Oe8knx1kcRxx0uMN6AT7C/pK5qb18e9sKn7glvR25qr5PQB
X-Gm-Gg: AZFdTZcRiwbeRQBl8TR+7Ik+4O/l/c4Y77FJ9TtfNZZg1mhJqLj0EwMdYLzG1Omi+xG
	8lGTTZ+U0Sjr7CcLkJKs5klJEsiFPFmm4D5c4c90YyjvplYPUB1iHO2N1HjivWb0jebujLGak5o
	H6W//qrxvpL2tf/bPXflcjrHocDTaP6d2D/v6RMzz6j6vivgV+w3zPbSn+X3hc49xB8BdndfkBC
	vy4Zk4feZKzO48cC7huRu2ZMueRNfgikwkKAxMeCq3/KMq/NPp85jCqTosxjEsCdPToRzhQaKK+
	PUXAT1diQNdByVC6eoMqDHoGmHHN90ZEClmqOIRenRxAYlOFd+E7BWJY/2gswQP+9bmvDwKUhFP
	Oi9oIwMZE+GJ2tsQ27vAkee8Tty2nZ2X0OFNgqC6PpG0qn7hZOzCquFGQ2tY/3mpsw1P+XTKYV+
	7wBbVtbTpGyX4RXjYNNrupBjxAVtQbbQCWJno99BVpkS2zW1fcpIRvJRQtwEpVV5in+B+T59VdH
	bjxSi9Q7vKXQFrshnH0K1/ChMrGuIrsMoKv50W/mlYzpDj7tH8RTeZu3PWL3P8OrN8vYEqhi0tV
	a4HYjTqQ8MWKhNqDS0NvCn9ziktmI9XUlHPhvs5QvKt8XyjT8T22UUOj2lNiFrrQjkiL6ekpfbL
	m7DDNO0xbE6IICCIf7C02EgIL0OSKobcreWE9O9ise1U5fIOyhYRZfvXmBVRn/kuHBuZRXnlU3e
	cpleP2I7UBv8BOtQmbVskLUM1aWiPiiKU0nCMOPLxzRpVCh7y3V2VovyrYxHeCvjRAqPJ2W5eZS
	Jo=
X-Received: by 2002:a05:6820:c7d1:b0:71a:ef28:c18a with SMTP id 006d021491bc7-71c58b81b44mr590726eaf.52.1797012848594;
        Fri, 11 Dec 2026 10:14:08 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646bf3dcfcsm14214a34.7.2026.12.11.10.14.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:14:08 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 11 Dec 2026 11:14:00 -0700
Subject: [PATCH v12 09/11] dt-bindings: serial: snps-dw-apb-uart: add
 Allwinner A523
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
Message-Id: <20261211-submit-h616-uart-fifo-v1-v12-9-baf5da5c300f@gmail.com>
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

The A523 UART integration has different FIFO depths across its controllers
and reports each controller's depth in the FIFO Clock Control register.
The receive thresholds follow the standard DesignWare FIFO-relative
mapping, while the optional-register layout differs from the generic
DesignWare integration.

Add a compatible for this integration, also used by A527 and T527, with
snps,dw-apb-uart as a fallback.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
index fc1289073241..ea6ce99178e3 100644
--- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
@@ -61,6 +61,7 @@ properties:
       - items:
           - enum:
               - allwinner,sun50i-h616-uart
+              - allwinner,sun55i-a523-uart
               - anlogic,dr1v90-uart
               - brcm,bcm11351-dw-apb-uart
               - brcm,bcm21664-dw-apb-uart

-- 
2.53.0

