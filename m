Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796166816;
	b=iisQhBp5lTLDPEOGSpDJ7V54Lzhv0B8h/IOwYcU7a8V0eTlTuT8n8JspsuapZFjpQSiH
	 ZYxOYdfaTAx6VxNm41ByAwduzgZzroYcqGeDC4uGw3gnbg6eBKnXsmBa/41Fm3ClusXDQ
	 7g3YkFJbeB4z6rtvT1mSgtnnJA5bo0keuSjOC3rz30MWTCLh506oeP6aZO/07a5cnfbr1
	 xc9IQII46znxfw6Krd+49Ch9ehF6IOlCkPOfkuYJ26YCCym+uT4EkP/g85qmbU8nsQEEZ
	 utpZ0DrYb5RhAcldO5qZRMUo17qXRJpY5iq93i2IBcRptCw1o97adnM3MVI07UM5TKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796166816;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Jyk+NNx43NGTaAjIQofXoAlqCixqtuzUEp0pNu1JB3Q=;
	b=CVzPlKZUZ5LBugVnEATtKwX8pD/e/iDq6GBtypEjQxH2KTXGFMd7m4YTM2TuZeR/YH9a
	 i4ywn5bkz8NAsFciahSVO7B/4rRIfiEEcVMn2K+86woM0vXRHDnZUpYDQVR89uQXzEVK3
	 qU+DY8oXLI4uID6IGxtZMJLJY7i1U94uuBxu1sznjGGMButu8v9FVN8O1so+2k/7p9A20
	 D4iQag9JxhivIVig2DLTplzAbV9yWq661Fjbx65SSW94HEB46jiotCv2iuFY5wHHllvfD
	 OWpB7pZ+mlRlTifgvdjrAhO/hhyfaHzXHUAGBSYoxLohFiuuPRFrpSbksOM055utUdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OFQDjrKM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22725606A31A;
	Tue,  1 Dec 2026 23:13:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OFQDjrKM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFD101F00893;
	Tue,  1 Dec 2026 23:13:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796166816;
	bh=Jyk+NNx43NGTaAjIQofXoAlqCixqtuzUEp0pNu1JB3Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OFQDjrKM6X7aumwGnX3Sk6H7DOwJRcOxmU9p05TrqLyMdY5f520e7OExcwe7OzklD
	 lJO+5fU/5WapR6eQZMdIJfTbmGv9VXh9hM2NoGgg5A9kLYKiOYgMvRdJvt/5a/z/i+
	 X0QBsjeAvvCTO98hU0qSVLo6ycFIwIe+FW1+cdhZ9mPG5g6BrM8URQut5zoJ0RFvXL
	 VbYsEEAWqimBajliugsTa7tQmegZ8tq8nXFk6gcrOy0TsTo/Rt1tqGgSPBxJyFmt+E
	 be37GnCXzR8+7YU6NHiKfPllfjw9wzNJYCVS4aByeUXXN0jXDS/4uQwizr12lqO9Cd
	 tK2I7A4uMZHlg==
Date: Tue, 1 Dec 2026 17:13:33 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Han Gao <gaohan@iscas.ac.cn>
Cc: Michal Simek <michal.simek@amd.com>, Han Gao <rabenda.cn@gmail.com>,
	linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org,
	Anup Patel <anup@brainfault.org>, linux-riscv@lists.infradead.org,
	Yao Zi <me@ziyao.cc>, Icenowy Zheng <uwu@icenowy.me>,
	Samuel Holland <samuel.holland@sifive.com>,
	Paul Walmsley <paul.walmsley@sifive.com>,
	Conor Dooley <conor+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>,
	Jiaxun Yang <jiaxun.yang@flygoat.com>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Inochi Amaoto <inochiama@gmail.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jassi Brar <jassisinghbrar@gmail.com>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Drew Fustini <fustini@kernel.org>, devicetree@vger.kernel.org,
	Radu Rendec <radu@rendec.net>,
	Zhiguo Zhu <zhiguo.zhu@linux.alibaba.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Jiri Slaby <jirislaby@kernel.org>, Alexandre Ghiti <alex@ghiti.fr>,
	Vivian Wang <wangruikang@iscas.ac.cn>
Subject: Re: [PATCH v4 02/13] dt-bindings: mailbox: add Zhihe A210 AP to E902
 mailbox
Message-ID: <179616681320.518235.8303667816665137565.robh@kernel.org>
References: <20261121-a210-scmi-v4-0-4a795a0a9fc9@iscas.ac.cn>
 <20261121-a210-scmi-v4-2-4a795a0a9fc9@iscas.ac.cn>
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261121-a210-scmi-v4-2-4a795a0a9fc9@iscas.ac.cn>


On Sat, 21 Nov 2026 03:15:48 +0800, Han Gao wrote:
> The Zhihe A210 has an E902 management core next to its application
> processors. Each side owns a mailbox block and rings the other side by
> writing to its slice of the other side's mailbox.
> 
> The application processors ring E902 through their slice of the E902
> mailbox. E902 rings back through the application processor mailbox and
> writes INFO0 or INFO1 there to say which of its two doorbells it rang.
> The doorbells carry no data, and clients such as SCMI keep their
> messages in shared memory.
> 
> Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
> ---
>  .../bindings/mailbox/zhihe,a210-ap-mailbox.yaml    | 67 ++++++++++++++++++++++
>  1 file changed, 67 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

