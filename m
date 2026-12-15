Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797334291;
	b=pTp9gACqjEPsJIX1RPVGwr2yMT8Hh+bMissGyl6cIYHIJCHwYO7KoJ7iuGXK5DGVQMc1
	 T6yu7z++aEtwqQw4Vn0/kiwVHrNzh1Z8yEVCW6NwPc+VYn3yCLQfk1DXKdOTAqT1f4u3m
	 Z2Cu3mMEM/xxXKciXhF8FG7Wm9dM+WQGz/fV/8LX3Ut5M9rPVI2Vkte1XxhjaXQJcDsha
	 G7w9U9mLkWJZ0rbPQKSPHkFTSOUjAgoyA8OUrF8mD6M4Jo49lZT0myUvIymWWZfaQeGdJ
	 X4UmV97XX9Dnd/7iIbVDKy8XvjI4V6osVJcpJ+KmZUWiOjEh4M/ORRTTD/KiYRGKdeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334291;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KF7f69RNscW86spiaqPMinRrQ7ZB5tEFSvCgMbiRme0=;
	b=NkD41PczeUtYTUHezbqEye4GPgWEE1RJNEGNcCPLMEAj6Zzhc7zer7c05FWRtmVwEKxi
	 /CvsWInGGAOrOjCUSUhHAAeeTF1P5iKS/8I5M7sg4ojvFOWDRC1Gg1bR5TwW4caV8pFiS
	 bPszyuVa1k7a0PtpCenB1LGzzWU7bMFNfCd5USs3Xi5bjGAqMkhIS/+GDoLG2fKmqV5qo
	 Qe73vwrBabdq/yuB29K5Yk0VUrUKnSQn3WVdlsOmAENfzvLR1QR2S6EmFYIrbPzhuJW8s
	 spRA+llovw7d/ClDbAHVdlAbcOTd69ChAJEdqiafZEC17Ruvr+Qq4tCBTBQDiLPRNyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HKeYzAfQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IlnrLQtp;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0E73606A31D
	for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 11:31:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0E73606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HKeYzAfQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IlnrLQtp
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9CCji4125896
	for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 11:31:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KF7f69RNscW86spiaqPMinRrQ7ZB5tEFSvCgMbiRme0=; b=HKeYzAfQ0mlyncRu
	oBhxsW98ZW0KQ43HlrPLhff2Ctm3M4souOrBg0zFjv3YT8BZPKgUMAcPCil/4X1B
	MgaKJVabY90lQZ7N8h9mV6A6MWCeVKdsKFuOAf21ZHttG4V9TViSmBvejba6q9+3
	l3Vwa52+rMs+axLpxWXHgzjEkMNMRmcvCPoT4SU9BVNBAr1om2d1hW04woew7vIy
	+ojxbDbWLe1DXgpaVhmkDl96erNledNe//39Mtwh+NL7NZKeEsSoRLKENAjDlcdY
	1i/+rtQgSrY7VjaXYND/bJFHHDFAYdkWzSHKMLBNQioj7eSegSm4DQqd5NeDyOfg
	v9+GfA==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf2ge2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 11:31:30 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7cc081f3066so9128137.1
        for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 03:31:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797334289; x=1797939089; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KF7f69RNscW86spiaqPMinRrQ7ZB5tEFSvCgMbiRme0=;
        b=IlnrLQtpRLXfMQMpAah9z75aej/SMTEmLgTwGkYs4RDkYqZN6aQapZbiihbR52JUSm
         2ltCzVIvOGkG9xJQ5M9DbpVGtAuV7qvgMwMnYlmgZU6EZt9RJqlbojQFAWtl1xITeXho
         06mzQC3/qqVqg1Pd16OhdQs3rVBw6gLjILUWgfgKC78G3EcS3X1ojIKDTX9+EbFYIwzO
         DvafWfley5aob7BDIhH2jc/mwqeiOA8w3DV+4NS/BgRKMG8BL/IF9FhnkA6BNKHINVsN
         DK0Og+7AoFOkGnYgz0zU/5oCaVpi6J83/ttbUJA5M8UsoahsQ1ArAtzxgG8weRFo2kq8
         fZqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797334289; x=1797939089;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KF7f69RNscW86spiaqPMinRrQ7ZB5tEFSvCgMbiRme0=;
        b=1QS+OEezzxkJfE24BXdfCcH1gE3xlSU5IJD1DSl6+cDOsjttzEPo2sPOiH3g4AIiQn
         r5wGbjnq6CuSuLcWmnQcbYd1ADSQHTbjeikGn6XDr9u1Mz1TClNxGm8nY/fuZFecwH9o
         p2QrHdkk/o4FMR6uIJN+IHccLJSVTvmYIjmWrPh/DhYtYCP4czMqRMKtDvOUHylGHqHl
         JdC3xvXy1NzmhRrp+dXypAc0Paf7VjfxpV6nOMYkAaTWJOlvGPg+hXvHZpbWBFMenscw
         1BIo01WBHfyLGkbv3xIs+m0lLOzOTgFT27icc15WrWAdDxW09sI6CEYrUzx3hMU0DAv0
         Am+w==
X-Forwarded-Encrypted: i=1; AL+hErFuAPHh7sYW3BVYrWdpkvE5b6Zl90zoqkSCX0Bn+l49CUgVxnaNRiSDDJ6i2Db4aWctxWpJB/dqUPHqcys=@vger.kernel.org
X-Gm-Message-State: AB4q+uGutNmFCgHL3TldZaMWG2RNBIckfYG32QF03Y9zqJBFSlg8u7TA
	XjntDVD425cJcdJpgC7KQOiQca+CIZhpn8Wyu9YRuyRyHdrpt+m2yinDiad44UJdy+CLCWewEHw
	pPGcZVu6z4OOjGe5Z3xF+CEuqNRD3D5LRE3joRR9kQYJdgg5i8Z3guxi74Tfii7ETRwI=
X-Gm-Gg: AZFdTZdnhGnyEo3BzQ1q9jYYBdDOeejrnjRpZuH4nEU+W8+0ro/Xr/oMElo8PRhTSNv
	4Z+GMklsJtmONam+p1igp8B2QxJbbb/iuKgki8aOTGjyrAQ16kiuZHzrJgPmDucOOLLBnzQyuuZ
	H4b/qwpKjr2q1by/ivXmSmCcH1sSOEDeAsLKlLhVpg4uv91+d+Td76762uY0Vi9Xy4/40zd2h4H
	YohCG3PfsfrzDh4fe+6n5BprlZMRj9nurqFFLMV1hX2uSPHimjxI7GGzXxV/uwDUpzvFyZk3YZa
	d4fSetbmTlg3J4w5PEpNy86cREUFJ8e0f75/VePmZHxATi+2xYKf3P2HKtkWZNv8hiEEPRV9Jnh
	jwuf5SeqH/epKoW9cRJ+GJ2yszGWe/uuDKb9P87dAunA0szoLP8sYQ58pHd7BPy5XoKqmNjY=
X-Received: by 2002:a05:6102:6315:20b0:7db:2865:f44 with SMTP id ada2fe7eead31-7db7c32c8fdmr6410391137.2.1797334289053;
        Tue, 15 Dec 2026 03:31:29 -0800 (PST)
X-Received: by 2002:a05:6102:6315:20b0:7db:2865:f44 with SMTP id ada2fe7eead31-7db7c32c8fdmr6410358137.2.1797334288593;
        Tue, 15 Dec 2026 03:31:28 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805b286d2sm562220a12.17.2026.12.15.03.31.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 03:31:27 -0800 (PST)
Message-ID: <47347d5a-4b91-4f4f-a0cf-3563c4326a05@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 12:31:24 +0100
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] serial: qcom-geni: Add tracepoints for SE reg dump
To: Praveen Talari <praveen.talari@oss.qualcomm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>
Cc: chandana.chiluveru@oss.qualcomm.com, mukesh.savaliya@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-serial@vger.kernel.org
References: <20261215-add-tracepoints-for-se-reg-dump-uart-v2-1-cf13fcf22d63@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-add-tracepoints-for-se-reg-dump-uart-v2-1-cf13fcf22d63@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b212512 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=03F27Ke5zbcmhi08f5gA:9 a=QEXdDO2ut3YA:10 a=O8hF6Hzn-FEA:10
 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-GUID: VPkasAGMzUQ02F4weeR20tQEO9Rk53Uw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NSBTYWx0ZWRfX6K+SuI0SYiYK
 yagSFJ06qBWdJeGCNUV5UYgcJ6nwYV2fRmHrqD76wdqGhFyyQ67BNmD3gQXNqShZgAn8nlqGjRS
 /TqEomv2K8IIpR2YE+RoZyy8QfqmWkD9w95i+SYfr29N0Yj2REC7POuxCSfLHefbAAHhoecBqfb
 vvDTQRwhrxut0jGM0bCex8IDUw7m5jnbENX6r4oUZWVQYimvDgn4JyYPLgrOEaz3HDoe6WJlqxo
 UN/hgVKc7VMLfBOvfN2iF9FBbJKu0ndlUSvwmqdl4eFPaaEBokS4eUJrr+eZbrtoAiRRafPd9/1
 q2VvY2c2MvlVe9+VsMt1iUKbDffSgXet/Z2myB6FkBjXkblpEq2XGTC8et1eYwlRU8YGbs4I8Qj
 zTZBya2zkW83XmbpPYdAgTQ1lpG4NNGXSOqsbFBKQjHd7GapL5JEoPkf2ujYxf25KqI6VkYxPUV
 ShT6v+mfp/yzh+oEMdw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NSBTYWx0ZWRfX6J6gb4fVGJ9G
 yX0TsQF9a8qTQusSO4tGXNVqBE0jv+b5gl5v7RD78JGW/8Eh9PDVhO/ztxlwMh/LO6iHMaEcq8/
 RV8ommQlRcrjfA1WxYsQEzby1qQnu+M=
X-Proofpoint-ORIG-GUID: VPkasAGMzUQ02F4weeR20tQEO9Rk53Uw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150045

On 12/15/26 12:20 PM, Praveen Talari wrote:
> The GENI serial driver reports various transfer failures such as M_CMD
> abort/cancel timeouts, DMA TX/RX FSM reset timeouts, RX FIFO write
> errors, illegal command interrupts, and DMA parity errors. However,
> diagnosing the root cause of these failures is difficult as the hardware
> state is not captured when the error occurs.
> 
> Add trace_geni_se_regs() calls at critical serial error handling paths to
> automatically capture GENI serial engine debug registers when failures
> are detected. This includes M_CMD abort/cancel timeouts, DMA TX/RX FSM
> reset timeouts, unexpected zero-byte RX DMA completions, RX FIFO write
> errors, illegal command interrupt status, and RX DMA parity errors.
> 
> Also improve error logging by reporting failures when M_CMD abort and
> DMA FSM reset polling times out.
> 
> Dumping the SE debug registers at the time of failure provides additional
> hardware context and significantly improves post-mortem analysis of
> serial transfer issues without affecting normal operation.
> 
> Signed-off-by: Praveen Talari <praveen.talari@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
