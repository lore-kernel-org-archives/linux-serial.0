Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796304999;
	b=JQIT/wyVWRr6EhKFV4eBoEZbCoYU/mUHkNIgUY0p1It6GxSjG2nX8weOE00qFAR7kyL3
	 DLUOh8PXTzA0h9NYkeYgqQt+OOaHztHoY61xpjurq9oZYXJC7BZTZRG5FpWxxRqepupwk
	 /QNk/cHpp/IPZsgskZi00VSu3BOZGwKqn5i7NERhcava5r1j5t5RsULK9ZuLaQRxib9G8
	 MRuVJqpVeeaRx4jvnkemR7P675tiwKRJm8Iwtkmr5SCZGtLnyNd9aVtMHfHQjw3hJg/lK
	 K+IBsvz9qJ3G3kxHYLAVyrKCzFFEjdvMCUM/E38fpEzBVK6hECX6hmKWHKWloQ9ogVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796304999;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=UnRcgXoyKNzCYWZD/dGuOuJdfqjWlMIEYkCqlSFe4ik=;
	b=pwdZH5p5myNjWakvdpmUoX39UuLgnyD+ACw1TAJNu9fliiQ11GoVYiyTXo83UyrlDv5/
	 TvdAtxviJb2SDj8TX27L9gk9IXjk2oyzE6zczBNgeVSfgyOcpSTH+rGwC+nSSp2YyJ/OS
	 6nEC/THnSt7EhOv7I2jqaIewExibX9kcgR5MH6x/jfaDtOMYT0hI49t6KKEe9MVpFhwCu
	 gyYhe2zKQ5cZQvh70FymNUZ3kj1SQ62x/4RlMsR2xf3MJOTfG73pqylNBTbsBVDknA+fU
	 1euQuLY/cDM7G5GzwidjRFMQ6FEEhCrFTMAnb6YzkMRhqDEnPrx2Wc+YB1PBoc+bPGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a+pBap9f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE95F606A322;
	Thu,  3 Dec 2026 13:36:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a+pBap9f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 731481F000C1;
	Thu,  3 Dec 2026 13:36:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796304999;
	bh=UnRcgXoyKNzCYWZD/dGuOuJdfqjWlMIEYkCqlSFe4ik=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=a+pBap9fnXvWtgctK6jUNqOjHZMBNhzm1JWXiwQVURkucnZTyA+vs+wOTIUDqPD/G
	 c5fjUMFUrWf+UqyM4EVEI0kKtTRlocVeiQrRjL2f5XrepcsCTACnFpP+D7PJSnWO7T
	 zkEFaTvydi357iN98Iw/5h0t2l7Hb8y+SielGBMzGGStExRmZtXlbqXo7qNkjmh+6f
	 7sE2HJ9AO4hdm8JsUsicj8YNQ/XPAnLD8/IvfLdzQzGimjnV53IJ3AlVjzoR3PGGVL
	 G0I5j2fQlEjC2rhaZoEJ8wRI+F5iKjuCKX5iw3nQgjH7Ijw+COjIz4UYxf0M8Vgi5t
	 44aEUqN8SmKeg==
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
Subject: Re: [PATCH v2] dt-bindings: serial: Add compatible for Qualcomm
 Seca SoC
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yadu M G <yadu.mg@oss.qualcomm.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Praveen Talari <praveen.talari@oss.qualcomm.com>, 
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-serial@vger.kernel.org, devicetree@vger.kernel.org, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <d41a6a0104cc10d450c23ab5790c009b940044fb.1796218513.git.yadu.mg@oss.qualcomm.com>
References: <d41a6a0104cc10d450c23ab5790c009b940044fb.1796218513.git.yadu.mg@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 14:36:35 +0100
Message-Id: <179630499535.127483.18252463668308282119.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-02 19:05 +0530, Yadu M G wrote:
> This series was prepared with help from an AI coding assistant
> (Claude). It assisted with review on the device tree, bindings and
> driver (formatting and alignment fixes), rewording commit messages,
> and running the validation steps (checkpatch, dt_binding_check,
> dtbs_check and W=1 builds). All changes were reviewed and tested on the
> Seca Ride board.
> ---
>  .../bindings/serial/qcom,sa8255p-geni-uart.yaml           | 8 ++++++--
>  1 file changed, 6 insertions(+), 2 deletions(-)
> 
> diff --git a/Documentation/devicetree/bindings/serial/qcom,sa8255p-geni-uart.yaml b/Documentation/devicetree/bindings/serial/qcom,sa8255p-geni-uart.yaml
> index 8496f822dfa5..89fcddbd6adf 100644
> --- a/Documentation/devicetree/bindings/serial/qcom,sa8255p-geni-uart.yaml
> +++ b/Documentation/devicetree/bindings/serial/qcom,sa8255p-geni-uart.yaml
> @@ -19,10 +19,14 @@ properties:
>            - qcom,sa8255p-geni-uart
>            - qcom,sa8255p-geni-debug-uart
>        - items:
> -          - const: qcom,sa8797p-geni-uart
> +          - enum:
> +              - qcom,sa8797p-geni-uart
> +              - qcom,secaau-geni-uart

I cannot find secaau being added to qcom-soc.yaml. Was it posted
somewhere? If you are doing concurrent work, then please don't and align
internally, because we have unfortunately little patience upstream for
misaligned teams from the same company.

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
