Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548249;
	b=FI6gX3SfeiDsJqipS4sVYf/sl7EzTrk1DBgsmkRR9aGSOb8tEslB6I0UwXg2rSRnDbkG
	 Mrl4wgQXpQqm9VmvSoaS6F6q68iJt7D9Ml1SDk7QyYajfjGjoGyRnl/kJNZmD7qfM1T74
	 Fzm12R2Iyg0mKvqXOZZTAbXr6j5FprCLVPfAm/S3mplN5tnCnyuUoA3cmQ9NAbswtCem8
	 CA3UirYoVvWv5XKUUQtqB9pTZWwpkpd6PFOPWa54J241YZHKXJ6KZTo6mrly6CUYU70cp
	 yUuNpZ1yqIsEuvDLQeEHJU3OvuAj/IOnjH1Xy/OHUOWMzdQf/oLR4Jkqng7YBswXGUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548249;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rJ7wUeR19tndxCJmxDiKpwY6Tm45n+xiCzld1R1a0o8=;
	b=eS+bfGR72blzmtds1baaK+uXcluT5hH4N4JQ45BxQngRMZ6vhIJxg7QV3flNa1i0IBHZ
	 f+X3WYtv343rjz35kIbD0DzuSkV7jBg325hA3GLbxnDviONsyznizhKn0Pcp0p6jLIIPV
	 61dzRb3GOG71ae80Q1wI/lG/uLZ/x9x80b+olXDI/7Ur4oTAMM0cANPBKq5anMS0QmUcT
	 xiX5f+BcoSAENkiTG4HYw4ZUCMVJiPqXG5XKyou4fa2bQuztSytWS4W4/nuh2E8vTtLv5
	 TRQknm0sxDGUwFYLIcg+4e82eOiEmm4rT4SpTTs58FqvOmFanJkITItJSKnmO27CAmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="E2ap1/hU";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30105606A31F;
	Tue, 29 Dec 2026 12:44:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E2ap1/hU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E7F01F000DA;
	Tue, 29 Dec 2026 12:44:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798548248;
	bh=rJ7wUeR19tndxCJmxDiKpwY6Tm45n+xiCzld1R1a0o8=;
	h=From:To:Cc:Subject:Date;
	b=E2ap1/hUsvCXkT3uyL1+BfQ+oZkvcQxYEDhD36RvpyiDPdMh3gxwPa02F21ReYH5j
	 cIe5QtZds7SxOBH564NctODVg1fJE/M8reS3DrS+vY4+jiYc52+XLoqDIRQ8ntQeAT
	 l9fVfraIdP3iqp/UlO8wZJOTJaLUAzCO7A2CON7h5v58rc87nXZQ/ebFGK4FOSElTC
	 4Z9wavu/vjGl5VEgfuIbBGTVb9PLBDvG40fgn28B7Syzl94KPe6OgHmhxHgbQqfIC1
	 T8x3MhYvqMUlOk/tuQcDSsIzNbMFYrBykdqv/hN2CT6arPOjQyepdFYAVXkdrwyagF
	 p8Nx4UJS6VS7Q==
From: Imre Kaloz <kaloz@kernel.org>
To: Petr Mladek <pmladek@suse.com>,
	John Ogness <john.ogness@linutronix.de>
Cc: Steven Rostedt <rostedt@goodmis.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Esben Haabendal <esben@geanix.com>,
	Samuel Thibault <samuel.thibault@ens-lyon.org>,
	printk@lists.linux.dev,
	linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] printk: serial consoles without CONFIG_PRINTK
Date: Tue, 29 Dec 2026 13:44:00 +0100
Message-ID: <20261229124402.30726-1-kaloz@kernel.org>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Without CONFIG_PRINTK the nbcon_alloc() stub fails, so serial consoles
which use nbcon do not register. If there is no other console,
/dev/console gives -ENODEV. This affects i.MX since v6.13 and 8250 since
v7.3.

Patch 1 prepares the stubs for a braille console, which would hang
otherwise. Patch 2 lets the consoles register.

Patch 2 also applies to v6.13 up to v7.2. With it, a braille console on
an nbcon driver crashes there, as it already does with CONFIG_PRINTK.

Tested in QEMU with 8250, pl011, i.MX and sifive, on v7.4 with 8250, and
patch 2 alone on v6.13 and v6.18.

Without CONFIG_PRINTK the kernel still ends up tainted by a warning
about the flush type. "printk: Don't warn about the flush type on
!PRINTK", sent separately, fixes that.

Imre Kaloz (2):
  printk: make the braille write path work without CONFIG_PRINTK
  printk: register nbcon consoles without CONFIG_PRINTK

 include/linux/console.h  | 34 +++++++++++++++++++++++-----------
 include/linux/printk.h   |  3 ++-
 kernel/printk/internal.h |  3 ++-
 3 files changed, 27 insertions(+), 13 deletions(-)


base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.47.3

