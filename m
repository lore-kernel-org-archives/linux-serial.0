Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619601;
	b=pNTMQeToy1pzHRLw7nwaGIGrxDrCF9kestKO6bx2uS35Z3spqo11o4g+MS3XIAZlnLGg
	 zxxJK/ziTYzXIhgV6/74uraqgrV/DkMOU5x1lgtxjvc8Pw9ULqMo31d8ONuk7omb3KpyB
	 ndD/qP8AN074r/Y1fyEUagPzqRONQhTUjtkmkjKvn1n9px8/xBNqoY/VwDLHLA5w/Y1xJ
	 2KtujrJNHvqQlkEzfDCRNJz1E36O07iTgyRBGINtKoWGgAlKXA7Ib+P+tDC/xJzI57Hsx
	 wcya1h7uSNwNMHfFpRQRwabUsCKvFRYXsjdj8za5isnzttnqiCNLwmYpbWvjcxZwJ0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619601;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=S8yBiJ4QlkFsH+96jfqcOVfg02jd5fUUSuP5c/yBPLI=;
	b=r5Kh7vGifWWdSLKsKbC1kV/FUNS+nOrPhlh4lvazmnmSaFnS+i/UVHKGXzruKho/4iTt
	 PxUt1pBxYGW9v/SuNOfsk7ZOIKhV/F7xbsP93NXg7xot/46ilUDMrm+bEpthbMq4zqapT
	 2gS/ZGgLyKKSQuZ333A+/JjFVOhJ90e8YuxjrRachgEF9fXLfMKAiwht96TWwF/ogIizF
	 rUUPcJkxyAs2befQFWsxTDGV4gGFC8SUabWhx5PzR6CB+tWphd2zJAPal6/rxncbSvZSz
	 2D8tj1Hp8abTlDnlmi/2JhLTb196LLzjilzO1CHz7Vnv2KGxVUL3t/zgM93mLw8XW1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wF1LNpLt;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CCDD606A335
	for <linux-serial@vger.kernel.org>; Wed, 30 Dec 2026 08:33:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CCDD606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wF1LNpLt
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so45225985e9.1
        for <linux-serial@vger.kernel.org>; Wed, 30 Dec 2026 00:33:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798619600; x=1799224400; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S8yBiJ4QlkFsH+96jfqcOVfg02jd5fUUSuP5c/yBPLI=;
        b=wF1LNpLtYnlqHvteeKuR/91TArqMY4RrV3SxQ5bwHHl0ZnlwYbLLTOjRUEodI39Dv+
         gAJmmkApj8NPwt8MMvr6Rql5MhluvqTs8ZcYDjrzGh6k1SE1Fn2rRccukTIfHuD/T5KT
         EMeXzHmoU12Qm/ng4yUYQBzm2Rvlh31XuxEHbDyHEt39u7dePhOq6BIOO6ZdHBiXc9Av
         +EjU3aOnNZh+XuB5AnQAvzB3YRgUXX+Uej9/q2SFsKaD4mOGupBMRrlLcMvOyxmKXxhR
         N0nG36sCm9OLMljbQdmqfeM/1Tnrhnwmm9oNqWZLLjCPtaHHob/dA8ppEGxDHNY3mKLU
         xg+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619600; x=1799224400;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=S8yBiJ4QlkFsH+96jfqcOVfg02jd5fUUSuP5c/yBPLI=;
        b=LFB+HDalyEqiJjkW+BX16W1upId157DXj8+T/UCWyaLuWYcB3VP1RTjfe50FpFzmRQ
         Ok4OV5nf9hEHTTRQDBJWqeitMYfTjLTcY38C7DBjzYVu6m6jN5SzAUavX2UrWuERZ+GH
         pXydMnxTIJggV6Ene/aBSMlDqUgVpUiPh04bUehCIEkQrBf1/xILK/VuUXuQxE18POUc
         sCDZmVfAK/7mht/fZQEoAeFuskgGpTgwn9QEHCRwImrnAl1P6pG8rSDjclG/RtrQgJHC
         6VkADGr/H7lfcss9W1Qu09E0OAGd9fifYfJx1NWtv+NsffmJY4+q4Egc8Ryy32CHv88M
         jTkA==
X-Forwarded-Encrypted: i=1; AL+hErFsi/jkej2sgoydP4FmP2O3kLqZfA1JAdGuoJIH8XfwH3B6kYOEFCmI+Pd9WKIBGQca27UgQ/EQ365Dyww=@vger.kernel.org
X-Gm-Message-State: AB4q+uEaL1r8bLYI8c1vIX0S5HVxN7yL9MLtrPBO/ws6vVHG8cv5IcpB
	rN1gKiYOGDVq+9mmGsC9/WfffXI4AKnTB0Km8fFuoBBnvLlW2OlAQnhC
X-Gm-Gg: AZFdTZfqP4tyFEFoKS0pnzkkuAZWQYK5Zze9QMRL0BVXnscT4KeipOtGtrIWwtlVR/9
	vdRvaojrQf0my7gItzgTbi6U6QRkFiJf6100p+Q/znybQwZE8snFfQWUEBcociBfz1od+JrHvOn
	LYU1CAEhwNt3oXovdwO9u9tAPVI045tPFw4ECFA3ZBHtk/qAaQCN06B2EQMvvTE1NBuYNevu8BZ
	cJDB+75wq35QQRjJZVjBz06cOWouDAaxhR+soXxgIoHO0TYhxJBCivXi6BVRRigyoKkbjirg6WT
	rglsGZT9QlXC8pM95v+FThpAMwe6LEhGNOZ/+G2TeUCS7Bt83p6NV+1uxD423O3sJZLB6dTpFCf
	R+BZVWNFUSJmNNIL0Ey2qLXxg0Gn+roCdhCntEiJyz3BkGXTsuKP0zpGA/IW/Vqe2yuytCkuM/l
	4v13BWvJ6iYgJsfW6PGikIW3bb1KUa3VQRDx+H63Qkj+M3Xd8aQOFc5J77Uw55kMYUcGMZvgD5k
	p1Uk1YUl+jxBpdT9EoeLq1OJ0ciF7B09R4zb3kX6nA5jqJGanS9YMpqWprX5YdnzkTpW27mq0EH
	W6KalZ597zvJK+3P3hM14kv6X/Yd9M11l46G2dAx06yOcM7f9VIhah5umB4Om0+Dd7USdZatplH
	OCZG4a9iNo/3qidTL4gXeAppKzxRi7+tr35uMyP0W1o/uU7NpsqI7K7A6SLYja9nAwYxf+pe7is
	L/94UAucuckJFNUHwWfCUP0HU=
X-Received: by 2002:a05:600c:1d02:b0:4bd:d20f:7991 with SMTP id 5b1f17b1804b1-4bdd20f7c8dmr376269655e9.2.1798619599859;
        Wed, 30 Dec 2026 00:33:19 -0800 (PST)
Received: from MYL150-3871.localdomain (57.11.28.93.rev.sfr.net. [93.28.11.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101d0a1sm843782205e9.5.2026.12.30.00.33.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:33:18 -0800 (PST)
From: Nicolas Thibert <nithibert@gmail.com>
To: Michael Uray <code@uray.io>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	linux-serial@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Heiko Schocher <hs@denx.de>,
	stable@vger.kernel.org
Subject: Re: [PATCH v5 0/2] serial: 8250_of: set UART_CAP_NOTEMT for the RS485 emulation
Date: Wed, 30 Dec 2026 09:33:04 +0100
Message-Id: <20261230083304.1393-1-nithibert@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <179856777125.3973996.965430780445936474@uray.io>
References: <20261229141946.941129-1-nithibert@gmail.com> <179856777125.3973996.965430780445936474@uray.io>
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

Hi Michael,

Thank you for testing v5 on two kernels.

On the extra bytes after re-enabling RS485: when RS485 is disabled with
TIOCSRS485, uart_set_rs485_config() restores the modem control lines
with set_mctrl(port, port->mctrl). With the port open, RTS is set in
mctrl, so the direction GPIO goes high and stays high while RS485 is
disabled: the transceiver drives the bus. Enabling RS485 again drops it.
On my board I see exactly that (GPIO low, high after disabling, low
after enabling), but no extra bytes, even without tcflush() before the
requests: 300/300 with RS485 disabled and enabled every ten requests.
There, DE and /RE are tied together, so the receiver is off while the
driver is on. If /RE is tied low on your board, your receiver stays on
while DE toggles, and the edges on the bus may be read as one or two
bytes in front of the next reply. Could you check how /RE is wired, and
what the extra bytes are? A tcflush(TCIFLUSH) after enabling RS485
should remove them. Either way, this path does not depend on
UART_CAP_NOTEMT, so it should be the same without this series.

On the missed deadlines: I could not reproduce them here. With v5 on
6.12 at 9600 8N1, 3000 requests out of 3000 were answered within 180 ms
without tcflush(), write() took at most 0.2 ms and tcdrain() at most
29 ms, and 1000 out of 1000 with flash writes running in the background
(tcdrain() at most 27 ms). As your passive receiver saw the request and
the full reply on time, the direction line was released, and the time
was lost on the board before tcdrain() returned. Running the test with
chrt -f 50 would tell whether it is scheduling latency.

Thanks,
Nicolas
