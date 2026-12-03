Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310395;
	b=SSm+K8WUEOfPszSCZzWOv7hMNVGPCP3mDNN+vWvlaNvX3XJg/j1evmCFJgImSMOU4BfH
	 kKCY/AMZ42FMBWfI0bB7sqRvBXQWzM6RjO4yBN3T+tC13m43jcNTkoYcs/0g/0dVDlNvS
	 v5/n90Do1N9BnxldDVERN8WFe/YWQD318Ym7aKuh4ITBvpiV8yUa7+g046ni+7M4ftSv9
	 6QKypXTFB85KL79dmnClfXi5GS0QWMKvV62X/V/JBqaOgvTNLg1PXBRm0nrFFghpyYHx2
	 cqhHMjCA3Zq3/yridTAGHHKlm5XgPFSAsGg/dQE588GBGva1BKqWhnhJLkYwxgGnhtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310395;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=40ZFJ32QuriO9iLZWkFNXQI5yMmv7PHe32VxJ+UgEjc=;
	b=v9Ck2TOtCaGO/JaqPlGSuDaZMG+inbjd1kXDB4CBj7Oz2+lvHaQtPMV1XWLn7Q5+5fgl
	 +Zw00CYIr5p82Y7cBDmTgo8f69bnRrKS3/U19sg+EDRb9noGTK9awPLmdQ0q/KnLOnkVD
	 fvtTvaxyjY/WFWQnFUxYyzyrbldE9L1sYZJSSE8v5ee3tg6LVhRB1iaCrLG7YqP1ZTIx0
	 Tnp/fXYPXkeqm19clVHX2E0O93upyhASNUUsyUDpF6E/rKi/J8s7wP2rRoKdrAGf0BuHa
	 sraux/KskOnMbT0Q86kVEK2WJzfPfYTO5ys+FTze6tzg6m4GBSI4bdE7wdDOsPDFcwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z04R78Zg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6EB9606A32C;
	Thu,  3 Dec 2026 15:06:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z04R78Zg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F168F1F000C1;
	Thu,  3 Dec 2026 15:06:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796310395;
	bh=40ZFJ32QuriO9iLZWkFNXQI5yMmv7PHe32VxJ+UgEjc=;
	h=Date:Subject:To:References:From:In-Reply-To;
	b=Z04R78Zg0HVYbnbITGVgOudnlO+2zJPmtMN3dlmTRDzfBnYsdRZGxE45t+ZPFMIOo
	 fa/nR/r8IWr/1LUZaeUTR06Z686WU9q6N4f3z3jkbB+bEkT9xHkSLRyyT/kkgzPUrN
	 bitPxLtE99F1IHHD/Kv3OPslvuABL6fDKS5QYGbQBTVQuAioxFOPP0cCSm7CBhySnu
	 sEVQbqNKUkAJ87cpdJRSXdhO1BSeNQDQh2hcusNqhlu21AmV9zU4bzY/SFtPwvWuZs
	 FWlqJC6+dj+dqefVnKhEW2tmT9aJcUlfqnr6Jh+tcMjeHlOXhEacLg+YlHcFPaxOeE
	 oYqBCFln5M9iw==
Message-ID: <5446abf8-83e8-46e5-8916-fd193a72c611@kernel.org>
Date: Thu, 3 Dec 2026 16:06:22 +0100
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
Subject: Re: [PATCH 0/6] x86: Initial support for MaxLinear Lightning Mountain
To: Dave Hansen <dave.hansen@intel.com>, Daniel Golle
 <daniel@makrotopia.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>,
 x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Kees Cook <kees+treewide@kernel.org>, John Crispin <john@phrozen.org>,
 Songjun Wu <songjun.wu@linux.intel.com>, Yi xin Zhu <yzhu@maxlinear.com>,
 Rahul Tanwar <rtanwar@maxlinear.com>, linux-kernel@vger.kernel.org,
 linux-serial@vger.kernel.org, devicetree@vger.kernel.org,
 linux-clk@vger.kernel.org, Arnd Bergmann <arnd@arndb.de>
References: <cover.1796234065.git.daniel@makrotopia.org>
 <5aaff514-3d8a-4b37-92a4-a1eddcdb2d32@kernel.org>
 <33fd9b3e-7b43-4361-a7a1-25c383aa627c@intel.com>
From: Krzysztof Kozlowski <krzk@kernel.org>
Content-Language: en-US
Autocrypt: addr=krzk@kernel.org; keydata=
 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
In-Reply-To: <33fd9b3e-7b43-4361-a7a1-25c383aa627c@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 03/12/2026 16:02, Dave Hansen wrote:
> On 12/3/26 06:39, Krzysztof Kozlowski wrote:
>> On 02/12/2026 21:55, Daniel Golle wrote:
>>> The MaxLinear (formerly Intel) Lightning Mountain SoCs, such as the
>>> URX641, are network processors built around Atom Airmont cores. They
>>> have no ACPI and no BIOS or UEFI: a U-Boot based boot loader passes a
>>> device tree to the kernel. Drivers for several of their peripherals
>>> have been in the tree for years (clk-lgm, reset-intel-gw, the Lantiq
>>> ASC UART, pinctrl-equilibrium, ...), while the tree has no device tree
>>> for any board using them.
>>
>> That's a DTS platform, so I propose it should be handled just like other
>> DTS platforms - via SoC tree. But regardless of that decision, DT
>> bindings rules are applicable, including clean dtbs_check.
> 
> Do you mean the SoC being the one that funnels the code upstream? Or
> does that imply a different location in the kernel tree?

The first, SoC tree handling the patches.

> 
> I honestly don't have a strong feeling about it either way. Grepping
> shows only one other existing .dts file in arch/x86 and it's from 2010,
> so ancient history:
> 
> 	arch/x86/platform/ce4100/falconfalls.dts

Thanks for pointing this - it should be moved to the same place, e.g.
arch/x86/boot/dts... or this code here should be moved to
arch/x86/platform/. The first option is however more common across
entire kernel.

Best regards,
Krzysztof
