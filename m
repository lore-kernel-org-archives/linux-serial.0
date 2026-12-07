Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796667847;
	b=muGE4Uhx5In0gCbI8cO1Tf6JqQSHSKO7/M1Vs+JrFyloZwQRtfrKMlNbeQrNwDZiYX7u
	 3APS/LV2mryfa8G3nBMhC0JMeWO5yRNaS7r5MBmjTGtGCOPj7IPqLhvPS6nrwirMwNyGm
	 4NogLQ95FsQz03CTO9xNQ1rHVladwMxgDo7XerjM6qd15OwxcuyyNrTqJZIlb9u2gOORp
	 +bQyNrsz0IH1JxSWtGT3W2TvRKbCZprWXALp1uF7H8p4xDTumnSyV6StmWTXNTzU+JaXo
	 PdJyaIqmTxMkfgetffzKKm3rEWR25ezAw/XneQsbzQBm1hxVV3zDsvee4IGDQMa7jXg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=e7IeovZeiXgTbGpL6T/PAaZYKaa5CkY+g2LxQuvzKhg=;
	b=C3Brprl5HD91yqxlXofSp2Vu6NsmL9asl4y08O1hnZh+f/GV9uRkoVOJKfzWXUKMZNt/
	 HVr9PBH0BdYEyrzijbOFHu97NdBwWldWZn3Bwi5Y4CGoSPxB/bMjdPRwcvc5jcJM4Gafr
	 anbUpaCwvafyMYqqqDpMb9wE1NjBWCQc1G8+ZRGihUMc/JHjv+ACpweenDmFGEcaW0bA7
	 qI7UoCWCsJvrteM3DKUB14a+zDMcoVsROWM8lkjI97D3YmlCkpmeKVvilivpm42anUgWz
	 9Zt7bDafsw7lh1ssfELCbtq1ZGYFBM/eC7m38Iwnf3mR8UygsqbiUQ1RGIf4UOoYGNg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lHQcNsqZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.53
Received: from mail-vs1-f53.google.com (mail-vs1-f53.google.com [209.85.217.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FB9D606A687
	for <linux-serial@vger.kernel.org>; Mon,  7 Dec 2026 18:24:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FB9D606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lHQcNsqZ
Received: by mail-vs1-f53.google.com with SMTP id ada2fe7eead31-7cc91ddf447so1126626137.2
        for <linux-serial@vger.kernel.org>; Mon, 07 Dec 2026 10:24:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796667846; cv=none;
        d=google.com; s=arc-20260327;
        b=BSG3N41GdjOseIU78SnC4RP/vKKWA7uoIiq/2Z3c8SNvHEX2yrgmYEUlROF7cZaoeZ
         mkGgVeigyUxzVdYylqVQmCPRI6lxNLkIaxg4MUqcgZOlRsiqFrk3fikD7T/8kutjo3EJ
         NOrnq/y7URzgOm+L0y329Fpx2E7Talr/vvhSUqgCEL07lrnc0mxHeK6JT9wTTFit7Uzs
         nPYzxDJljSRK6nVuAP0830v8Uop62SgHnr2nlGAqgjqrNal2nQ7kPT7qHIwWD6fvXOUZ
         Y4KGEMjCqDoPJN/wLv2akllpJacjBzXAayjlFtrMz4iBo7tsebWNCv9wxEPjBAaZdeE/
         FsPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=e7IeovZeiXgTbGpL6T/PAaZYKaa5CkY+g2LxQuvzKhg=;
        fh=CehHGLCjcO0kM/vUdry3Rc5DOi88Q8p0g4oK6cXGECE=;
        b=oU2DAPjHKEX06zsbukp6kyHLxaaPl6cJ4v5ovp43ikgJZBdYVv2TmebXLhShQIebpz
         luYZP4Mx3LpUzbwGSC2LAuv/nSO75uY4wHVmzmL5bkEI6cA2VzSNL5kOEGzPm6j3vUxh
         3HLqy0GJBiyraJSo5Mx4FuoXYWM7qMV5loPdJFoxwXD3yQbQbIRQDMVc5/rSlLhOeeCW
         dppwVhGHUFOS1zQvDQWgLLKLjeZ8+GAjb1s5Ba5bpzuoFixkuprq2Sd3V2CiSobo58A3
         C4dnaqAFnDSKSJaZV0DqM2OTgpUesJU3xwzW5qEVeqLRdqCFIKg1QWJqP2b0ylQasQgT
         ZyOg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796667846; x=1797272646; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=e7IeovZeiXgTbGpL6T/PAaZYKaa5CkY+g2LxQuvzKhg=;
        b=lHQcNsqZSP1YRg8Zgk2mQogqT6V/1gLtZZjuST/o07iUM8CNKUHjoVtDojpAWZC9ib
         cb4FC1hxAs0xtuHzZFBbmI4fjd4+PQ6O6CxlwXRBMl2pPGQM64xi4WOSPJW2ij37bQRz
         RBWpWzobIrf24omzLzLq6eGS5NdlDAkZq/oWKjZCmzJ3TGEauOR2fZY7D/Ahx3ajxvPd
         BtoiArWLuaLCx9F6sAWMu45PhUmhOS9WfPqgyorogL1YZoIdT55rF6Zrgd5/6d9PtRu7
         ROi63cn0mcCMjDFvWUpNDsfgA/PJIiW7ecPQuQI9uPbdS4UjITYC1pcorB28KzNAEvH8
         vbtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667846; x=1797272646;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e7IeovZeiXgTbGpL6T/PAaZYKaa5CkY+g2LxQuvzKhg=;
        b=YtrE8SK1KYiWSS68HfabXkUJs8c3cQ7XAhltyfxVhphh92fPVDbdmpgHhptNss6q6t
         LhMqtqk4ju2rKSiOnz8PjJW30JEvLvvMqDeE9NKJawbdAVWZOQHPvvVUx/68yxH/bb3O
         9asDC0aL6CMw5YQz7nvXqpITjOmE2h+FJI8AxorctUb+QPmHUe5As9rvmM+QdSCxPMni
         EwWTv+ki7m4MwrL11Nk0c1zfDBMf1f/QUJSf3IOphfh+H/D6Qm0wc2xSCCYbQWKHgPbe
         ARP9Nakvt6XM+mnpxoiHXav2Vg/gXY6OgAGiAnKLVWeI0sUAqn3KO55h/Po/B84EalO4
         N5Fg==
X-Forwarded-Encrypted: i=1; AL+hErET9LZpN+plcekWaM3B/wykopo2JCPHSidPVrVnX1v0GR0+S76TFMaf7PPm671MhAwgI4vDQAl/lbw73SY=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1XMKZRAijvccTIErIScOV9+BMvOirm/Fnh8KUqSSAdoFkgC3Y
	4eIGZGzmx9bDyXqh8I/KTKhkkB4jSlMws8BtvLuPeYEt6KtV/4m3kWvAIt2RzJeb8OP2dJSprnr
	R4fBab2gwx9K6FMw9dItsZ9dA7IblCYo=
X-Gm-Gg: AZFdTZfuLyTvBoIA5rNZPhcbAOodf88vy44oxSeiuZ/LmvYIS28HdM6SwXyTworbQzL
	TQatByxxJCJxV+nqdLN6IM94StAIuJuGG8oxon3Eo+2h4pAKZmEqkL8GYMeSASX6mlUjkxhJjDA
	wV16/cV/ir7YWbvYPl/YDHZRTfGHM5YzcYnomHc5jg2lLlI0UkFX0UFVTzRh/dZSqbToUao3JMS
	iIt+rnu1IaEJCI3l3l5VHrIi8orLkHmu+HxjbVPPibHhmq/55qyt3CXrrQvuMPIXWf1T9icFr87
	LS2m3VI7AvlWxm0WjEP5MOGcOppQR6sjBta+dLEh8qjowWsYj0hi1VvXSzpB2Jm3ciUlh+yxVN2
	+qeq+sVUv2NeSRj+F82zVxoV0B64HtN19N3Lsldr8k3Dp0IA3WS2JCRWp1hT22YZ7YWibROFMCg
	JLNQnhbKDQwrlvGvbBUFPLJ8VWzmV1IJdYFHNnaQTChhh2HTUwth/AOAUQLPsVLq9NFuQL5wrSC
	SoGVmic4ZT6v4KjaA9YuKzWLX3gy2A=
X-Received: by 2002:a05:6102:94c:b0:7d6:5e38:3418 with SMTP id
 ada2fe7eead31-7daec570ea4mr11633168137.1.1796667845971; Mon, 07 Dec 2026
 10:24:05 -0800 (PST)
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204-submit-serial-8250-mid-rx-lock-v1-v2-1-7c773895f58d@gmail.com>
 <2026120446-unmanaged-divinely-cd16@gregkh> <CADvTj4o4CRQBqARWaJXT6GeDXzUSeZ4z3VUgXSHNTYsPrm-W5g@mail.gmail.com>
In-Reply-To: <CADvTj4o4CRQBqARWaJXT6GeDXzUSeZ4z3VUgXSHNTYsPrm-W5g@mail.gmail.com>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Mon, 7 Dec 2026 11:23:54 -0700
X-Gm-Features: Aa3M54owDnKuOcGHz97bGij56Be024OMpqmIeUAO24z_jpTpo5jCXs8uvoW4z_M
Message-ID: <CADvTj4ocX0HKCQP8BRHGw37s7xCQsiVYF2SLBCrPG8F7tQK=MA@mail.gmail.com>
Subject: Re: [PATCH v2] serial: 8250_mid: lock RX DMA timeout flushing
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Jiri Slaby <jirislaby@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	"Chuah, Kim Tatt" <kim.tatt.chuah@intel.com>, Vinod Koul <vkoul@kernel.org>, 
	Andy Shevchenko <andy@kernel.org>, Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, Raul E Rangel <rrangel@chromium.org>, 
	linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 1:12=E2=80=AFPM James Hilliard <james.hilliard1@gmai=
l.com> wrote:
>
> On Fri, Dec 4, 2026 at 3:07=E2=80=AFAM Greg Kroah-Hartman
> <gregkh@linuxfoundation.org> wrote:
> >
> > <snip>
> >
> > Wait, why are you sending multiple patches for 8250 that are NOT in a
> > series?  What order are you expecting me to apply these in?
>
> I posted them separately because the two series that build on them
> need different fixes. These independent patches actually do not
> depend on each other and can be applied in any order.
>
> The series that depend on them however do require their listed
> dependencies to be applied first.
>
> >
> > Here's how they look in my mbox:
> >
> >    1 N T Dec 04 James Hilliard  (2.4K) [PATCH v2] serial: 8250_mid: loc=
k RX DMA timeout flushing
> >    6 N T Dec 04 James Hilliard  (3.5K) [PATCH v2] serial: 8250: release=
 the transmit PM reference on shutdown
> >    8 N T Dec 04 James Hilliard  (2.1K) [PATCH v3] serial: 8250: calcula=
te TX length before preparing DMA flow control
> >   10 N T Dec 04 James Hilliard  (1.6K) [PATCH v2] serial: 8250: account=
 for partial receive DMA delivery to TTY
> >   12 N T Dec 04 James Hilliard  (2.1K) [PATCH v2] serial: 8250: check D=
MA channel configuration errors
> >   13 N T Dec 04 James Hilliard  (7.2K) [PATCH v2] serial: 8250: prevent=
 DMA callbacks from restarting a closing port
> >   15 N T Dec 04 James Hilliard  (2.7K) [PATCH v2] serial: 8250: clear R=
X trigger callbacks when removing a port
> >   18 N T Dec 04 James Hilliard  (6.5K) [PATCH v5] serial: 8250_dw: pres=
erve BUSY-safe fractional divisor programming
> >
> > What's the odds that's the correct order?  (hint, not likely....)
>
> The order in your mbox works. I checked the posted patches against
> tty-next, and any order gives the same result. It's the two later
> series that need some of these fixes first: DMA cancellation [0] uses
> six of them, and H616/A523 [1] uses the DW divisor and RX trigger
> callback fixes.
>
> [0] https://lore.kernel.org/r/20261204-submit-serial-8250-dma-cancel-v1-v=
14-0-b691fec8097d@gmail.com/
> [1] https://lore.kernel.org/r/20261204-submit-h616-uart-fifo-v1-v10-0-1a9=
fb4f79635@gmail.com/
>
> > Please send these as patch series.  Think about the reciever of your
> > patches please.
>
> I didn't think the individual patches needed an ordering note, since
> none of the eight conflicts with or depends on another.
>
> In general when I'm sending patches where there are dependencies
> or ordering requirements those will appear in the b4 metadata as
> prerequisites and/or in a cover letter or patch notes.
>
> I didn't put the 8 patches in a series because I didn't want to imply
> that they depended on each other or imply that they needed to be
> reviewed/applied together or in a specific order.

Let me know if you still want me to combine these into a series even
though they should apply just fine in any order individually.

>
> The two series that do depend on the independent patches
> explicitly list their requirements.
>
> >
> > greg k-h
