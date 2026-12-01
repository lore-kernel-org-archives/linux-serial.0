Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796100858;
	b=bzCOQ48/9utf0juoCBUC9QVVLj0G+mD6O3ix/Km70bhWySnsdHHZOzClC9zCic8lj9JG
	 +PBk6ssQcKmlvYn/nRbsgoM8HwEWXaNO32+onGmSlVZr4zWFPGvrpZQA4F9kMwzNTS821
	 sJysgcinLTNw9WySJDuq73ddZtla8kSN4c02bYKbkD44Ss6Q8ibEshYhqka21MOnSKdFh
	 gmEgpMEjMlF+TFZbDxXwXPJi6nlZK+FgQM5bK9GYItqzItrcutS63GdFYQUebhlf0eysa
	 I+YLC9qmbMP+1cBVVkH79ZUlU5z6zcGvzFMLPicsXvI8BwjvyUAd/hrr2783dWRLuEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796100858;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=15zV5pV20FIeSEpAoLQGNzSCQnSg9TVEpwSmYofuEF4=;
	b=k2rdgzchCQP7MrTL06Cuqkwqz2RNna/sjjqC8AtqkrRh4f28jwQ1gpEA2qiDlQOz9nX3
	 YlzW7jraHbgXS5ykEKnmAHZnxd47fc3wxtnuZPi27j3nRyROMZ53oHx2YMANGUY3yCla9
	 lZNqXJYxiYIR7dUS1by/ououa3hryGRMWdZq09/KJRBL8SKXXFtKgkyJVCL94QxsNEg+Y
	 G1X888B1lQQVlsQMA1ena4Gd6jZGeRwmprJNWgwwoJLfiWglF3E+pAGL+ty9Fn7O3sghI
	 2Jzc+v1c2AI76P486TvlzpMIrEBoxzv+fffRLIwfUvhhiy5X0MP0V382JDvBE3MQk7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VVh8p6kK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC12D606A31A;
	Tue,  1 Dec 2026 04:54:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VVh8p6kK
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796100857;
	b=SR9376ZDUvFxfUfQKn+LGmc6zvq+2N88kWmcgPHLhLMDGiaXiaGyO9kNdbGVm0KE55+f
	 bvbC0cs6Jbx1mTaNiRyDg5JEih4dK5G8OktN7v3m9LgsYILTsii09sG2c/QAkZ99/8ukR
	 SpTe2CUGBooU4Y6KHBAh1+UN5VjyPqbHiomd+Mb4rq+cLiYrADKojmP7HoOtY3Om5O0Wh
	 VCqZv4zBlkeQiuhodVNTzVPsV/sDnsfnCoUNiHDaY8Q2xqR5isUAR+03XVI46HqypQvqr
	 RY6geZjvIiP2d/BkSbeLKA2qL2iGkUFOkcAZsIZ2eSk+3x8sp6Ne7jfNUUwMioMA/JA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796100857;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=15zV5pV20FIeSEpAoLQGNzSCQnSg9TVEpwSmYofuEF4=;
	b=P6OwgAwTS5irk+rp7TpC0ipeE3JjGqnrk+tcWYUZhy+AD76xO8PKtRR7Fpj7FVPnDT/Y
	 Y8W/m4TsB3CVFpoWpzHHunyPIVq6lIu0+Bhqaqx1/nANNHG+XJCsYxkSQVhKdIsEBqoIm
	 dunZJKzgR5ZR/ggTvbXsTL1f+whwzPEZ78y31BX9DHzJp66+Mh9265/fHupcVezqfDsuf
	 VzXJEryvbNFQbfrG2rZk0h0EjP1V1kQGKmVjah5f3yURZkQU0Po6ZV8lUssGOJmnLslkX
	 8ylFkdOrY42wnx0dOLxQgbC+DaVRDztkUiP0glAUFaXvGozVNoX9R/8UoaQefoUVaew==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 025941F00897;
	Tue,  1 Dec 2026 04:54:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796100857;
	bh=15zV5pV20FIeSEpAoLQGNzSCQnSg9TVEpwSmYofuEF4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=VVh8p6kKK6q8f6gQ7y9AKvg0OqxUbhZ8FqxvFZZ+9OsEa2yJxVOpvC1g9V9YaYEuy
	 nQ1EnNgN7X8vw6rTgJ7YvbDA2N6GG9vyHwIZ274t4S63pMMJFKIA4XFlBsyw1HoOZq
	 rZpvxYN0Dsxe7KLoUWc+VIYUc1Y0nJVKXteevcfqLz/GYa+ro0LZ3Dkr/E9LfTzgMc
	 nahmdJqibR7EF5pyc/ufe7szFJOKM3pycwnZiPYyw07MWOdgoQVlH6R6SMcC4uVHLP
	 wLHN+iPg0/9+J3XThEkiS/EWzCRCI8asrS4miNdXnqD6thbVTGIQNLuL4ajgaeY6wW
	 HZJLGVnLXMgBw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7DD554EBB2;
	Tue,  1 Dec 2026 04:54:16 +0000 (UTC)
From: Long Zhao via B4 Relay <devnull+longzhao.ambarella.com@kernel.org>
Date: Tue, 01 Dec 2026 12:54:08 +0800
Subject: [PATCH v2 1/2] dt-bindings: serial: snps-dw-apb-uart: add
 ambarella,cv75-uart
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
Message-Id: <20261201-cv75-uart-v2-1-12a661f9555e@ambarella.com>
References: <20261201-cv75-uart-v2-0-12a661f9555e@ambarella.com>
In-Reply-To: <20261201-cv75-uart-v2-0-12a661f9555e@ambarella.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, linux-serial@vger.kernel.org
Cc: Long Zhao <zl020895@163.com>, linux-kernel@vger.kernel.org, 
 Long Zhao <longzhao@ambarella.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796100855; l=1232;
 i=longzhao@ambarella.com; s=20260730; h=from:subject:message-id;
 bh=Zdaz91n7J1CN9hzSnE0Mo4eH1NE4CuIcfgNzrYEE67g=;
 b=qh1BrTayCx5tfpu0/PjF3QBEQkyzt0+cBhgossClDK5KNi7OArXHqVsAT7jf/I+ASog554LUh
 hwW2ovBFQ55D9u+7Mk8sUB1mv8Pt3YWq1YKBIelpasp6FPw2QJHAkvj
X-Developer-Key: i=longzhao@ambarella.com; a=ed25519;
 pk=/xGhPTOX0/eYsyTWzyjjgAIW1Z/YD+IlnOnvcdRozow=
X-Endpoint-Received: by B4 Relay for longzhao@ambarella.com/20260730 with
 auth_id=903
X-Original-From: Long Zhao <longzhao@ambarella.com>
Reply-To: longzhao@ambarella.com
Content-Transfer-Encoding: 7bit

From: Long Zhao <longzhao@ambarella.com>

Add the Ambarella CV75 compatible string to the Synopsys DW APB UART
binding. The block is Ambarella IP with a DW-like register map, so it
is described as a DW APB UART variant.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Linus Walleij <linusw@kernel.org>
Signed-off-by: Long Zhao <longzhao@ambarella.com>

---
Cc: Rob Herring <robh@kernel.org>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: Conor Dooley <conor+dt@kernel.org>
Cc: devicetree@vger.kernel.org
---
 Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
index 49f51b002879..cec5c679f1a9 100644
--- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
@@ -51,6 +51,7 @@ properties:
           - const: renesas,rzn1-uart
       - items:
           - enum:
+              - ambarella,cv75-uart
               - anlogic,dr1v90-uart
               - brcm,bcm11351-dw-apb-uart
               - brcm,bcm21664-dw-apb-uart

-- 
2.34.1


