Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428774;
	b=UaKy/ftxnLREOKH7tMUuZGMOh58571GBRlxF01l2USowP+57bnQ5BTf2t3+5fogmwqK/
	 OsOkunKFKmmQ+sRLARC2chKIslHtBQhKQx/fS76ATvb+G5IPaw1HnQK3njGc6Kbt/gsjC
	 JRSh2PegbWyxeIx3o3Peizev9TdqGcK6PQ2tK5r+F4MwB3ab28GIhjvyYjHI7GK2Om8Yt
	 H42v5MOriY61/TL48hSkafsG3FkjIF1Ja+QsR0NaMUF5ZMpPu4GwbeyHEwoYvPY6uAQHQ
	 I9VM+ADE9GQMohD6Ng9ZaBKTCHjNrTD4VJ8Dso65pjDbuTohGvlnxigVyNJI7L0Ywfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428774;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=lqsawrcCs1l9rUqU7qDI8D7vHVgrvLUcDMJbySAwZCU=;
	b=Usmyk8XK8pgv0Mk5fh6H1/dwI2BD0suu617K+YOhhpANDAhW4MP9sbC/l2QtKgnggqNJ
	 VyZUbtoM9lFHD/mkwCRPN7Ym0nhv25wtbQS4thw6RVKa+rND2M+FDu6Bdaj2xrsr9kcmI
	 xt77nCdYlHh4jH7lzJTM4eqn3Bmjw/fh35seFbxvHJOBzJJIXd4I7SVvV0lN4xO7iNZat
	 vCRZEA3vVtmf36TPnjUb/JrPxVQdeL7eB7oOqNCzE/sD7sYU/VklJ1Yt4o/vyHrmqT5uD
	 JazGHGppMdlv1JgQOWZ55KEefSPnM8TSml1P8tnPQQj3vD88Vx45w+7vGyStcfjKGQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=at+Hxl9y;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3C96606A320
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 13:46:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3C96606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=at+Hxl9y
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-48e47347279so1442015f8f.1
        for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 05:46:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797428772; x=1798033572; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lqsawrcCs1l9rUqU7qDI8D7vHVgrvLUcDMJbySAwZCU=;
        b=at+Hxl9yNtA7qAcAAiwSCU8HQIVe3OKHaK55UGh55gmosCTgZ1wRDXg21ifjR7S9bA
         vXFajX+zcVF/qD7KIULOcV4IRdnogmo7rNdoh5gc1OIcxZ+fbk5VOOyuWgjqIZhLkR/c
         FZh1+xTWZbTgN972OwHeYooijvgbONo+uf421RCKhmZOo5pPUPfESiZzFMUA/4lKbwTn
         795BeGe1ThD5D7mGNkXjn/AwxjOMUC+CnvF7nKuiw7TBuTShuDNXLSQt04XRwVq0eCh1
         3PJW38bJb95gHmd7Tw2slRd8wn28VOWIsME95T+AMzIjonBHb04KyylCmAdlvn00lAPH
         SvOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797428772; x=1798033572;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lqsawrcCs1l9rUqU7qDI8D7vHVgrvLUcDMJbySAwZCU=;
        b=Rt05XtzcRzXb8yUQ8WwFlkQyzQ4rTUPV0yx1V6IhHQ7W3a1Ka7Qr/3+Bfycel+GXRz
         FaS/7KVC6SoaaIxlbtfMvzaj7ioaCGyuwx/c2C5ToC2RSkcm5gmOJLhEHuw5AmB0KWCa
         GsSpaby5uE5MdgDMjjgyww6BzV4dXyT2JcDSf5pH9h+gKj9TYW2uSCDwdcXecBwnsroj
         Mq8A2rI5fxLqsOuWcJs110cCOzl57RZKwoCdWmXZlNw2XXVevw14yllOnGEHnGzB82+e
         7AmeloDuf9bGohU+PjcqKCFd0TESnmDHdEYRWlGNbjWCmziFLF+hZhu338b5C1ldOoK8
         GyZw==
X-Forwarded-Encrypted: i=1; AL+hErFl3liu/2xbIvmpQvwQynNwYLxftt3sK9ZDnmx1YelG4apVWlMr1wVDfhRrHJbN/7RMvE40bDmljjz/AKs=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5T0oH//C2vnlILywZO7/Awl2+HrG18k0onGCqaa+cJZT5BqH+
	l33Ka43bWJ6+PHtCPoAl6di2Kfckb7TIwrTLOlId1NsTp7kcnmBVj9AzSuvIwL5sVwE=
X-Gm-Gg: AZFdTZf2AzzilKCjQpcKZqEq9WgBxnwetp3a60X7VgWtOVAcfvK1fQQOikzlhuuvsvj
	OfuyvtDjDG7WqawXnCsvFDVPmUDVt7isoM3D9/pXq/aN21/Hklje3D3BRLfw8lRUxOQ3IKp6yFZ
	9Z2TQCNnm2KLD7h+RigXYnWDSGxKXaXQjFotElnSaXTOglpYttx322LWoJAsaMK6aUvixSFTYJJ
	Fak8p2lZAeXd+ZW0QvGl7DYLR0VOsUbbTqeGj/tKRxD0iGMVh0c/jqwPp9HswWaHHP17Fay21yj
	08YIBG5RjsQeJNmk/ab458PopYb3Hv248lRCNymBDNgvFlwOky6++UCB2xc40z8I4NiggO2QBsY
	7K765bhIAadHCLboI1ceyXDI1bNB9/EcrqNnKnXCYuVurhDaxiyDLGTTOFwb+NX7ooshfTYSx30
	6OnmDc/NYZ0T89B6BORRhhaEyika6dTTEeodzxGhplNRfrJ5e7akxRlo2NxMFQcqQXYvWwFH4R0
	bxaILUdPy3sZrFVpSE86M40k1gaSOOsaeK9PZaLJgMV9cZJZlV906g+7e7mta2UfTW598CgUrBi
	M11gbKPXudwFU/8I3z4FMu/yit7k32axSFuox5ksCxeJlpj4orQ8DZi911Pvkyf4EZcp8gj0Fk6
	FoIvgRmd7UTQCtlWG1ZF+B6lGDptDvF4B5swmXRieKPxzhoU5c3EKH8dZgkqMDb5tsNGBZPt8F0
	nhmIDDdY8r5kuAglBuD8P88/X6qKXaxrlwekk=
X-Received: by 2002:a05:6000:3101:b0:4eb:65e7:b4d7 with SMTP id ffacd0b85a97d-4eb65e7b683mr795565f8f.2.1797428771859;
        Wed, 16 Dec 2026 05:46:11 -0800 (PST)
Received: from aspen.lan (aztw-33-b2-v4wan-169864-cust3247.vm26.cable.virginm.net. [92.239.204.176])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb639015a1sm728631f8f.25.2026.12.16.05.46.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:46:11 -0800 (PST)
Date: Wed, 16 Dec 2026 13:46:09 +0000
From: Daniel Thompson <daniel@riscstar.com>
To: Greg KH <gregkh@linuxfoundation.org>
Cc: Xionggui Chen <evers_chen@163.com>, jason.wessel@windriver.com,
	danielt@kernel.org, jirislaby@kernel.org, dianders@chromium.org,
	kgdb-bugreport@lists.sourceforge.net, linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org,
	chenxionggui@lanxincomputing.com
Subject: Re: [BUG] kgdboc: Intermittent GDB connection failures with
 nokgdbroundup
Message-ID: <ayKWIW18A2bZ9zjz@aspen.lan>
References: <20261216120825.1396323-1-evers_chen@163.com>
 <2026121620-gallery-stoppage-0cf0@gregkh>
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
In-Reply-To: <2026121620-gallery-stoppage-0cf0@gregkh>

On Wed, Dec 16, 2026 at 01:49:12PM +0100, Greg KH wrote:
> On Wed, Dec 16, 2026 at 08:08:25PM +0800, Xionggui Chen wrote:
> > Hi KGDB and serial maintainers,
> >
> > I see intermittent GDB connection failures on unmodified Linux
> > 7.4-rc1 (6628e7d4c6b2) when ttyS0 is shared by the console and
> > kgdboc. With nokgdbroundup, the outcome appears to depend on which
> > CPU handles the UART interrupt relative to the CPU entering KGDB.
>
> Has this ever worked?  Sharing a tty is generally never a good idea, and
> usually never works.

Agreed.

In the roundup case then the console and kgdb can often coexist
(assuming the specific UART driver is designed to let them) because,
once all the CPUs are halted, then kgdb is the only component
interacting with the FIFOs until we resume execution.

Whenever that changes (and with nokgdbroundup it will) then you will
need a dedicated serial port for kgdb.


Daniel.
