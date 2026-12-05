Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796458852;
	b=QpQrfIcG2/dFqGqV9RomZ6e2JhMXggLCh/49u/cZzByEE/scBAJgya1eKG7kVSHuz1NZ
	 ie5py4op2/Nc0QTfs9bJrth3N5HyHtSKyDHr1CCAv/9S/iFNaSIqC3Lckt+BI1fmPTqrB
	 L4zFCSRQm5Wkfqy9x+905qMegqXoW0i/Cmkjn6TWK3hTFCWAf85sg/IPJBDsoLERyDMBW
	 4nQHUrTFbD3ot3tMMXgfltSwWYfA0aprPfuYJKSe+kvbFa1zLS4HtwGvUW+MBmVQxyBJO
	 ol+9ulqhnKqRb3x/rWumey18YAXmv3PmgrpWcSuQgR16KB7LRvQmaU+LE/1sxBnlZUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796458852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+3a1Sm5EfpTaV/o+XxliloUUqY55LULz/L1lDtjuS5I=;
	b=pd/95BsT8hWqGrS4LEaebJh/OKzyc1ghHsFRtkLAXb1UbvCc5zv3EYemNu76f5grzCIW
	 coxJCxXWyVOxym1Cz2/kgGmvZOKWoyR7/u7DYWhMFp02wsHHEc4zL01/Czfc/R52bA4VR
	 lHWFLaIYms/PbiA7ipB3po6FuMdbpp43NsQe6RIf26oXa95+e/3NDa/SLMKbnad4zOhl3
	 YhIWhTaG7SJsjESIydD2sME0H6Xm2ww+r3HO1U8Xq2GJC1j8RjmugOT5Kev+SWVe0hG4L
	 uTRgkvMOcCorYWaS0tggNqxeNlej13VQgRW/WbCgJfYikweT6372xlr4rRdO5X3QqjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VrKztU3A;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03EC3606A32F
	for <linux-serial@vger.kernel.org>; Sat,  5 Dec 2026 08:20:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03EC3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VrKztU3A
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-387486ad5abso2712783eec.0
        for <linux-serial@vger.kernel.org>; Sat, 05 Dec 2026 00:20:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796458851; x=1797063651; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+3a1Sm5EfpTaV/o+XxliloUUqY55LULz/L1lDtjuS5I=;
        b=VrKztU3ADiTWqLxiRY02fIqdmwNUz3ghsGefY/4Wr2XZBAtDbrBMYtMuE78wcbRa9X
         yrQRcw4vraDRiQ1XEA8zIMXo3wIAgF4xZRnHoLCJBASH220N53rMbuhL4q9hHdute87q
         CM8fKseUii4SXyHusMvZaBGyU3FQwt6e7CuIGJE2UfHriu+yQYfO7iyYgrNQhDnOfS/+
         5b0z3ZXZXvZyVQmdBWgEO9R2rEOJVbOnfRsBglH9i6b4paOo7lIb7ivOIqqJ72wu9s4Y
         Jf+wVQWI5KSvCokRcYlcwO7Lw1mr+8PsBVPnKetgUWzZv3q4cBplQfEcgAFG6k1dn9iV
         XhNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796458851; x=1797063651;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+3a1Sm5EfpTaV/o+XxliloUUqY55LULz/L1lDtjuS5I=;
        b=XomSbm81wJpT2ZF7ZFxZXQJIN4Xz12lO6Mt/SKY8JUS+kQq1v7Kkg0LDRdRKhde37v
         3pmT910wCDjFS+H+tkbgeDM4ygoxSBFUieHU2eugpfTJsYiOZ/0CN95nbC0K1wnhfjIi
         pQmG/eQZhurO2rX33y05hHVI3UR6A5X7Os0jjMFurYkhxk9NF7CW6O9X4cQnAMHi247p
         uccy7kEYBZ/qGG7IHnlr3WqCaKbf9p/LuorB54qGm7Tndnlerd8i3OpRxviYvzrRn8Eo
         zhOkNyfUxr+XAl/dY0Ov3N/KgwlrAQ5YteqOj4ZLeunnBZfbQQ8viLocoelIqcF2Oh/G
         bXrw==
X-Forwarded-Encrypted: i=1; AL+hErEG9ptISxckORTnNyqS/yw9rDMHa4YJZZuQCCj5Jwc6IM1ZHU5Xu1reUaS8t/Zpm0mNx12G2mETelRLXUw=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8TVdxZvON77LtH7ZVLYBo0uPB/QT6xr4bznpP4ACqIrPstKvY
	iKRgyK71AbSdnVPor5AhpZUF4To/yB5TnMHn9NF+svcooz0nv3blmFs9
X-Gm-Gg: AZFdTZe4IBdB+n35SmfmCfMRPruFrspPZU3R5tcEfdzvXtfqli+iFDSa6PraOLsqiE+
	heKwvVVT7OpptwBy36zki9zJ6+0iLVfpTuZ5HfIu4gwP5cFCnhTNEIYXOit9J84g8FZUoFF/dSx
	myf4p7KS0bxAQBrjKBLUmC5l7jCtReyCEcP67b9qPMYuAwKs+A0gA3G26LOK8cgPmjUwlegRiZr
	rAtZfUtDuw0Xt+nEH5FOX03hYd0GX7WlTF2cymxVjHJ8Bapwcn9Jn4L1fhPaGIEoMDBmygNeJsK
	C+ZP7diBlS08QxZH+ofFtjWfj1Wdgm9I1Rz2KsxDq5Yil4SodxeO0znvgoPLBUjKdmpU4ZKMIQq
	jgq6dyAtwhswc15nF0rhS6B1AyzwgUskqFClwZVgHaTjaoIEB9Mv0NSnkw1T7ZaeE9nCwjKNhyj
	6ImHbVeL3EFvbhgOdQmfZjbS6nbyMoTfqzKrhFq6kPipNO01HI/wt6Yfwu17sjFrUS/wAdVVKW2
	gcmntOo4xcONr0jiEN5eqGDZtuLv7+sa9hsuFvtLr0QdlCAvAYsI3EtQXcodbGEAjCOkjoqxdv5
	NzlxDi7WPChrhVNagNJdWq8npWQ31wx8rliWJSQptNJd6ic9WIp8svTdCOOvDfc5JF8=
X-Received: by 2002:a05:7301:d806:b0:386:e571:4bb4 with SMTP id 5a478bee46e88-3875215ef99mr4240010eec.13.1796458850918;
        Sat, 05 Dec 2026 00:20:50 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224312fsm16340708eec.26.2026.12.05.00.20.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 00:20:50 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org
Subject: Re: [PATCH 1/4] tty: hvsi: fix stack overread in hvsi_version_respond()
Date: Sat,  5 Dec 2026 00:20:46 -0800
Message-Id: <20261205082046.2596854-1-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <sashiko-outbox-251156@kernel.org>
References: <20261205063536.2519566-1-praneethb2002@gmail.com> <20261205063536.2519566-2-praneethb2002@gmail.com> <sashiko-outbox-251156@kernel.org>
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

On Sat, 05 Dec 2026 06:53:13 +0000, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Should this be fixed in hvc_put_chars() instead of working around it in
> hvsi_version_respond() alone?

Yes. hvsi_query(), hvsi_set_mctrl(), hvsi_close_protocol(), the
hvsi_lib packets and hvc_poll_put_char() all pass less than 16 bytes.
Please drop this patch. I will send a powerpc patch instead, which copies
count bytes into a zeroed local buffer in hvc_put_chars():
"powerpc/pseries/hvconsole: Do not read past count in hvc_put_chars()".
