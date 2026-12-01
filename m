Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796101442;
	b=4+20buFqnrzi9T7zIe2jyEf6/tFkU3sb0CAUlEX4mb3xwQUAZLjWVuOLw6kPVdNAqnmj
	 zvWbHCYiuZ79nkRDsCoxDtw/icxUNldruEUReKoDFb3/pZ8EH16yjnvLEsZdOymfG5aaw
	 smyq3KVDh03hX8oZ8vXsXPtTyYZocAV2oT5Dcd6Ytwt6fJ2Lk7odpfqz8LbcnUDQM1aLm
	 WAtt64H7S6fLKy9IRT6SmOZTleLqP90RGG5VH2cSFNFmKYR/odTFiYEFaH4cVt1+9mJrH
	 HaZoTYf6BE72ZQo0QIRT9nVIDjxdMtR+rNDd0e1bq/A6hhoZaTt3JcTgf7iT3mOBVQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796101442;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:X-Priority:
	 X-Mailer:In-Reply-To:References:X-NTES-SC:Content-Transfer-Encoding:
	 Content-Type:MIME-Version:Message-ID:X-Coremail-Locale:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=1pJapTymT02FjnF88bEEih3ZverRcummgRkMFdspORk=;
	b=lQDkD9Un3QTWV33bJy9qXpbfZSx4kMn8digljhs6xf5I5/fyznuL8GU+Nvgve9vJ9FMi
	 tg+ooopXoyRfxXkOm/MQ3I4CEuY1mx37Fi3cZwzUGN/iNvaEGU3iD2bFhz/UtwuJNGfxi
	 cLBieoFS5qGh8mEDXESA3OoS+WEUWtl5d4dJfvMPdHMbwtS8lPVQYyz58TEtXPN8rdQiQ
	 EAE64Jzrf4PLWC0eAsfuXKbfgKP9cwXF6BO+3Az1u82G/IioAW/OnZTBEUCXQw60Eo4zJ
	 IoX/+xyMqTzNHs2AmGryEioBIRylJfYq/v+meUIk3glZdyXjN9G9kyQoZQjistpGQ2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=nnMq4m3X;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85B46606A325;
	Tue,  1 Dec 2026 05:03:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85B46606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=nnMq4m3X
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Date:From:To:Subject:Content-Type:MIME-Version:
	Message-ID; bh=1pJapTymT02FjnF88bEEih3ZverRcummgRkMFdspORk=; b=n
	nMq4m3XlJyRbc5sccr6p38zNzJIqQsdhLVsa66XzH7z5fTUB0PAodmmTNmcCoF95
	WTenfm2JcIt6b7Aw1oBe0TGOHtMUZTDU8qSFZlBT5kUKRnQ6Ajpdr4fYGD4BMyH1
	6Oi25PsisjHbhrC8XO+MIVqrATbkDQmzO4qJ46/KvE=
Date: Tue, 1 Dec 2026 13:03:13 +0800 (CST)
From: zl020895  <zl020895@163.com>
To: "Rob Herring" <robh@kernel.org>
Cc: "Krzysztof Kozlowski" <krzk@kernel.org>, longzhao@ambarella.com,
	"Greg Kroah-Hartman" <gregkh@linuxfoundation.org>,
	"Jiri Slaby" <jirislaby@kernel.org>, linux-serial@vger.kernel.org,
	"Linus Walleij" <linusw@kernel.org>,
	"Andy Shevchenko" <andriy.shevchenko@linux.intel.com>,
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	"Krzysztof Kozlowski" <krzk+dt@kernel.org>,
	"Krzysztof Kozlowski" <krzysztof.kozlowski@oss.qualcomm.com>,
	"Conor Dooley" <conor+dt@kernel.org>, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re:Re: Re: [PATCH 1/2] dt-bindings: serial: snps-dw-apb-uart: add
 ambarella,cv75-uart
X-Priority: 3
X-Mailer: Coremail Webmail Server Version 2023.4-cmXT build
 20260511(2e539873) Copyright (c) 2002-2026 www.mailtech.cn 163com
In-Reply-To: <CAL_Jsq+MfGrf+7iYfaB+AKjHxUzXpPhiLxG9wEH214aE+=LMpg@mail.gmail.com>
References: <20261009-cv75-uart-v1-0-38c098efaa99@ambarella.com>
 <20261009-cv75-uart-v1-1-38c098efaa99@ambarella.com>
 <a9e45c44-00ae-4963-b8e5-dbf6ffa18975@kernel.org>
 <6883d29c.81aa.1a16813c5a6.Coremail.zl020895@163.com>
 <CAL_Jsq+MfGrf+7iYfaB+AKjHxUzXpPhiLxG9wEH214aE+=LMpg@mail.gmail.com>
X-NTES-SC: AL_Qu2SBP2bvksi5SaabekdnUoTj+Y/XMK0uvwk1YdVc+MEsjzA6B8nXG9SNkL389+dMQqCmRK4WRFL7fZ0fYR/xSUepdJBDM9NFE1WbkoJEQ==
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset=UTF-8
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <d60da49.44a1.1a22ffc4ce8.Coremail.zl020895@163.com>
X-Coremail-Locale: zh_CN
X-CM-TRANSID:bCgvCgD3F_4SVQ5rgXJ5AA--.3106W
X-CM-SenderInfo: d2oqjiqyzvqiywtou0bp/xtbC7RK3KWsOVRKvfQAA3R
X-Coremail-Antispam: 1U5529EdanIXcx71UUUUU7vcSsGvfC2KfnxnUU==

QXQgMjAyNi0xMi0wMSAwMzowNDozNCwgIlJvYiBIZXJyaW5nIiA8cm9iaEBrZXJuZWwub3JnPiB3
cm90ZToKPk5vdCBzdXJlIGlmIEdyZWcgaXMgZ29pbmcgdG8gbG9vayBhdCB0aGlzIHNpbmNlIHRo
ZXJlIHdhcyBzb21lCj5kZXBlbmRlbmN5IGRpc2N1c3Npb24gYW5kIGl0IGlzIGZyb20gYmVmb3Jl
IHRoZSBjdXJyZW50IHJjMS4gWW91Cj5zaG91bGQgcmVzZW5kIHRoaXMuCj4KPklmIHRoZSBiaW5k
aW5nIGRvZXNuJ3QgZ2V0IHBpY2tlZCB1cCBieSB0aGUgNy41IG1lcmdlIHdpbmRvdywgSSB3aWxs
Cj5waWNrIGl0IHVwIHNpbmNlIGl0IG1pc3Npbmcgbm93IGNhdXNlcyB3YXJuaW5ncy4KCkhpIFJv
YiwKCnYyIHJlc2VudChubyBjb2RlIGNoYW5nZSk6Cmh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL3Iv
MjAyNjEyMDEtY3Y3NS11YXJ0LXYyLTAtMTJhNjYxZjk1NTVlQGFtYmFyZWxsYS5jb20KCkJlc3Qg
cmVnYXJkcywKTG9uZyBaaGFvCg==
