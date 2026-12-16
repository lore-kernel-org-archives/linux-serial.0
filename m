Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797455798;
	b=ll7meWQx8U/ufFya7kZPdR51RX4OFFiXlkddIdzDTSnwuX7zZuujmymeynDAhbusbzIT
	 aqNmbOvmcF1GpMrJ6uPhdLCN6TzRtPR8pr1GZEjrU61cX3h0WNg63BTFFXX9u41n0iI2i
	 00s23n+HprokmkG5GHSqyKP8I5OR/JANlDWe7WDjt/OnrgPGj01RwI1bQhdZbcmbJRxcw
	 8tLEbFGABXXPPYJ7T0OJrtdvtrLoyUqDL4maWVm+Kjk7X8wkiLIymCAj66quawt64J1w9
	 9QK9QVArYW3wldNkV1F/pBhYBKnHXD1oRALM8+cQcNkgwhVkqUUYSInaQjSZGzLam2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cYvr9UlbUfFwEH4Pbqa7ToZGkt5AAIaimSMHxgjnV+Q=;
	b=4DXswPxBmU6ljD1vtW8/+DgQ/O5Je9luriMFilFb5ktj7V+Hge2L2uYon2vNcVRCpKuT
	 ev4uTFEArjfYkDz35i8fyWoJbrHtxVxg3Up4kpopJ1WOumga4m53Y3czwX+pfoZUhCXYD
	 rZAMAQF5+8pA1zBCl76C3tdmtzutQo7/3hMXMahT+UB/U+yAxqCLGJ/lhL+TEj1ZW6Kpf
	 u4r/8oclDYOcFM6LkwLX4QsPC8A47wXKI7WV3jhqAfE3qM54kvOEscaEoPTbQHhIlFaYq
	 UCGeL2qzUAQR+mVErUyorYm+MHNevjQQkn+G8J+Ye+QUWUVHWlAtA7JznufR5rq8/HA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vCll19sj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.50
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E730606A327
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 21:16:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E730606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vCll19sj
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c53fc8944cso211466e87.2
        for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 13:16:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797455797; cv=none;
        d=google.com; s=arc-20260327;
        b=sbqxfDr0HHXvxM7f+XCuOSHxxRwBgsrVyZgn2CSOlnB17sZC405CbF5TCxjxSLcsfi
         EDX6XhQhwHNVU9ptojYPwcSAEZc0kpV9M6yypG0+XIOeHCX9CTsrVkmpF7Y1+0BO+e7t
         qMsaZmtl4nUmGFXfonj4FMPA60oVF9nDCjMmTD4bY19Ri12SC9gTtKMEwxPe3pftoZfV
         xO3Jdde2GI1Xqyx5gKJ+yWNuc/e4xsBlYJk3NqY/dpTW4pjL8T6gLEIt5R4clabyhGhB
         f7yVDyQEFO5QLVcriI1n7QmT6E6SunJAWncXuljgBfKGfaHPOVqV7T+FOx+cATlyJiF3
         KE1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cYvr9UlbUfFwEH4Pbqa7ToZGkt5AAIaimSMHxgjnV+Q=;
        fh=fwicoSKB1FNime2XofPJMMAeqFTvYha1s6fIDEVMxvQ=;
        b=U5eaHSpmM7/lT4TRukKOsH+EOSZoJpNbtk6184ZMrxxrapeU+a2YR9RIRfEA20kvLn
         MKdZHh7vEjQ38TFux8gx14NoK1pDuLVct8BosJmk/BU4ZDtMOl1ITCo/c9ktjDQJ72ww
         7G4oayGNhDh070LyXQYwKQSMOZRKUOvv28CjuIhVRfm49NNS17mshZLBr3TBpwpshIMo
         g6aeJ+GxMroGPDnSr6znss+OWx19v/B2G+S2tFpO+fHLrRYmFQxvQ4T7fNOMXakevHtU
         ckGky0qV5ab7AwUszREzqWuUxO5VhAMhpGe5Fy+JAuct3RA6I9rpTLTEDPGXWdBzuHo4
         77WA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797455797; x=1798060597; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cYvr9UlbUfFwEH4Pbqa7ToZGkt5AAIaimSMHxgjnV+Q=;
        b=vCll19sjrjmekOQZcEusdjs3f7tVNx6wGWIZaqTaKv5Fruo/8X4ayPcwX5I2PMHafY
         o0Ss6gyGIEDjPh4yzh83DhKUmYF+KIiuWq5RdRfF8BBZaxCZ8jbftT3ywcnbx2B2q+Mr
         ePG9rw9Ee1A/qUZGJM5TGWZH6mg1fv4mqB+FebK1jBJCGNHZFDiDdbAkcipl7Y5KaiJp
         nrCPhrc0I08dC1kpPOjO7rOLAwY0bDYaimb5xnU97cpdNOfRXG4PbF/EupHxfwcvNlot
         I/bV5JYaGvA/kM7SWFummiwh2CuEVpm3SQ6onlo8zuvomqkBlXLaC3lva17wHUxtM7mq
         3JdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797455797; x=1798060597;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cYvr9UlbUfFwEH4Pbqa7ToZGkt5AAIaimSMHxgjnV+Q=;
        b=ZC+9qtOyKI14aPUypD+4I8Q4xEIsLn5FMaXqAz1C3sah1h8D4RuV9xcSWrVe9XPuUG
         qm58Ij+fqgidgeUCVi1N9k5Par0oWNEP++iN+jBZn0C8gSjLCLrnUfyTGVrGkd6qnkhx
         KhFoMmskZfZQ26aH2ZywCdbprmLkHu5qEnPnJ1HMC04nhMfXQjnv90SZrjf3eMuQNTNx
         M0kod+RVYF/Ho0jtaRBwfr0TAd6oAza7apBjdMGYvLVcb6ZB+hwHy84HkQQCA6vm4t/2
         7hykkQv7fNrm9Vka+bRwecv2p1pIefWktt0A133MVcRDNRzL46WKTJsglkP1M7kqg1aO
         Txzw==
X-Forwarded-Encrypted: i=1; AL+hErF1pRDeUXrqdmNhsOK0xt240sxZ6hsO/V/hCDw0l/GKi5NEccY/EW/ON5cD/IFQ/NDCelRMujB6AtLG1C0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGfLiRJ+eKU/5FhLI/o8wb32ArQs6ItSP+aq1yM8qizqYcGloH4
	2VJfKgQDGASoSt42Wcke9LgsbTzXIC3BzxHPl8hMTPU9ZPf90XMAXvQM1XkkZWNCWEHvGQ6ZvtX
	aroO3J62X5dSXLImGtF0cD26XFh+OTaA=
X-Gm-Gg: AZFdTZcPBqSjWwdF+62sZg3hS7FNEiCFWmuPII3mXlRJhgJw9ypCR3L8CX+q6r75yCO
	E6Jp9Asj9X4ERhozrE7svpRf9Hc4a4nt0sFDFwhVaYuPor/VfDmAae1MqpzqXKJ8+OEyp7Liwsh
	6sg7HoUgR9mUaHKD2V7q0Y8H6upDtIsHrd50XqDfNR8V7AYq8MS19PQ49Bzq2IN9HogZzqqlT4O
	HqdoYBxaCyGpnsPQcl7c+gAAymFwIF064CxSMdko9LJmZ7LGIdfwcGIij+IGEh0nky7+/wtqltD
	LyOpIL6y1hhFiz7I6FJtDFfXMD8b9JY7IP3YOTT5NHNd5kCna2zNBHSHc5qYC4UGzKfxk7aPdee
	Pu756jmFidSWfhphCI06gle1QEzzg/7IR3Q3JFQjDlGr5AniGE7Mxm2rDshZtpIiAKSLZ9mWtl+
	nL4QMRtZim1cW5hzK7RhrtCLHY28fcXA5Qd5+GwNPSaAmSNV5akURCf/QLi5p7bn8AYdulXzHUF
	ZKBqeqTdLgtNu4Wb/NNnD+jJyNq465kVAEP13DxWoPOI2I78ottnFgpflAg3L19Ki/v2oYJ5SVA
	sZwgCXiu2HL0+BEk5aZpEBbfit+QThL5RT7kSFw=
X-Received: by 2002:a05:6512:3e12:b0:5bf:f87e:3d25 with SMTP id
 2adb3069b0e04-5c54bce314fmr1131847e87.2.1797455796399; Wed, 16 Dec 2026
 13:16:36 -0800 (PST)
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216200806.1110049-1-gary@garyguo.net>
In-Reply-To: <20261216200806.1110049-1-gary@garyguo.net>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Wed, 16 Dec 2026 22:16:25 +0100
X-Gm-Features: Aa3M54pCCyeCmmltWjZKkWg09LYS1Vl1zB3PxcbBjyAC8fMncnG54NASgfUBde8
Message-ID: <CANiq72kgBExcPkzZKTmuBFsUWVUpSzpsOsUmer6HmqaOuuvctA@mail.gmail.com>
Subject: Re: [PATCH] rust: doc: fix incorrect rustdoc indentation
To: Gary Guo <gary@garyguo.net>
Cc: Igor Korotin <igor.korotin@linux.dev>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Miguel Ojeda <ojeda@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Bjorn Helgaas <bhelgaas@google.com>, =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Johan Hovold <johan@kernel.org>, Michal Wilczynski <m.wilczynski@samsung.com>, 
	Markus Probst <markus.probst@posteo.de>, rust-for-linux@vger.kernel.org, 
	linux-pci@vger.kernel.org, driver-core@lists.linux.dev, 
	linux-pwm@vger.kernel.org, linux-serial@vger.kernel.org, 
	linux-usb@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 9:08=E2=80=AFPM Gary Guo <gary@garyguo.net> wrote:
>
> I leave this as a single commit as they look like copy-pasted from a
> single place, and trivial enough to be taken via rust tree or
> driver-core tree. I can split this up if people prefer.

Sounds fine -- if no one shouts, I will eventually pick it up.

Thanks!

Cheers,
Miguel
