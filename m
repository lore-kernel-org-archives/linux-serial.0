Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797327054;
	b=iOCuJwPezR8LqU2dHrcpTq9Rd3ShSYSaw9MrgnnWv/LZvj7d1czFABoNJsIYoSjB9crS
	 IBmJhAi+hRCrhMsER9r1rFFr5+hxxrAKJuzc394fgsF57XqshAn7cxc7bxAJSa8C/1nde
	 wyrb9vwyvXqtAyvZzIUxEXhDdhSHKXjVqzlyMBAvuaDrkCBujZYQTjrwxRVtN87igoJOS
	 RfuJO29uclx9CS0uQRsaBxgkmDD9tkgewaXWFbaHxhSfsRaQidWqq6T6yef+iAA2IHnh5
	 tI0JsbKy2XHqmpnCKos22f6HgRHv9FB2lESFM1Ssbp9cjX5Xxqjyvz5+gibFOsWYrNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797327054;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TBkMSRTF9OSAbt73qAg88QJ/1Wh54SmU2e1LuhLcpf8=;
	b=qKieQwf0JkeGIEEvbev6X/1OCcywMBhMY0S4tuSobHUxh/CeLz37WZkOB6BA+9dWJIya
	 97c0x1K84PZ1vfCQSo9Gn+95/PBSaRPrPHhGFTAo9veGl5N+U6jKgIoKESo0h09Ocr+nV
	 mWHqMtolqvUg8tcPo9iJ6kgJDZHr9aE9ON2OwATcNptDvJz26SrcZh3gz866idY1aj/Qs
	 RydHfzHxcZ/OGgEtcDq0oBac+8P2OoXYFaqTxvUSa/xTivBG0c6CECN9WzClhdAWOn0wW
	 2zGrpQJHkOKIlb5iyaUnD69EiLUL9NrIfDmJ6guuYbb/+edhzqqFxq7XE+yubpV1/bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o7Q0g2m2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MTOY7+aL;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56051606A337
	for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 09:30:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56051606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o7Q0g2m2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MTOY7+aL
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF8xm8J4125710
	for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 09:30:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TBkMSRTF9OSAbt73qAg88QJ/1Wh54SmU2e1LuhLcpf8=; b=o7Q0g2m2JuBKrHiT
	pixeXpYe/hmcE7gA7rRdZ9Ke6nEmmGNQWg3JUCpfmfEHZo7nwzrRtWnSsMZIu+e4
	iTNyaim1lA5BUpS6Dhgs8z8JHZWztQ17wrSqMKXuzNKDIQWzCwxDOISzfRC8XGx+
	XMAs7et4+Hz1gYTu63FQf031GbyHmRc86VkOasUG5WBalV6l3aehsIw/rB4y5dT2
	6Kn1uVS8tonBTCAc4pg8cADCoyd6Ge4v9cGXUvZzBjEXAaPKDPlu9NXNRy/Pu7CK
	Bxd4IujbIJqpOS6P/NmQcb52gVlP7U6zOPRspWV3pmxYlnWwSZG1rtwO5XgeQnEH
	spHwLQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf1xcr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 09:30:53 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55dc507006bso1467471cf.1
        for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 01:30:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797327051; x=1797931851; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TBkMSRTF9OSAbt73qAg88QJ/1Wh54SmU2e1LuhLcpf8=;
        b=MTOY7+aL8oUJ0T9tdRusWZfIg928wJstLArOO2QtIlEyR93RrPTAXXQ69qria9iQEx
         VuKiwe3G84nVAAmQK3PJXbRMkuEzrvGpYV4ENGjLTc+fZHMcIXLINA35R8HiztDtCSgz
         ds5m3IgJjcOJsHZA3pwiyBkMfqv1PoLD6ciMEmOohDWDSgRaEtWoLZKIatmiEWPDdVGV
         SXs8t+z4ycfLP1xwuZnuC2CASTtYM2fM31wVtF1Joa+qM4Ue301UcvW8uQwgfgrdRGut
         OhWuNYdedOGD8lqgDULLZDrVK3fTkLE8jtnkC68+smUobEPOBZfNml++xcrJm1Qw77Nh
         ILWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797327051; x=1797931851;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TBkMSRTF9OSAbt73qAg88QJ/1Wh54SmU2e1LuhLcpf8=;
        b=sxwAWJMPfFhvsb6JZxXInToW9A8xiaxngxQ1Qip6ifrHmuVhJomYTwR/x+IbXaol1w
         Ynl8vlTKVzmShgMFblSOFoaKVn1Glm/Vll/YXW/1h9AZPYc9EyZ90MeOg2Z81XEVm7oS
         bk42OZRKLvbgiuyyncG0wjRzkiOLSQ1aIkx75/8+KZvfNFlySqWRWmMeOd7cg/rxhzMs
         BP/q7vHl0DkeLxrG9HR4eyxSul9uI2GA0b9wWV4gwJcWZ+KbErYxsZlSQQcWQm8C6ski
         /k9M2bviPRY5TMw2oBrKn7KD80J2fmEx+d0Y0jZw25kvtybRwvW3A74+BkNjxNV0kcLe
         iopQ==
X-Forwarded-Encrypted: i=1; AL+hErGmGa3C1LmnGfIzeY3kqJ7UMHCH166oaPuXMCm0IA/FKWtcUUzqxc1fhHB6UBZzEpNSCrLxF11nWaDlA6A=@vger.kernel.org
X-Gm-Message-State: APuU4Z8H9wyrPvJnTR38uoruJrpzWoVHrPOsN4MJiUFkvj1wig1zrixi
	LCFO6pq0K3wdobVWmBdXt+CUcEvsEKGCB3TxHP2/7Lr+VCmJmOLHWNUPP77x6TKcR19qpgHZUHN
	FRGh4hmrQFME67r7WJ+ofaBl9cA/DZOap4XQPrMqNUY6VTt3fMJRbbbmh6vAFIvg4Myk=
X-Gm-Gg: AZFdTZcyABOl5WRCLQEKCBqj5jibc2oqXe6NM8koFfGHXo0yzIMzbCrlk3knY2Izr+a
	Gxv5hZp8KzeIRa0bmhJV8a2qplegeOM6jJwCVt7LG06H6Dyr2UTQylmIRKrYXmdphp8zXzAnjOP
	JL0OWSiA9G2QOTdDncxyfFCHXdemd/W88cUuoh3GV+TjK6EeheFUFtJcBVfOJVedrcfVUrqh63s
	GDxP+VfGZDUx85wznQCYZHcusIKtf92lo+jU6RNOKML1SSJhdG18zcb5S1TdCt6A7mXeoygpNdm
	bT3XHDQj/aqbjZLPn1Rb5OwHTArlfEoUIoEQ+bqxBnIRdzL7QU9w/qRfr5Jtbya5sFUBSDdJZn3
	PBYl8pq7kLI2i/C6Gn966Cm0x20bUhh3Hvbty4WeHaB9l1/s8N7si8UazFwniSn8Gb0S9Wvs=
X-Received: by 2002:a05:622a:a6d3:b0:55d:3123:cc62 with SMTP id d75a77b69052e-5602fbf966bmr33145831cf.1.1797327051300;
        Tue, 15 Dec 2026 01:30:51 -0800 (PST)
X-Received: by 2002:a05:622a:a6d3:b0:55d:3123:cc62 with SMTP id d75a77b69052e-5602fbf966bmr33145201cf.1.1797327050688;
        Tue, 15 Dec 2026 01:30:50 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56578936b7sm36950566b.65.2026.12.15.01.30.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:30:49 -0800 (PST)
Message-ID: <e3eedbc7-214a-4319-8f83-12a1b34272eb@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:30:47 +0100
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
Subject: Re: [PATCH v2 1/2] serial: qcom-geni: Select the sleep state before
 requesting the wakeup IRQ
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson
 <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org
References: <20261215-rb2-bt-fix-v2-0-4917e6ff4a5d@oss.qualcomm.com>
 <20261215-rb2-bt-fix-v2-1-4917e6ff4a5d@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-rb2-bt-fix-v2-1-4917e6ff4a5d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b2108cd cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=RGYMJifS2nHHJXhC3rMA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-GUID: KidVFvnXbFJpn_IwePmWglUBXw6gSv1-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfX0rwJxFccvuiF
 eY7jb/4kWu11xmSuu5X9/+n75OMrcYVpNNGACyHwqHOJN/xJEFJPlcNQUIPa7gUgykS08xWbu8H
 UHXvzOkDIbwY6nSo3IyXe4zghr7huPUgfwZOEEQ+88QgnfhRETFKjUaEVvmmYtlaXB4u8VtYdGr
 /glPdJDOZ+9sUp26HHkqGBDrwyXD1EeIcqJJfwW78FzdY+EM6Xriyi4H2+PcB9tCAv7RWzaF8sj
 h7wdpc5XShE+j8KkYwC6xIfbdSXOtGAYrWXvnWPMUXfGYDHVchscni+6NzvLXwg2SJLMKEJK7zc
 T00cNSPGSt2pTBhzR6tYDoU5BK8NECW7PVzRXt5hEFH7MIoANaaAY3WpKAMekLnfu/vZSHYg8DT
 VwO7edUD3OnLgM6h8eqTih0daYzaefZ7o+mmLLfJHNcUccb22kHuz8uA3MPxCfehwtaI68nOKxl
 Vg95h7+ZDweo6fkZdcA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNyBTYWx0ZWRfX1OeOuMdx9QSc
 sOtKDXWGqc+p13YaAZ64rrlpAtTkPpLxVfHjw73s16L82errhAf6aavzCF64/STDZMjbJQIldlR
 Uv+yTGBQ28IINYe+l4KRFJZGdVEu/og=
X-Proofpoint-ORIG-GUID: KidVFvnXbFJpn_IwePmWglUBXw6gSv1-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150037

On 12/15/26 10:19 AM, Dmitry Baryshkov wrote:
> Bluetooth fails to initialize during boot on the Qualcomm RB2 platform:
> 
>   Bluetooth: hci0: command 0xfc00 tx timeout
>   Bluetooth: hci0: Reading QCA version information failed (-110)
> 
> Qualcomm RB1 and RB3 Gen2 are affected too, but recover on the first retry.
> 
> Requesting the wakeup IRQ muxes the RX pin to GPIO, but pinctrl still
> considers the default state to be selected. Selecting it again on runtime
> resume is a no-op, so the UART doesn't receive anything until the port
> goes through a runtime suspend.
> 
> Commit fb47423dc7bf ("serial: qcom_geni: Fix BT failure regression on RB2
> platform") depended on uart_add_one_port() suspending the port before
> registering the serdev device. This is no longer the case, as probe now
> holds a runtime PM reference across that call.
> 
> Select the sleep state, which has RX muxed to GPIO, before requesting the
> IRQ. The following runtime resume then switches the pins to the default
> state.
> 
> Fixes: aee1f94dab13 ("serial: qcom-geni: remove .pm callback, use runtime PM in startup/shutdown")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
