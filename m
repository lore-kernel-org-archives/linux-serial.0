Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797576952;
	b=WuRWpRpLV+soyVGpMNOg15GtLcDR74eCJ0xlQrySbEiuCTF6k+YI1ZQaX7IUFhBxNx52
	 1+ra3NmMP4csRviyxeuZV3w+DFTr54Ceq+LgJzr9cy5nffpuuaY8H/8zRpWenjzw5b0kG
	 sba9Am5WlI+QkAc75SL/fm8O+qLm1awTdzLIAsabYKALCVFiDXOwPENRHhu078hH4vUAS
	 eCot5eZkKc4XJhw5PQn82xwJrr/2DfsL/okU1wG1yeu7RlDrSw7Ybt//E48ovHYe0eWmu
	 W7reUw1Cibo6p0W9rYE4ag6ngWm/wbZoCTTwd9rxYQtdBnGMje1jF3azTN2L9JNDyPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797576952;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ujLfNewMcUgNFGaP79+IE72GomIwsR7twb1c6v5K7qQ=;
	b=JbHp/ErIRon2NSDVeA2bfzThJZf6Za/m3NOrNH7GWWXYOD/2jbEXGHzN5Hhbz0xmqovd
	 WvkYD+XF8Rkt/TeGKl1juFDANkPpOI1PVQnAWAL0dcpFF+mM/qzAzXYts0608FXYJ/8C+
	 hvtd/vrHRmKPvvoSrMdTz/2C5EIaqbcoB0hEOnz6oXVsIVeuVnEWFNUcb/k9njJzv1YIz
	 6B5S1cquikue0rNBXosI7ntAMnebGHqakha7W6OHbgZiYnXf3P/Omw0Mc/8zYV+6ij76S
	 Wrkq/BSLrXKvqgNbk5pMnQ1werfAxn0K4vCuyGnVhEdpVIyXyZtUZ2vpjUEap8UNH6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HLtZvz0v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2557E606A334;
	Fri, 18 Dec 2026 06:55:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HLtZvz0v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB5C61F000D9;
	Fri, 18 Dec 2026 06:55:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797576951;
	bh=ujLfNewMcUgNFGaP79+IE72GomIwsR7twb1c6v5K7qQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HLtZvz0vncC7eoqdXAnq69LeWWkhqcOZzixAI7syajsnW+LyLiLhPcc7PoD/jZ+g5
	 vSwKGJdGyWKG29IdRWMxPXCvh7ovuvx55sS/eBl5BR3al9OAdTys34qe+UsU+BC21A
	 1emk4uX2XyrzM6fdM8vyx2M2ezGj9E8TJR2P2BD0npAJEQUfyD/jHjTCK+dSeWLD/a
	 qNoqA0tC2x8JK+/odpIOA4AJecmQCrUx0jp4qoP8/cVKdPy+6BWbEiO0VUXcGYGZ9O
	 AfeBtvmSeEmweTSsJBvQlUDQpZTBL3tiq6PLXkdIq+xiy+FghKgEQLKOjfvfX633b6
	 pkkYcTQ4z4ABA==
Date: Fri, 18 Dec 2026 07:55:48 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Daniel Golle <daniel@makrotopia.org>
Cc: Borislav Petkov <bp@alien8.de>, linux-kernel@vger.kernel.org, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, John Crispin <john@phrozen.org>, 
	"H. Peter Anvin" <hpa@zytor.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Jiri Slaby <jirislaby@kernel.org>, devicetree@vger.kernel.org, Ingo Molnar <mingo@redhat.com>, 
	Dave Hansen <dave.hansen@linux.intel.com>, Conor Dooley <conor+dt@kernel.org>, 
	Songjun Wu <songjun.wu@linux.intel.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, x86@kernel.org, 
	linux-serial@vger.kernel.org, Rahul Tanwar <rtanwar@maxlinear.com>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Radu Rendec <radu@rendec.net>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Arnd Bergmann <arnd@arndb.de>, Rob Herring <robh@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>
Subject: Re: [PATCH v3 4/7] dt-bindings: interrupt-controller: Add LGM APIC
 compatibles
Message-ID: <20261218-skinny-poetic-vicugna-d4a8b9@quoll>
References: <cover.1797469863.git.daniel@makrotopia.org>
 <021ad6a1c0a0e6821ea730dd17654c9edd53fbbd.1797469863.git.daniel@makrotopia.org>
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <021ad6a1c0a0e6821ea730dd17654c9edd53fbbd.1797469863.git.daniel@makrotopia.org>


On Thu, 17 Dec 2026 01:46:22 +0000, Daniel Golle wrote:
> The MaxLinear (formerly Intel) Lightning Mountain SoCs have an I/O APIC
> and local APICs which are programmed like the ones of the CE4100. Add
> compatibles for them, which fall back to the CE4100 ones.
> 
> Signed-off-by: Daniel Golle <daniel@makrotopia.org>
> ---
> v3: new patch (Conor Dooley)
> 
>  .../bindings/interrupt-controller/intel,ce4100-ioapic.yaml  | 6 +++++-
>  .../bindings/interrupt-controller/intel,ce4100-lapic.yaml   | 6 +++++-
>  2 files changed, 10 insertions(+), 2 deletions(-)
> 

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




