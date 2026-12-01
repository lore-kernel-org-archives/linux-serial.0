Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.149.156.161
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796113846;
	b=BY74gpP8zA4Fd34zouf9Mp8+TukAcOIn1KFPFEQNy/e8fEGXNsd0pjvNMxQGRaqPrke7
	 bmhsNROwUA/0CirBoX+qQrNSHgXnPrdiGLITTuq0TZgx+IG+InykOUq8xJkMC/H5j5ot2
	 F2lWIdJ12sLqmkIB4KP0opCZuB10vKPmhqFB8NIdy0FtGArhMZ5QIXSHMQ1wsoXFjqtkJ
	 j5pUTOHPc7IL10C4YNtttrqr18FY7pWSsbIPytMbtGOZ9zBh93cI484wtZL2uSAe4wwt5
	 RaIalSAkMxLZWc3t4RBM2khim1xB2SYzGZ6TOcWt1FvKPeMRoNTo0TXwLXEf9D07UCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113846;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CMAE-Envelope;
	bh=rpsfgGXzl0eMqRPa4O03OAIm9iReQ99AKRIQG92qcw0=;
	b=ypTQbwFbAWxeZHjhSaeKujlLZYRECyeP16/VAEF/ni9GEdGbcZUmn9dqGuEW4aV35pQ4
	 Z3fzG4cVtoy6I/1gL9fzsBD9hZasZJncMRCMGgH3PPE+jcHx+Sm1gux2DTNPUy2d8CNk8
	 GE/AZKFoCNJYOcqMdQziVY0JAKtevLeMjeGCc4xOE45mDVvdMfo6xzM8CzfFIMsmOS/X3
	 vh8SJlGmJZSe0BWXSCkOxAjPuikmMPKISGTsiVFmUleO+faYEg4VvY38pPeT3DLrL12Qc
	 12+u14U4VlHJBn6cfR7xJbKTaF7SfEd9GS4GJoEHtJbRcErO5wIk1/HEzmFvr4aQThA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=enneenne.com;
	spf=pass smtp.mailfrom=enneenne.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=fB6hYK0z;
	arc=none smtp.remote-ip=62.149.156.161
Received: from smtpcmd14161.aruba.it (smtpcmd14161.aruba.it [62.149.156.161])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DBD8606A32C
	for <linux-serial@vger.kernel.org>; Tue,  1 Dec 2026 08:30:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DBD8606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=enneenne.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=enneenne.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=fB6hYK0z
Received: from [192.168.0.186] ([101.57.122.26])
	by Aruba SMTP with ESMTPSA
	id YJFzxi1U0TDqGYJFzxecxc; Tue, 01 Dec 2026 09:30:36 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
	t=1796113836; bh=5N2ZzSlfeouKyxd/+jSHTT30UimMorNH+rfoGoDZwwA=;
	h=Date:MIME-Version:Subject:To:From:Content-Type;
	b=fB6hYK0zVfzZxjDu2ziyB4AyxWbZL6pJghkGeWkSBoBD7KtcgpzX5vxjuieJwh3BK
	 rn4K5hmjLlEsL8EhOc0l6KYvkVFVZa9mcbUueThY7DMpz/voBHOzCcMRr46eTHBH4T
	 v0QJlNyyeo1fz0yu5SKCVf247nkkZG7iUo8oSRH0GqBlJ14u8bGHoIK7Ydjg1NxQsd
	 85JRJaVBQGxfqlJ+JwPNaXnWthbu9elkNXbbqEGNE3Ap2/tQGS2/O3aMBC4f3+pTgE
	 dUEqn3JYNsZyUvDIfd+0UMLIyY8B3Q4Srie2ZC709vY0X5ZO0WwCzW5SNM1kqjneu3
	 Njd5aoirbH8HQ==
Message-ID: <7ed7c9d8-8a35-4203-8499-0f428a3e334d@enneenne.com>
Date: Tue, 1 Dec 2026 09:30:35 +0100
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
Subject: Re: [PATCH] pps: clients: ldisc: Fix uninitialized info.echo in
 pps_tty_open()
Content-Language: en-US
To: Ian Rogers <irogers@google.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Jiri Slaby <jirislaby@kernel.org>, Nathan Chancellor <nathan@kernel.org>,
 linux-serial@vger.kernel.org, llvm@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <20261130225404.97988-1-irogers@google.com>
From: Rodolfo Giometti <giometti@enneenne.com>
In-Reply-To: <20261130225404.97988-1-irogers@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CMAE-Envelope: MS4xfIa76HrttxmQNvK71EcwCNaHrfCyp7ezdAZu6BkK9banBENH0PKfMYko5H0U+p4FhWuGLDO7B9rhhDVYmGr0nzZYoq0AjxUX+EyV7anWtXwGblGeuZEV
 tUrNfC9GzUn7xDa+XiXm8vujSFIQcYSixJldbwPBTCFGO5yUHGA4NN+SgK4s5iLssopxi1QNfxwLfUxWB3bLeGNgWKYQCQMa05ifyUpaaT8DoQq4+udtvZJF
 EUzmFuOZI0ecvD3npfjk/AD3v/QsXtGdbwv5/t8KE9q1iMtIZzDCl6RoLxlu1tp9GqFqsjyaUEDMb6d/aYMQ4FvUXYTftbxHaxSa+YYM3nymxukWH62Pi062
 yTGPakMMqtGlfe1q9VA60o/Hpgtdbpoxa7C5kZ51b40gkueRu/rXRSoeaA4uAvX2Lsiv0FLwHuhJK/pmngQYhRH+qMSl5g==

On 30/11/2026 23:54, Ian Rogers wrote:
> pps_tty_open() declares struct pps_source_info info on the stack without
> an initializer and never initializes info.echo before calling
> pps_register_source(&info, ...). pps_register_source() copies the entire
> struct via pps->info = *info, leaving pps->info.echo with uninitialized
> stack contents that are read by echo_show() when /sys/class/pps/ppsX/echo
> is read.
> 
> Initialize info using a designated initializer so info.echo and any
> remaining fields are zero-initialized, found with Clang's
> require_explicit_initialization attribute.
> 
> Fixes: a0880df0ccde ("pps: serial clients support")
> Signed-off-by: Ian Rogers <irogers@google.com>
> ---
> Note: Found using Clang's require_explicit_initialization attribute;
> an AI coding assistant helped audit call sites, verify Fixes commits,
> and draft the changelog.
> 
>  drivers/pps/clients/pps-ldisc.c | 12 ++++++------
>  1 file changed, 6 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/pps/clients/pps-ldisc.c b/drivers/pps/clients/pps-ldisc.c
> index fa5660f3c4b7..dc24b2a32236 100644
> --- a/drivers/pps/clients/pps-ldisc.c
> +++ b/drivers/pps/clients/pps-ldisc.c
> @@ -40,19 +40,19 @@ static int (*alias_n_tty_open)(struct tty_struct *tty);
>  
>  static int pps_tty_open(struct tty_struct *tty)
>  {
> -	struct pps_source_info info;
> +	struct pps_source_info info = {
> +		.owner = THIS_MODULE,
> +		.mode = PPS_CAPTUREBOTH |
> +			PPS_OFFSETASSERT | PPS_OFFSETCLEAR |
> +			PPS_CANWAIT | PPS_TSFMT_TSPEC,
> +	};
>  	struct tty_driver *drv = tty->driver;
>  	int index = tty->index + drv->name_base;
>  	struct pps_device *pps;
>  	int ret;
>  
> -	info.owner = THIS_MODULE;
> -	info.dev = NULL;
>  	snprintf(info.name, PPS_MAX_NAME_LEN, "%s%d", drv->driver_name, index);
>  	snprintf(info.path, PPS_MAX_NAME_LEN, "/dev/%s%d", drv->name, index);
> -	info.mode = PPS_CAPTUREBOTH | \
> -			PPS_OFFSETASSERT | PPS_OFFSETCLEAR | \
> -			PPS_CANWAIT | PPS_TSFMT_TSPEC;
>  
>  	pps = pps_register_source(&info, PPS_CAPTUREBOTH | \
>  				PPS_OFFSETASSERT | PPS_OFFSETCLEAR);
> 
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

Acked-by: Rodolfo Giometti <giometti@enneenne.com>

-- 
GNU/Linux Solutions                  e-mail: giometti@enneenne.com
Linux Device Driver                          giometti@linux.it
Embedded Systems                     phone:  +39 349 2432127
UNIX programming
