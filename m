Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796679584;
	b=03oNUNmdT/gnfoxn8SdGJwblNWnBI6+eZB7KDEyHpZd4LuD0NzMiyteIaBCBmIvSXWce
	 tmt+d5Qg+REFeFYXJM/0GtvdwARctYofYoJj2srYrArVvMw3sjCILRJntDs3+ll74UagF
	 Q1t3RBZzJoYh+35060eWi+EMYb/zdJj2yU7G42iHFmISAijEaSisxr5dWXi+bT++EGfL6
	 k/UzJwhbXSTnUSfc8N5ShM8SFyRm8NRhRg5fJW76/leEloPJCtBngiHezR+0lLRN9sEEh
	 sjP6dQQmwuN/jfIhXk3bOdA92oQWXYgcJ0AkH41TJeuHKDYv7dsgMGgs6xtwHUcIsmQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679584;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=e43rJ2pWrWUpNHwpJGIdGR95CUQFa7he+JHVMDNAZaM=;
	b=ni5YNboZSgSRyo2Pmj23RNiWzwFMlBBW6CWBYrlUSyIshPSDHC139HzLnwckM6nj3xAP
	 rQckOZUaBpnZk74b7aR4FgFqzBXr9GPO2WVbe6SuaZ6IrML9rsOnpljFttSKjr2LQfBjj
	 Map+r8CE6/KSOKR9UrhgrZ9/doBCBEH0UPIgUKkYuCZO5CjU8hunVWkyHQ/zu48+2cy/i
	 y7f0KmFey+GRo+nXSHzBfYwqTu4joUAWqBk3DotvtoAVn22F3tSBtpaRlbYsoLzgGzN6W
	 KC86mVKxG5AhsOJJj0QZt8gtTHksg4sXumqmmottsWKUrEq4AgwKxedQXqFZsES79qg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xHrPDxLp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FC2A606A338
	for <linux-serial@vger.kernel.org>; Mon,  7 Dec 2026 21:39:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FC2A606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xHrPDxLp
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6bc4867022dso4260505a12.1
        for <linux-serial@vger.kernel.org>; Mon, 07 Dec 2026 13:39:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796679582; cv=none;
        d=google.com; s=arc-20260327;
        b=N2r4yCEXI7pD1FPmZN5ZyqR5Lob2GINdfusIeAFDK4Jt/J+Phy3mryVTx7EpEtUL5C
         v9zsNPp7dtavT/8CBtCS7pSqv0Or8qqZzIkyTg+tZylsc3UkJ5ZDEVR6qazAMh1WAF1/
         2ZAzOnGaPJPefnFaJyI2I2HUKSjC1j4jziikwxSdDd3kLxdzSzwz/BXhkIVWuqm/rrcP
         KoZEyeZXzdbIyB+QKsOTb4jTdMWWDc3bk31V6dXTAXlsMPoQ1kOVZvcsRGTKUnveKDVY
         tDHmcvbVko4MnCa5YW5X0QxordvR4tbIFtQI/qm8x2ocJLozqJzlWAWsew3pi8LRyuLd
         DqAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=e43rJ2pWrWUpNHwpJGIdGR95CUQFa7he+JHVMDNAZaM=;
        fh=B0Mk/O8zsyYdR8CnPHsQlVCmxndQKbPr5y3nCk8u7qk=;
        b=GisKkV62MJ6v8hkaQUisY/7Lb3YrnVZrLj4VfgFc+TImXMHsI3DpprGNo1iOaLffwx
         K0JXOyn11VdOFqb6Nfe4vwB9vGCoCx/oa4hUwq5P8rABPKgAmz81l/MKzmcpgTdugLuD
         3xaIZ2Zb5rc1jbX/CtBstHU0Y2ftt/wf6/dtEYI+mabE0Zk76saHjXOg+oFNf2y5sC0B
         r6xPEMApE0rF2+P74OCOXM0RnTdDrOLg0lTg1jiOL7lojsZrmJh5OJJweFb3LBVMbGqI
         0gFssVz9G0YfPGxJ6gcyEjdIBExP9Rt2u7ANal/VUzH/KlTwSRZhnnvSXxja7jcXfa3C
         TxgQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796679582; x=1797284382; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=e43rJ2pWrWUpNHwpJGIdGR95CUQFa7he+JHVMDNAZaM=;
        b=xHrPDxLpCAhHcAx4eS5eJci5a5SLu4sl4DOsTlj3293kAOwY45rWojnCoLX/KFl4Py
         ZtMKVRr9UxESGYfpDvHnoh7wBkLdBvbxUYDYiZVuARhxud6oRDYsagTieZSc31OCkGY3
         /yejMIAHstwo+YJCwSlzKTr7uLWrVYR59WsF4MyGL1PChaWwG2DBRmnlO70OXQvq2Skv
         /SI9+OJDXu/cxh5EAGFiq9hRtkQeEgfR6iqSyL6WWe1TzsUd2VF+aB/b1gMz4P1b6vl5
         mNtczZ2gh3pjJzF58+14ln7lath5GXol213li/47trjHGcpsvfXdZXfHvbHMsVCmhtAJ
         fdUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679582; x=1797284382;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e43rJ2pWrWUpNHwpJGIdGR95CUQFa7he+JHVMDNAZaM=;
        b=TyyXn03p/CfgBSTknerKvLmzwgT7Hh5y0Ae2kMQdwR7UpVEY85aOaNFcXGuNHSGwCY
         wth355q6PpTw/qHdebrcggNrpRxQEZhhRbvtM39AKlf2A9DSb18RRb5pCdV6N09CdOe7
         Ny+ohccb12m6MkwmutbibO/R1RRzUp7Ga3p6H9IqG5ro1yXA6KMxRSDmQGXsD9mavSvU
         H91S57WWkLbcn0tJ2vtirZ9GW/Z7lCI9kjqdkpicd/eHwPVkzCsELNXDwOhPQJ1crvo7
         6KeNP71GR8xiNGvyZBgak8Z10CpzMI4qTDfg6arHi25nBSAG2n0ufFMngQwsXz+bVxX/
         Gb5w==
X-Forwarded-Encrypted: i=1; AL+hErHyV8DZIxMW6CkNr3YqxUxjmEQG7lWG89eRcq7mc8D2Dr+M/H+oOjaKYtownVMsfKYpR63r9RGUdJUwWHg=@vger.kernel.org
X-Gm-Message-State: AB4q+uELCt9TY0Me9DnBovzSLq8FAjSQ4PhEnqFrtZwPQOwZIeykkic5
	M7vsk/YVvKCJUsQJ7MT/jL1RF0C5A9JooUoMruhKxZykSrA2fP2AZxcEpKRS1tCUvN1afX9SZy9
	uaNtbq8367lwRhiYjhuOPWcNjPsj+T4c=
X-Gm-Gg: AZFdTZcUxjPeH6e578gDA9vYEs1kIkIZ6YgXCTMMKxq6sCxmrVoZqCwfN7PeEyrxKq1
	Yhxoe/Zl3PdO9F6KgHDPJf4u+msTEnbETClynh7ClFjoPmq0PD4Zeia+4PLykwO/oKXOiCJlB/J
	d6HtcqUpHtP0DDkc3F2UK5DGe6nRxuca07hz2ZpxeNLLNKJKwOfMcv52SrnzL3mbFsiuKQ80JoX
	hQeTtggIGXeFc38enKCiTugycqWnJ/DcPbbY55V144WlaS9Q21zZl5+Y9CmO2+M9bevUFzKIgdu
	APtmrePSJHR+nwUeSzt/Ddcnv8dGnQnpEivh2fa7sh3qHxfnWsYgGiksHedY2pW/qJaGrlZsZeK
	YhTCGZG/YDTPobtGdlYmI3y7tgKgWoCBJ+4hFR2uIG4eX2D+0bFz4mJsm/BetzTHGe3u6Epcwgr
	BTOICMAT6XAcGdL1gLWyQBZgQ=
X-Received: by 2002:a05:6402:1f8f:b0:6b5:7fe8:5275 with SMTP id
 4fb4d7f45d1cf-6bcc1d221d4mr7327377a12.38.1796679582415; Mon, 07 Dec 2026
 13:39:42 -0800 (PST)
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205122309.104396-7-blum@kernel.org> <41d93864-08fc-457b-9c68-04897e0331b7@app.fastmail.com>
 <axaaB18hgF0mUc7t@kernel.org>
In-Reply-To: <axaaB18hgF0mUc7t@kernel.org>
From: Magnus Lindholm <linmag7@gmail.com>
Date: Mon, 7 Dec 2026 22:39:30 +0100
X-Gm-Features: Aa3M54rbLoSU7_hRKNzdBXSJW-mVcKYepnlJ8qvXgoB1nXSAICGTdHZ0z44hM8M
Message-ID: <CA+=Fv5RwWN0QtAxY0sZZqC2ostN1rdozHxjQrH9ngjKdGDoZVQ@mail.gmail.com>
Subject: Re: [PATCH 0/5] serial: Share legacy UART I/O port constants
To: Thorsten Blum <blum@kernel.org>
Cc: Arnd Bergmann <arnd@arndb.de>, Richard Henderson <richard.henderson@linaro.org>, 
	Matt Turner <mattst88@gmail.com>, Geert Uytterhoeven <geert@linux-m68k.org>, linux-alpha@vger.kernel.org, 
	linux-m68k@lists.linux-m68k.org, Linux-Arch <linux-arch@vger.kernel.org>, 
	linux-serial@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Thorsten, Arnd, Geert,

On Mon, Dec 7, 2026 at 12:35=E2=80=AFPM Thorsten Blum <blum@kernel.org> wro=
te:
>
> On Sun, Dec 06, 2026 at 10:19:52PM +0100, Arnd Bergmann wrote:
> > On Sat, Dec 5, 2026, at 13:23, Thorsten Blum wrote:
> > > The legacy UART I/O port addresses are hard-coded in many places,
> > > including architecture code and serial drivers.
> > >
> > > Define PORT_TTYS0 through PORT_TTYS3 in <asm-generic/serial.h> and st=
art
> > > by using them in Alpha and m68k code.
> > >
> > > No functional change.
> > >
> > > Thorsten Blum (5):
> > >   asm-generic: serial: Define legacy UART I/O port addresses
> > >   alpha/serial: Use shared legacy UART I/O port constants
> > >   alpha: Use shared legacy UART I/O port constants
> > >   m68k/serial: Use shared legacy UART I/O port constants
> > >   m68k: q40: Use shared legacy UART I/O port constants
> >
> > I have looked at this a while ago and I think we should remove the
> > macro entirely.
>
> Hi Arnd, Geert, Magnus,
>
> I haven't caught up on all the details here yet, but removing
> SERIAL_PORT_DFNS should be independent of this series, afaict.
>
> Should I drop patches 2/5 and 4/5 and leave SERIAL_PORT_DFNS untouched
> for now, or keep the series as is and have Arnd's patch remove the
> macro? Any preferences?
>

If Arnd sends a v2 moving SERIAL_PORT_DFNS into the 8250 driver with
the fixes discussed here, I'd suggest dropping both Alpha patches
(2/5 and 3/5) from this series.

Arnd's patch removes the Alpha table that 2/5 updates. The Super I/O
cleanup in 3/5 is still useful, but as posted it needs a change in my
Alpha for-next for <asm/serial.h> to expose the new constants.

Leaving those two out lets the rest go through the serial tree
independently of Alpha. Once 1/5 is upstream, I can pick up the
Super I/O cleanup through the Alpha tree.

Regards,
Magnus


> Thanks,
> Thorsten
