Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796211485;
	b=bnoJK8tItYthAJJysocIQpbaatP3vY3mUcrbE6a0aRJZHQnScACJBFKGjoyPiIhXq3z8
	 OrKKs2XeFVjM9Y+2xPLGA6PPaQAB8hBw7vAI3dLrAit2Q83YnEYFxe1Khu3stlejSDko2
	 d6skaIslWiEaWO27AOCRbxYty2HI/qa4ArjMbps/qkYBl01E2vTvRsbju05eeUprnDGCp
	 IoHk70WrJHPz67dGvFyoGSTEAuoWbecdVBsP8C1j04TMc5DXR6B8JFQtscocy9LnI8byW
	 X55cblyiW+MSFoBxXGfdwRwjuyi1RpI714F/e+7lURcaTlt1B4mtgR8eEdXgucEndeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211485;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=8WHkJSqJQ8Ai5XK6wR36eWvfF/l3J9YjeS7cCRXYlu8=;
	b=SCW7V1m2sHk3nKrG8PA/rnAbBzrnfjGwFqK65i80zAKnMUf+MuGUUSzvk5xMDTbkt9DE
	 T46E6ldPEbBJwdnkK8qxDSWSzo9wb3JQloM0d9LgMkhq3ySbmArQMx7v4w2IJYbhJTkcC
	 ix09Lz3UYJnQ8n8Eck0dkulSBRKqAeQByG6QEuqxNjMq8pTLXZKwN3sYM9X42kb6GJ+GL
	 iwDLPoBEl1zw2ki26uJN4Ms4VM3pa1CPh+XFtj/zep4R6pOpvpAc7yhsKlguERYJRGaI1
	 RaC8ACShJ8Uq//SaQaIOsaYRALVfjxN1/52kPveLPR3fUQhM8B1hhw9akwvdRp2fCYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DjlmY2P9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 490B8606A322
	for <linux-serial@vger.kernel.org>; Wed,  2 Dec 2026 11:38:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 490B8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DjlmY2P9
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-675617e81f9so15062211d50.3
        for <linux-serial@vger.kernel.org>; Wed, 02 Dec 2026 03:38:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796211484; cv=none;
        d=google.com; s=arc-20260327;
        b=BQBx2D/nHxyYxZdKQjeIt1U3B+ywP2ikezQZBQUX1VpKekrNCgyju77xe/n0YY/8S+
         1cWtS7ieXRBijHPbLVcX00nSbwFhu/YhHIvdbWcdBeBIX41RdATbfEdtdHslb3wy4LXf
         16K5PIWkkArt/5hT0Nzawmqy3eoD4UwsxfB0NJeT8eokHFnAzqR6LDasVXlmb4aLtoYx
         bFjSmX/DgVVpgpfib5qV6OQjQd+4PQ+Bbf/8U8LWczBAsrsoAGCmbksIs6eKouFSu5/A
         beG5ZcV8HHUF7zJO79W4nDWHNt7/W6KLScOCjBNdY6/0/gMnLodE86Om01YfMI1X5R3y
         TxLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=8WHkJSqJQ8Ai5XK6wR36eWvfF/l3J9YjeS7cCRXYlu8=;
        fh=/QP+n2O4Hyc4wPS4zFFRlhIZQ4uvqm/l12+HjjpmfsY=;
        b=fiXyxlFShfjJCs/Qg82KKknt1idiQKYEKdcx/PXox9UnQD0En3a7fxXuEzsVWe0U36
         0kPO/67ByW86XGymyrC9XR7WjYptqPYuaLArrcN2QmXkY/7it5TS0ucLHCIX2XFoNOEh
         Tq2AegU9ND6O27L9yn8xc49NFqq8599pezlQy9xPVllEHjx7dPr9oeVo2Eko1fYPQ7J/
         2mHzTNUuEjqGjuNzMZy6dsbTgM6sGkJCuk5dCYP9Bjrdhd+HNvJ6lpcQAe4zRZgxniFP
         ibRTtoESDtixygDwSVSRRJol/xkKKdm1WbwXe6AJzADvNTMWkas7cSFmlv5YRsaoUNU4
         cBHg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796211484; x=1796816284; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8WHkJSqJQ8Ai5XK6wR36eWvfF/l3J9YjeS7cCRXYlu8=;
        b=DjlmY2P9hbankHE9nyyO6QaivumluQ11E34vTpB0GwnrkN9zLQZ+SVge+hFuVwkNfw
         OH2TmIQ05PBq+9VuMFDopg7diZuNKXjA+nUpVFmG1nxlbBBGACsZMrsQo2BtV+M8SwhZ
         812bgPTJadp4LyMnkq07lDnurHqeZiYAbY2W05hGxQoW9pVYm3lOj7TIn8SSOm8DjW2O
         Y1DHFFAFnYC7rXaKnhcuOsaK/bC+lCai0a6KS+SbetvDSVvxPqdhgl7tMshb1jK/yMQO
         gV3yFQwQoMvfx0JzOOjlfZw62TaAm7o3eUpPKvQy9n02KPcp0+YRUUvW39hy9ePepki1
         z/QQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796211484; x=1796816284;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8WHkJSqJQ8Ai5XK6wR36eWvfF/l3J9YjeS7cCRXYlu8=;
        b=ERe0y+0am9VxLd9YpJu8mMpLbJ/6Xw83Gnyy8dR8vY5e25SHcz9jT4ba9NnX77dlGn
         /neR2VrLZA3SQ5R0c2OwbH8VnQZs3mGfiw8HDmodlLVfW2HzyOupoGLC3JlBBPTEtJPv
         ZI8W+vEOP/jzLfG4h0HGnNf6p2O0ErwsMWs0oPHX2EJ1aCXBmBw70cK+su1QUJiImsv+
         XNiHSEwpp2cm61cQUIpJYiKvBJSXDAEFGtNO0vHcZkfcZdb+9sf/9alYRJoyl4obO5EG
         I9XZ+xiRZFxyYF+8kSglV9ZqraXN4OTNEmTLEdQ2xk1DbXWyuWrm1nkTYDpaN+VyioR0
         B6aA==
X-Gm-Message-State: APuU4Z+oV5XBhi5wLQO+iwgm38ftSJhpZmOmRx9P6Rfty/t8wF2/ItKe
	mARhTlBGYcFRUMPwnP3yf2wOJpKrQQ3z5Z7o33FR7Cnn3oIjrV26+g3eBq1rnaHN3UQbQms/Skt
	M3NmxMKVa/PtRQwIqLDIrcNC6zOLLUiM+aS4xaP1ZH+s1
X-Gm-Gg: AZFdTZcQafBE2KHgo1dfocqb8EXsKUUAbpa8FjNA5geAexI/Kn5aKvlFKQlaG8DsbhA
	yW/dJX5zh5UonXEtTdQsciMQeAMipKJbaDMdaKPVEYExkvLzrk7oxce0kbjgdxLF7Zg+R5kRE3U
	ozU0K6jJOwgrBg3hxO7FwNLFuVjxE0YkURv6NKglJSp5Pfb4qequJQJKaypMfjyi/2MdshHVFpb
	yT4xyk/WArLEHxNiOKA3M7w/PCNstoUd9nE61IdzP041uQM3+sghvfEKakrSpKQG6hlXbZ65GQ1
	ILjJ6+9kB9OiV71DmBLyabM6WLqEiN/Z3V4WNe2zIcWZLoKRMUMGpewopqPmetjuL1cXgRmzms5
	oTc/SUUfG6SvhWCRtzO/zu20D5xJANxiZj2KIFsHZNutUzOjnz55WKitqJ4R/KKogU90HrYsAJm
	ZlbzaBmQUrPgngnQ==
X-Received: by 2002:a05:690e:140e:b0:67d:a253:ec51 with SMTP id
 956f58d0204a3-67df43ce1f4mr17468411d50.31.1796211484200; Wed, 02 Dec 2026
 03:38:04 -0800 (PST)
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202111032.981532-1-nithibert@gmail.com> <sashiko-outbox-245597@kernel.org>
In-Reply-To: <sashiko-outbox-245597@kernel.org>
From: Nicolas Thibert <nithibert@gmail.com>
Date: Wed, 2 Dec 2026 12:37:53 +0100
X-Gm-Features: Aa3M54oTLPc53s0jOsNq-mUMNi5atOFMIeR1_VpZml3_QSuNJCyrSWM8328Oa1U
Message-ID: <CAKA8V_8cGdSDz=GFRrwNjDhttiv4U95sJzehBD=EO7HnLwuhLQ@mail.gmail.com>
Subject: Re: [PATCH v2] serial: 8250_of: set UART_CAP_NOTEMT for ports with rts-gpios
To: sashiko-reviews@lists.linux.dev
Cc: linux-serial@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> - [High] serial: 8250_of: setting UART_CAP_NOTEMT skips uart_config
>   default flags
> - [Medium] serial: 8250_of: gating UART_CAP_NOTEMT on rts-gpios misses
>   native RTS em485
Thanks, both points are right: setting the capability before
registration drops UART_CAP_FIFO when there is no fifo-size property,
and em485 also drives the native RTS. I will send a v3 that sets
UART_CAP_NOTEMT after serial8250_register_8250_port() for all ports.
