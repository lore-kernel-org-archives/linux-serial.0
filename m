Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796415135;
	b=F4tWWRujBaq99ZUXy5bw9HJ0r131l8n9nboiacs978IXlE7/4GdWOlku6YSyWfv9UIp0
	 TaOrCcQMJFhUy82dh1g+49s1tHvI9Abr7cnreFYzqo5HQfqjFJAmPtaN5q4dlu+IrJnyU
	 gFf3SnmHFaiaHDdobxhAWwJ1a6CxP9ZW6YpBwdlQhADn0Tzf5ocBUSZ8wssaPv9AVbo55
	 E/RsWSuf3L0vxu5wTvJ+g8ldJLZMTcgFdGnMCN6E1OdjHVYwDlUyPJDIJw/oybe6fk7ca
	 siu/sxDXrD7fkrVMeNUup8iVb2V/cShH+A0CXdf99SxpUzRPFFri2RU/HcQHQSAXhgw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796415135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=htZnuk20ZaC2s3xUX+J7QBzAfMSMIf1m1Uk836/GsOc=;
	b=j02uezZtXwIr99QM/g4FkS072WABYs6pof8mzBZkdaNvTcM9D5JBG/KfsYAbguS6aEOb
	 w2BFhZvTVQKIjQutMFdfkCvLQjoXvH1cjFJmDg+BEb0KdApfZxWJjj6VJyq2qdrEUDf3U
	 7amBmNIfyrArcYwbJkdrneUG1dBQkTCaUWIlFQjTs/iWA0VfcGYk0pXabub1lK6mmYfMF
	 ZqPPIcr4qOEe3c66zCdXv6evetcdmVIYHZICdPNo852dPnAazKqBij+hqQBOC7Vd2t94U
	 XdgfVB7BZceglLX/GvLK4jMjzYXRMDfKpV+304tJBCBB13U4BhJe6rl6/3S/3UgSzkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=scVA5aM7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.45
Received: from mail-ua1-f45.google.com (mail-ua1-f45.google.com [209.85.222.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BE81606A32C
	for <linux-serial@vger.kernel.org>; Fri,  4 Dec 2026 20:12:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BE81606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=scVA5aM7
Received: by mail-ua1-f45.google.com with SMTP id a1e0cc1a2514c-99e740a7131so574246241.2
        for <linux-serial@vger.kernel.org>; Fri, 04 Dec 2026 12:12:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796415134; cv=none;
        d=google.com; s=arc-20260327;
        b=bbaLupKqJbaB46puh0CkvS1oLF+JgC98oDv2FthWmuRSMRFquZp2Au5AI/uKDu74He
         3rwizwFKL9gYYlKdvAjMSbRDasrtYgsFbaDJ5ryfJUfB9aFGGkHc6QfpQoDT5qXJDRuq
         fAH0OEhvQ5RRsN34UNUhf4Wq3yZ4h8/Vc44RN7CeGiv0gi0aUoPmEro4AsBp2J07OYVV
         ia/bufJ9uQgXEUjsiOKIDHtQSFrY8d9IZNM1ubzjcuARBjC9JH0NmrPyonRqtMLuaxlJ
         jMLPqFJICRHLMXRv3QcVBs6HpRZwR64Ch57NGXEuuPLD4cuxmj1oq89Z0+lRSWrz6OkG
         BUlg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=htZnuk20ZaC2s3xUX+J7QBzAfMSMIf1m1Uk836/GsOc=;
        fh=agadLjXYTx4jdcVXenOOoKpek0W/v2/8yL6TC564U+E=;
        b=Qdpk3PfjlW/EGaExP3wM+IYtvcFUx9G9BoLQwE1ijc1fo6Zy+UaKLOdjGdtZqW4GhF
         9dzBMTASV19UeNC+btM/aN4031ufFDq9Do4zZAqRC9URTORQnxjYT+tUx1UO63VqJTg8
         itO5ewB9nHVjNYDLMq9Hasj8iFtCJVknY0RY/QN24FpkcVogv63UbnANYs15t1NJ9KQC
         cxGPDSc2nonSc7LKZhSgZxgXvnRwKGU+Iulf68659ieTNGzVGCkMJyEWt5KBTcyO8N5c
         8NQCbw/+usuU6kThz6mO3Nkx9sGpO5h28HhP//tECjHBAzs+UVAsJg7grktX9FzrLSYn
         xuIA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796415134; x=1797019934; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=htZnuk20ZaC2s3xUX+J7QBzAfMSMIf1m1Uk836/GsOc=;
        b=scVA5aM7c4ErUTGbw9mJpcY81Ao0uiMGOkyIcfDaMWT8JwpcFZ8njdvhgkLE2LTeYc
         odasM38XlzKDi8GjTa97Ra3wJJRbqPhULxAYY+hhYgmk1oxrNqCK0UB9VCuVNyFtSMQN
         +zNblqDgC6MU7LZiOnjcYq78R56WxfK8TqU/zvj7ippUboX+pNKvmtGhqJ1+ANNZGPzh
         wyhsLZ9c69mHaTiskgwAs5VAxuqdHRfF6sNzn7P9XYyAVnz8Pi+Ux66ma/2fxb/gMVNL
         5cqlBBSt3QRM6aAIeUcd8WPl3aygOcxi/5KhFgS59HM1IfGOnsNwlcdCFxJDGjshT42G
         x1Cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796415134; x=1797019934;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=htZnuk20ZaC2s3xUX+J7QBzAfMSMIf1m1Uk836/GsOc=;
        b=c8tqeg6hwjqCPlVCe12fcefcKdZnBfSOoV9Eq2U5kaUUQMhDqKMgXrWVomniThdXMG
         qVr979gySP4/vPREWy1b6CL4I2Qf8yPA1/P9D0LxFKgbBCljxarm40p4Sfv5C81GPyWd
         yj2WwXKlwE583d2VO8HvjgNSYBpQf1fYuk1V7DaDTRXXtvYU4kMDGfHEEBFFvyRbNZn5
         yTP7brlgwKfwfOaZDeVc97NiTNsDWMDZCdl0+6ngZzOK6+Hxn5JPR7T+Dc8KhyLBLTqJ
         M/PrRaHeVu0nO+dv6k1azgF7Qn0R94PFT9Xz95pnTOzzigyFK6Nu4VMgVBjZQWGBAebN
         qqFg==
X-Forwarded-Encrypted: i=1; AL+hErHW8exqNMygZY8Xsd0M/uXXgqFHYpxLhCPCxL4iQYOPTjoTP6353GuHx4p4JbpgFVlzEMNh24IYD+knAfE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8KjIm0C7OMY32UarrRqENoyDW7I+L/Mlq9tt7dt1opHBdQ0dhK
	VCxC/FmNxQK+IUyCG/B1Naqo/H1qnJAZUv9FXAUsJ8mvjirsYwoECAjTfqRVcMC5Z5EyDXaY7iM
	X6+kB3u6/XPiXK0dVqwg1P0lYATrl9mI=
X-Gm-Gg: AZFdTZcN3z5ztXnlXhQmMJepOL34G/udlNOxKYcJpjddexp9VBIu8BJZDrvH4j0YMlH
	LaOgkjaE24ZiYUHrQKAwB/BB0HTZY0Tl3bfWpxMmQoXWQJ21mGoQW9ioVV93yZxzmltfhIFAuMl
	NQifZfQAepgtgh3DCoF0rl1bysLbMPzryREL2uV2ZaAuxp9mE/+UjJcQLBD8jZweywA/9vlD9GT
	2Wj5n+2scWH6omFOxxegESmssyJ9H9Ryjr3SjZR/HKU1h7k+gYRDrQyWVZCAELPVu03isb66hNc
	cwwAIDW7JMK8BYBr11ckSUJNsAeqJrUYNzWgwq2kxpcGCUo58nw14dMC0Zalc616yWjUJeV7m0r
	mUFJoaX74s6WjsnIuGyt97gF+nlM2X7GsvrY/p4d8/SNbx0NNk/kZ/VA94N+3Hd7N/T9mIIUWcq
	0VrYncVJwz6YPiM4XVdEKwv965Fkqx5HGjOfDIIrKliYycyBhs6RdomIsza6aVIKblvEkOBQt+o
	j2oUf/QEIIquv82L3T7G0t5FA/s2Hc=
X-Received: by 2002:a05:6102:4408:b0:7da:c675:10cc with SMTP id
 ada2fe7eead31-7daec7ea5b5mr3057312137.21.1796415134289; Fri, 04 Dec 2026
 12:12:14 -0800 (PST)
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
 <2026120446-unmanaged-divinely-cd16@gregkh>
In-Reply-To: <2026120446-unmanaged-divinely-cd16@gregkh>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 4 Dec 2026 13:12:03 -0700
X-Gm-Features: Aa3M54r8QrjR4atcmRw72Ro-Myw62nRFJiGsvuhmz0_ROSHiFtHcRRMbSIzHXo0
Message-ID: <CADvTj4o4CRQBqARWaJXT6GeDXzUSeZ4z3VUgXSHNTYsPrm-W5g@mail.gmail.com>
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

On Fri, Dec 4, 2026 at 3:07=E2=80=AFAM Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
>
> <snip>
>
> Wait, why are you sending multiple patches for 8250 that are NOT in a
> series?  What order are you expecting me to apply these in?

I posted them separately because the two series that build on them
need different fixes. These independent patches actually do not
depend on each other and can be applied in any order.

The series that depend on them however do require their listed
dependencies to be applied first.

>
> Here's how they look in my mbox:
>
>    1 N T Dec 04 James Hilliard  (2.4K) [PATCH v2] serial: 8250_mid: lock =
RX DMA timeout flushing
>    6 N T Dec 04 James Hilliard  (3.5K) [PATCH v2] serial: 8250: release t=
he transmit PM reference on shutdown
>    8 N T Dec 04 James Hilliard  (2.1K) [PATCH v3] serial: 8250: calculate=
 TX length before preparing DMA flow control
>   10 N T Dec 04 James Hilliard  (1.6K) [PATCH v2] serial: 8250: account f=
or partial receive DMA delivery to TTY
>   12 N T Dec 04 James Hilliard  (2.1K) [PATCH v2] serial: 8250: check DMA=
 channel configuration errors
>   13 N T Dec 04 James Hilliard  (7.2K) [PATCH v2] serial: 8250: prevent D=
MA callbacks from restarting a closing port
>   15 N T Dec 04 James Hilliard  (2.7K) [PATCH v2] serial: 8250: clear RX =
trigger callbacks when removing a port
>   18 N T Dec 04 James Hilliard  (6.5K) [PATCH v5] serial: 8250_dw: preser=
ve BUSY-safe fractional divisor programming
>
> What's the odds that's the correct order?  (hint, not likely....)

The order in your mbox works. I checked the posted patches against
tty-next, and any order gives the same result. It's the two later
series that need some of these fixes first: DMA cancellation [0] uses
six of them, and H616/A523 [1] uses the DW divisor and RX trigger
callback fixes.

[0] https://lore.kernel.org/r/20261204-submit-serial-8250-dma-cancel-v1-v14=
-0-b691fec8097d@gmail.com/
[1] https://lore.kernel.org/r/20261204-submit-h616-uart-fifo-v1-v10-0-1a9fb=
4f79635@gmail.com/

> Please send these as patch series.  Think about the reciever of your
> patches please.

I didn't think the individual patches needed an ordering note, since
none of the eight conflicts with or depends on another.

In general when I'm sending patches where there are dependencies
or ordering requirements those will appear in the b4 metadata as
prerequisites and/or in a cover letter or patch notes.

I didn't put the 8 patches in a series because I didn't want to imply
that they depended on each other or imply that they needed to be
reviewed/applied together or in a specific order.

The two series that do depend on the independent patches
explicitly list their requirements.

>
> greg k-h
