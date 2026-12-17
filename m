Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797498420;
	b=3YWRx21VjXdDaDkcYWFUi2zdTQFjgPIolIDIykMMJEu4/MpvSV9s31OCZilg/AZGX5QZ
	 Uqhebxx0p59AE6PhU32SnnvrHJVJU5PwqE8OrCoP5nhJPIABeXVa9ZlU4rjjTHSmT44w5
	 tCt1F26HCBjaxK0clImUmwXXHtGEShpuF+XyjclUBFPe6QDEDC1GwuURN+xaGbz8FGTZD
	 i7xl+UVuS/TmxpnPQ8OUcl8czOUoW/KnnKgrBl1sVFASCKP8mM/4Bu07Y7qOAr69leZxW
	 DUFK7aOqicAxFfurU0+rd7A/KpQntahGDhuo+O+qxtlYmqR2lwvGU9V8yp+RGvR4sAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498420;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=seHoHlBoz5vmY+eLM3j6R7o9Einf/OUhFKeBO9dG5WA=;
	b=cIstBlOXZvX3eIJqKPxHfuKI1q4QhmLCYj9xTX1vyal1VKpNcAZNmXDx6nWiFlj9A+PD
	 CnO6nrREm3y3dOWi3flOthaysTGuMwefzUOohiTReE5ScFzRCj0JsBO4+of8fJkqbFY6f
	 CcVTRS9ubM0g8cwToGQiF+yvxJCYfP4zC5rx0678IkeYe961gGjSN4OpqUsT+ejpcCkpy
	 SU2Kt+t2OpE2M2hYPi3z9YCkKEdsRaiLKFh6+N2W68YAtZNv8knjEdkcvnQ6nuXcek9JL
	 rRXdbp3cLQbZDjyDtCf7Tg5cCbVPk2b3PYUoJyRBaxr624SRidPqYnDga/nrxOqPH+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IXemoKz3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.174
Received: from mail-vk1-f174.google.com (mail-vk1-f174.google.com [209.85.221.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59033606A31D
	for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 09:07:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59033606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IXemoKz3
Received: by mail-vk1-f174.google.com with SMTP id 71dfb90a1353d-5c9e7731b34so284349e0c.2
        for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 01:07:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797498419; cv=none;
        d=google.com; s=arc-20260327;
        b=FjzvUIDu6IHkdMgl1K1L+hkSX200LN3LqyfZNmOTzOuOCXZ1mlhj8fTIclPgZYdP0t
         vaZlXB0Oom62XJ+LcewhUdEPZJTrTS4TiV2jccq8zTcRDLRrxceyM23DLv6ZQotRjQk5
         7fbgyWQsjtZe+yT93a1u1njZOqikWojkE3cOZ/n/ihLKifenUqmJi4ncbfxl1tC4j24S
         eVDpE2/1DKhfsipijxeiCS/8SiEAqWYs2jjEa5Aa3rtI0lZXFrav7aMA2ahG5IO7+t14
         /T2AXElzrDaYdaULjMwq9Yo9FuHzuvc/mNCE5yW9UyssxzJXl/3BVnF9bPtNCic1v5tK
         1Q+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=seHoHlBoz5vmY+eLM3j6R7o9Einf/OUhFKeBO9dG5WA=;
        fh=23NzeawzRkb9edUc+JUADdzoL7Q/LQju+tw1tjM2FqE=;
        b=pUjqzR2+ssWE8sN4MVor19MrZQACxOeAJOHKFepNmYeDipAJ67ow2qA9rLRRcgypDg
         NotKvgTjqCOzqGZhYzkBkn8RE6kws+JPMo/tQfGl0Z6Vooo6mjwDyzVDwijdGQElTGgM
         BMY3UlItpd/MJUd3Kno3lDfYWLug2uxvY92iqJ/mqIzNp0+VyWuGcMqWWJzEA2zcpPv9
         DFGufzZq8a1QYCE5CgBRx/tCYrpT6eWVC7vHxZbwyVNhwsTaHTR1N2MUW194EsUpQUpv
         Sy5nvaskb1WHlJukAqydkocbPlVhlvH6n03XrtrCRIe/xsWJYXKYKO3HUN1ipB+w3/rs
         LA7A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797498419; x=1798103219; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=seHoHlBoz5vmY+eLM3j6R7o9Einf/OUhFKeBO9dG5WA=;
        b=IXemoKz36P8iqcAQNL4vG944hpctLlCwbCqNXUFCFdo9Tj4jMMfQRr8uNt9oiZN5Nk
         WRRxNF0lt8B+Z4QzOIL0mNmCKwhNAJ3KMl+u9xld36nqXZRMHDi6nKIJcKv5wKSUA5d6
         ols0+/bLCSDr508zBxb6/hKDl6bwkKoG5xqWY7Bo/sNZzgZrJ08gGssalGx8/m2goNP2
         f2N98IkaJfZbugchniW2wbiRY73bmXfqpig/tEOHhU3hwAE8Z3E6uKBg7XdgQQ0MmXUq
         dhcuH/+LGlcVXLYkt7FKj9ElviQh7vL4feMW7d4Lhjgdtjabr0AjlPwlULsurHlyb99P
         2cSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797498419; x=1798103219;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=seHoHlBoz5vmY+eLM3j6R7o9Einf/OUhFKeBO9dG5WA=;
        b=BzseTU1R1nzJhqh9SjSY/YsTFucXvitcLz6ey+AKvCmbHiOTh5QifJSMslXd3A5GDH
         D586ErnAfmmYTFIwTL8CvuPcpQ3e49JDDGYc7YU5ZM+syCsyqLNij6pLXLENAniCkA3W
         aO1M4GnM/QqEmSHlulaBIE5D8UYhjTYCsqk+6+2pfIDYlsRqqRf6mMNGC8PYTMHhhrak
         4r1zifk+DnoDstOfJjrEbPrlWLljeO4u7wxAFXe6EC8aJyPf+KJ6wGA7Lw5F75BgusFV
         Qh7GaBl0NQ2M6X5bkPj3hijR4hK/fhhl4chnbb6XHteBwn0pSTb0n7Np4DP3rVnjvVjA
         dZEA==
X-Forwarded-Encrypted: i=1; AL+hErEqUpMtYgE5wyDDh1cmNY3BbvcYVoRJovQ7ZbA66mfNyCIOQo/IlCOf8OkkSFyGkyc7OiUaTtnAoA5RkEQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRF5qGrhBCZJTf4xvp9WO1wjPwCEj4dHzxFB5NVAYFEICLrO7N
	kNi1E8LMxGohZZTtUyXBRk6YQPDhya/35CKR8OxSlAINWqTV3YYz7pYOyVGp0jNqBErHTtabN5K
	UPuEx4bSWGkQTrNcR2pEInh+sRbsCHQQ=
X-Gm-Gg: AZFdTZcu7VKbxh/myVllH1ZfmoC7mnMNVMNIMqhRYSUmmTIhHk2Cq2EyXtIqbv6Uu/H
	XoGQNmfv0frBKNfSm9f6HhP7RysByJXBvJINpm7kGo9MnMYdD52GjGKijVjKW5wOlO4eHemBmKb
	GHYbWGmc04XuhB7lmz4jEAG56ZgfVzOr4UOUJt6mC8bNfVvW1otlxn/bA/8wycYYs5JpzP/Adwk
	lctVnnnOv33JyY1GxNh/AQQc8FZV4cIvYbEeQhdJcM3jy0lolMETw2wUT/lGxrlF5rYmmSNzXhj
	3UYxXI464bPH5zDQhclShI/e4nV9nK8zVLn5SPyz6FbkfkYj1fQ/TDh8eDaILH01boECSQVpKns
	45Rp7cL3L7yYj2M8oI9P88fxiExFt1SyPacdz+3cLShd9l22gUK4W+cE0feziPyiK9f8yId2M6B
	R40I/2Bv41WmHE2iDWHY8uD5oCO8w/WMPwAZLi+bxCVp0mJtrUUQEUS1Tt8ZvORrIKp9bvy2afS
	jXKtlT8iJDjLWQq1O8xR7bLrTWDV16q5RZV6bTi/sWwgl5v3Kc6
X-Received: by 2002:a05:6122:ec6:b0:5f0:145a:1b5d with SMTP id
 71dfb90a1353d-5f1bfb7ff9cmr282994e0c.8.1797498419401; Thu, 17 Dec 2026
 01:06:59 -0800 (PST)
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
 <ayJPtwzHK0gRStfQ@ashevche-desk.local> <2026121609-stinging-audio-9594@gregkh>
 <CADvTj4qF8Wm-jCm6NQE5S_Kj2NrCja7Buik7o5_5AM2U2cwdFQ@mail.gmail.com>
 <2026121630-duct-subduing-f71a@gregkh> <CADvTj4psoN-jM0nW__A24TAQh71+m+=Kzy_mVUPUb3bSgM5ZmQ@mail.gmail.com>
 <CAC=S1niTm833gO1aq84Orf7fv2z9-EN1q12=i+EdShNe_6bemA@mail.gmail.com>
 <CADvTj4oYyH2kHOKiDNFtNBL_fmWDo8rgNy+YBH3a61YugSrpqg@mail.gmail.com> <2026121720-blitz-tipoff-3424@gregkh>
In-Reply-To: <2026121720-blitz-tipoff-3424@gregkh>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 02:06:48 -0700
X-Gm-Features: Aa3M54pnlQuRTpFObbtB6gahHjPFi6aaKkwO3GxHO-c58XB0_LehhZtJmXS3EGs
Message-ID: <CADvTj4p5+dZs77-145BczZiqF+Wx1_2omsn_mPC-wMeGFncFWg@mail.gmail.com>
Subject: Re: [PATCH v2 00/16] serial: 8250: fix port reuse, runtime PM and DMA handling
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Fei Shao <fshao@chromium.org>, Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Jiri Slaby <jirislaby@kernel.org>, linux-serial@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Jisheng Zhang <jszhang@kernel.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	stable@vger.kernel.org, Leo Yu-Chi Liang <leo.liang@sifive.com>, 
	Raul E Rangel <rrangel@chromium.org>, Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Crescent Hsieh <crescentcy.hsieh@moxa.com>, "Chuah, Kim Tatt" <kim.tatt.chuah@intel.com>, 
	Vinod Koul <vkoul@kernel.org>, Miquel Raynal <miquel.raynal@bootlin.com>, 
	Ferry Toth <ftoth@exalondelft.nl>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	Tony Lindgren <tony@atomide.com>, "Matwey V. Kornilov" <matwey@sai.msu.ru>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, John Keeping <jkeeping@inmusicbrands.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 1:50=E2=80=AFAM Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
>
> On Thu, Dec 17, 2026 at 01:37:22AM -0700, James Hilliard wrote:
> > I'm just really confused why isolating independent fixes isn't the easi=
est
> > to review for maintainers. It kind of sounds to me like there's a patch
> > management tooling limitation for some maintainers that I'm maybe not
> > aware of that makes handling isolated patches more difficult?
>
> The "limitation" is you throwing tens of patches at reviewers without
> giving anyone a chance to actually review them.  And not helping out in
> reducing the load of the other patches being sent us.  Again, slow down,
> there is no rush here, we are all overworked and this constant churn
> just makes it worse.

I'm just confused why you want some of the independent patches put
in a series since doing that creates a lot more churn which I was trying
to minimize.

>
> greg k-h
