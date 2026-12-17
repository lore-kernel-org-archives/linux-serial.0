Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797540988;
	b=GHUdOrz/d8MDYQIfbdFGot2A0vbpCYBRnxPZzGbazoeK+jS9WQMEqn0H0UCrYottcC9d
	 AjchvOcFPtJE7fDQ2NtjeOZUjCE1YF34+wM0YenBhFLVB2ScOqYGT9l8QyXLEFuJj24Zx
	 SP6KwUL1HXE3SIglKIj5Uu98CJ3r6Ov2EQFmBNPSf7wy11hKFgHJXt/xQSdmnT98CzDcH
	 muZyaeZXGkIHUR5s14PReKku/vQJF8dZWvC9DVqVkRRxGJsn8vX+MNidInVytYmzyNaSC
	 q+2tzj/5Eqn7yzHLlc+m/IrbBe7TZhasSt3rvtcM0VP554wJkdyfo2tYgn7+zFU2jeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540988;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=GFNQbhn6xwgsnY/iYAKKlV7hsxnU6PPOgyRfa9xrLdg=;
	b=XEpCLGjKPeUytI4ZNhqNOWx9wsxssos+lO55GGb047HSuIDLPEizDXd4fB2QUpzgb1NC
	 O1I/mH0unZODG/i/g3ZFfeed5bdXfwuFyaF2Hu/U0TimLo7SgkiLU/4nOOr414q0bJuf8
	 36toEV2aNCEUZjAhobsGcMN2vk/iIsdVRnchga+jjd4+HOmoECU2+BR0X0ftE0g6hV5w1
	 pILFM9vKmg8wPz8MXlaMpmyqnEzHkouY2Gr+vLn7ayCZEJLM9RMEph9gZvHxsjRc9bkTD
	 CGolO3otl2i1hujAyxQmdd4S+sxibNvICs/jRa7bxfgwk8kD4ATLOy+s8PAxhh0Jtww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GiVR3SFw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EACE6606A31D
	for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 20:56:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EACE6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GiVR3SFw
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-680b9ae988fso1212485d50.2
        for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 12:56:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797540987; cv=none;
        d=google.com; s=arc-20260327;
        b=Zh08t5fZ81xi6Ad/ASLyqcTm5+/sdfszkVsC68eF7tYZwhKaMd9aWXW/b127EHhgxp
         BEt6/sL+Kiyj3SWGq8w0YZI0YO/+lVEtRAs9vR7kA6BgWi1tmHxq5OzfkR1Y/jr+qD/h
         VwF+nsfFKYm+1tYluqimtRHG+Q2ridaln6POyFEcu8fBojo4aotvvd1zCSkMpll+4M9o
         FUtDntCdDGCis5CsIpKNJuIwm67LiAi0Qr149E7inBbsJ9fijThkTiIC7ndfK2px/M7t
         tfH8v4KvBqdQEPvZoYnREyaCkdihAWVo8K4SOS5q40Q6+DSzfgtRlRLS5bxi4vIvXgnZ
         Cwug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GFNQbhn6xwgsnY/iYAKKlV7hsxnU6PPOgyRfa9xrLdg=;
        fh=JJcI78UdYCzCacm+WezwyE2pVKEkS7ICWBb/I3wjIKo=;
        b=NJOS8sCZtVhQCHQivZMNO5GI+BTHAV/Ii7IaVk4UPOhCl1tkHO3hQOQhVvi3W3ScuZ
         Hu+P4D3QhKbo1JSSZ/zvoKb1TLOyCr8eiKnPWFVJ3rF8QyosFjxyQyKIMKBnSiWWSHMU
         T6v2PSjqrUEg1CQLGryeAbYTNzEp1qKHapq2NpJbvkAIPqLOTmY3tOPb0BYSbnz9XhGR
         /7awG/G91p51YD2K/xj6Gd+aCaqBNJj4o9clnJ2tti23Urrdr2Tk82hjDfn0XRPoQURd
         HwaRLqDNlBpgpPcmUVxc6uWv1xvRIzTYH2jUUXWTX6f+MJkXKwMaW3HRI6GvvKAgFrJI
         6XSw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797540987; x=1798145787; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GFNQbhn6xwgsnY/iYAKKlV7hsxnU6PPOgyRfa9xrLdg=;
        b=GiVR3SFw8wcVlRGQDNlFrmR4+DzDj88zYGU2i4p0KLilW/nCiDyHVQMkeR65yl/sjr
         4VYU+Yf6Ct0D2kVcG0TU4vhdTg4pfwYYBtqY5doTh4tHQj1+QppC9rDj3tX+F4GQ3Heg
         3MfdKCiUc3/1az2u880k+f68xA7D7K7ST7Y2JBcXryngD8zd5tl0/V0o46XX7JQq+2Y3
         XzxiQIFbmKfupT00XYC37UWr1Vor7SIuV4PgEOfHIKi0t1xY1QdNCkCV5E/D+ibHUSxv
         URf/OK3M7JYu8JQaJPP88hhZVU9T6v8WCYAq2nXqowOP+8eAccPWhkKmQq8BHOFQYlMm
         xmJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797540987; x=1798145787;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GFNQbhn6xwgsnY/iYAKKlV7hsxnU6PPOgyRfa9xrLdg=;
        b=ddh6lnfiWTiASzJplxLHSDPwhkCaTmVDfcgixMsMpLo7Oy9nxCJQU0crykoolW0CQh
         fquv3Rs11a0P3WJPSiU+jDouphxszoFd4Nfz/LiH/j0kZcum/Zs5xiYhNJ/CQNhXOrk9
         bAU/mNLvy6T8G5kHydsvhQbJdE6wR5a0OwmNhkUOhO3z2jC0aZSYCY0uFgzfeTbSuOVo
         jIraUsy5Gy7EBDtvG0bK42qGtq9EAn5EGzjH9sN13MhRqPPK1CzARnPRgdhGi6czvSlf
         p1m7xbCRoPdLqxMrXNiS6TXM6luWZhbgX1aVf/eEuYM0cvfSrDCq7/spxy5GZxwosjcS
         MpOQ==
X-Forwarded-Encrypted: i=1; AL+hErF3kq+B1VxS8p78Xb4XMV9BGj39CUPH4KWwnUB/mAXz8ApCwNWiJ5p9rykzLk7FrurqCZp3bK67Na3KqzI=@vger.kernel.org
X-Gm-Message-State: AB4q+uF9rNPT7LBLA70pdUkdje/iiCRQSltqkj9XeXmI0D9YktlFSr66
	O09C79oyhLoTbhNFChe5lL4rjXUm1b5FamFxV9vDEdKx0wpceP6JgEdwJI33LE0jMvZcE8L45cf
	sYPvh+xHbrwu+1QY6xRsjKOOC608UaU6iFBNdrWg=
X-Gm-Gg: AZFdTZcp6sH4n23cgonEMZJjiPSFhmbWKstJD9XW48+9FaFsswqhQJL5wCmgdo14iJE
	cMXu/Z4RnLoPVDDd4JkftlX6HZI3TmBjU6kQ9LzyR0RuQEBI9jrytdypdNuSq06JNhKPQQO5Yi0
	oG0Ed5OhLUK2zrlfJTim5S3PSSuz9+Udz+URcpv9J5UlkQpWj27HLoax9fNCEOVdIRQVMQFe/Cd
	+DVuIX/b0We/gL9SwKZ3Kc6LxZYdhWhM3XVhyhtVVNhi+tAqz9ARe9xjMncDaC7hygWSGvw3AGl
	lU7odMHY2kZYpQRly3DMXpVc6Ul5/b/dx4+EXz/svnk3MltlVJIs2k8nV+nYHCS42vKJjA7rz/p
	dP2bDZgUvZt0gQtXj8cjLYWzc9pard0g50Va+bJFTp41GGQzYN2OyzB2B6szaM5Rg2xLlV9yPS+
	LnhT3FrRsw0FkIsm6+EtvxZ/2HN4nn/ZMe0TDAKYCn02Zn9VIJ09QNfztLPAIUswivBNOfPnd84
	GsXFO0K
X-Received: by 2002:a05:690c:e29b:10b0:8b4:f326:c4de with SMTP id
 00721157ae682-8b7d8a1ff40mr8063777b3.87.1797540987021; Thu, 17 Dec 2026
 12:56:27 -0800 (PST)
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1797409533.git.jirislaby@kernel.org> <80b46b5ea00ce2037d77b40ee2e355d3247caf0c.1797409533.git.jirislaby@kernel.org>
In-Reply-To: <80b46b5ea00ce2037d77b40ee2e355d3247caf0c.1797409533.git.jirislaby@kernel.org>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Thu, 17 Dec 2026 15:56:15 -0500
X-Gm-Features: Aa3M54rTZPw0InfuBh9eM-zOZbK3J6NYzuG1b0hY3IVMqsiRHkpe6VrdSznIziY
Message-ID: <CAEjxPJ6j-tCHoqa-4CH4hvT-ruWn4KJHTtHtJLZdHnXHm6WzVA@mail.gmail.com>
Subject: Re: [PATCH 04/19] selinux: use guard()s in flush_unauthorized_files()
To: "Jiri Slaby (SUSE)" <jirislaby@kernel.org>
Cc: gregkh@linuxfoundation.org, linux-serial@vger.kernel.org, 
	Paul Moore <paul@paul-moore.com>, =?UTF-8?B?T25kcmVqIE1vc27DocSNZWs=?= <omosnacek@gmail.com>, 
	selinux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 3:27=E2=80=AFAM Jiri Slaby (SUSE) <jirislaby@kernel=
.org> wrote:
>
> Use scoped_guard(tty_current) and guard(spinlock) in
> flush_unauthorized_files() instead of get_current_tty()/tty_kref_put()
> and explicit spin_lock()/spin_unlock(). This simplifies the code by
> dropping the explicit unlock and put and one level of indentation, as
> the !list_empty() block becomes an early break.
>
> no_tty() is still called only after both the lock and the tty reference
> are dropped. drop_tty is converted to bool and the comment is
> reformatted to the usual kernel style while at it.
>
> Assisted-by: LLM

checkpatch.pl didn't like the above.

> Signed-off-by: Jiri Slaby (SUSE) <jirislaby@kernel.org>

Would have been easier to read with the entire series sent to us, not
just the SELinux one.
A couple of nits below, but otherwise:
Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>

> Cc: Paul Moore <paul@paul-moore.com>
> Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
> Cc: "Ondrej Mosn=C3=A1=C4=8Dek" <omosnacek@gmail.com>
> ---
> Cc: selinux@vger.kernel.org
> ---
>  security/selinux/hooks.c | 43 ++++++++++++++++++++--------------------
>  1 file changed, 22 insertions(+), 21 deletions(-)
>
> diff --git a/security/selinux/hooks.c b/security/selinux/hooks.c
> index eb948a11a743..3262301b5a74 100644
> --- a/security/selinux/hooks.c
> +++ b/security/selinux/hooks.c
> @@ -2542,30 +2542,31 @@ static inline void flush_unauthorized_files(const=
 struct cred *cred,
>                                             struct files_struct *files)
>  {
>         struct file *file, *devnull =3D NULL;
> -       struct tty_struct *tty;
> -       int drop_tty =3D 0;
> +       bool drop_tty =3D false;
>         unsigned n;
>
> -       tty =3D get_current_tty();
> -       if (tty) {
> -               spin_lock(&tty->files_lock);
> -               if (!list_empty(&tty->tty_files)) {
> -                       struct tty_file_private *file_priv;
> -
> -                       /* Revalidate access to controlling tty.
> -                          Use file_path_has_perm on the tty path directl=
y
> -                          rather than using file_has_perm, as this parti=
cular
> -                          open file may belong to another process and we=
 are
> -                          only interested in the inode-based check here.=
 */
> -                       file_priv =3D list_first_entry(&tty->tty_files,
> -                                               struct tty_file_private, =
list);
> -                       file =3D file_priv->file;
> -                       if (file_path_has_perm(cred, file, FILE__READ | F=
ILE__WRITE))
> -                               drop_tty =3D 1;
> -               }
> -               spin_unlock(&tty->files_lock);
> -               tty_kref_put(tty);
> +       scoped_guard(tty_current) {
> +               struct tty_struct *tty =3D scoped_current_tty();
> +
> +               guard(spinlock)(&tty->files_lock);
> +
> +               if (list_empty(&tty->tty_files))
> +                       break;
> +
> +               struct tty_file_private *file_priv;

nit: Not sure why this isn't up with the tty declaration.

> +
> +               /*
> +                * Revalidate access to controlling tty.
> +                * Use file_path_has_perm on the tty path directly rather=
 than using
> +                * file_has_perm, as this particular open file may belong=
 to another process
> +                * and we are only interested in the inode-based check he=
re.
> +                */
> +               file_priv =3D list_first_entry(&tty->tty_files, struct tt=
y_file_private, list);

nit: This line and two of the comment lines go over 80 columns.

> +               file =3D file_priv->file;
> +               if (file_path_has_perm(cred, file, FILE__READ | FILE__WRI=
TE))
> +                       drop_tty =3D true;
>         }
> +
>         /* Reset controlling tty. */
>         if (drop_tty)
>                 no_tty();
> --
> 2.56.1
>
