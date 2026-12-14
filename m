Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241834;
	b=PWGr58VTX4+8y8+bzQcgrBauQbar7sasR7K7nJGb4V7h2JXgzMX+/Xpek1s+VlqDQjww
	 992UGYxl+rkUuKbzmwPv0ndL2nncgIrTVJw4Yip8mhJn9TAjoky7i1hy1Wr2+mT1z5Amt
	 s/145Z3VHHiQEXxdvwEsDDQtjU74/Or7UaOaL4hmaqEirsFLicEr9qXYbdiEjqtsvXFo3
	 EaanWMSoxGIAq9dXOJ6ceQpNG32U8MG/eeCiQUfsPz83q63HVVVXWV2sVU0pSs6Jz6GAc
	 iD7DKwq6xv6Q6ujiliUzl4ABo/AgSOmOhvcgiR6ssbre/b9NDq4BCaRrMd5f7JvmYOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241834;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=q3DE0bH0oVc78CTlQ5sTBXudFWifaD3dhYMuwyVqFpM=;
	b=G4UdUszAAzjPELRz5kktO6E5g5hXL8/Uk+FOoWfWTB1s1Z3VQENc4sFBguLn20EFZj2F
	 p+4WMiubU0zxkXDfVpW4Ier0ObObbDDKh/A7HD+ywqeou2S/EpKfqmutTfN1fd1qAOGof
	 RAV8kp8lRRVD/uux1Z4rwFwzTPV2MCOpHD9ypz61WX5Q0q0mvEmlcZAEJGLzhskQsoufB
	 hmCeEhk7aB90TNGJb0qW1RZcNog1IWWynSVEoTX2ifJHfDZJ12sCcm+IGkgWo1dFJACx4
	 ZCNzskPnWSTSoUcdmJ37jRZnaLQyRYBb64dqa8YtTp+s7zbpyb52KgdrDg+TFnBPuMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YymV3Zwt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h0KBzgL0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75A2A606A32C
	for <linux-serial@vger.kernel.org>; Mon, 14 Dec 2026 09:50:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75A2A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YymV3Zwt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h0KBzgL0
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE7V85m115286
	for <linux-serial@vger.kernel.org>; Mon, 14 Dec 2026 09:50:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	q3DE0bH0oVc78CTlQ5sTBXudFWifaD3dhYMuwyVqFpM=; b=YymV3ZwtiW3RvETw
	n+sfjAoPrzgc3pdfp6fmVICZBi+IR9cI8rLS/UcDe0Ftl+zJSiVIERDgZgfHm2TB
	ChH1nKJlk+wltRNtRB6jk867zWdpNJO6ZOG0fBG6ENJ7U/kPCnl2QsnYValz9NGi
	NUSaQjXqL/I07B5oRw6UJyV4zeTBRG2qBW/5LRGDgxeXHYrQJHrGMX47rQfmSGwU
	5Du5F23sxqrvRTebRq+xl3TAeDRL7Hh6+XPPkzT9E8u2+v6Ib5vMD0RbpEHTxbCt
	NW3SpEu9SALzjO0vmXYzOihluqWGWfqIYJ9Dw2NqROuNdunfemG2zHhs5E/jQ37l
	GO0xpw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jj5vshkq0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-serial@vger.kernel.org>; Mon, 14 Dec 2026 09:50:32 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-536540909e5so10625481cf.2
        for <linux-serial@vger.kernel.org>; Mon, 14 Dec 2026 01:50:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797241831; x=1797846631; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q3DE0bH0oVc78CTlQ5sTBXudFWifaD3dhYMuwyVqFpM=;
        b=h0KBzgL0kDJgwkuXHq2cL8y4+y/UAp/U4f3VmrNm7mNOUAPNP5JE/ywXI9WsyLxYHA
         lrwpxFMG0YnW1DlPzLyc1c5nNSljMEKCCXpRDcWZrhOo0PwOYAs10zfI2/db4etD12Cp
         XR4R7sNhS5NS7NyNe/Mfii1Fg6wEaTTU5ODtdBf4+Qg6S6QFFL+c6fZ1j1tB/yAK34gE
         jG5mqWL/Qu92btzKdYOCkmEvDpZm/+hRPhOesJZzX3GNmxegTJRWqtrGvMs7bRRdhnzG
         nHOZ1j5Zr2radC6nHTylAsEepL/8PJ4dlyv6QB/ZDOECTQLREBmFEhDlSwFoiRQuVZtL
         /cug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797241831; x=1797846631;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q3DE0bH0oVc78CTlQ5sTBXudFWifaD3dhYMuwyVqFpM=;
        b=FOUyv7Kepf2YX4+9PXeRwnZwHAlHPYkpqUv2aU9Px7YzdKVPicH/39X6jpZjW7nBQM
         6pC6yqZB3yWeUC6HASlQns6+OP4f22QAIufLaTFKxjK0A/EEX5nu2nqHtxlreSOtMC1Y
         8wMBmXB4uHkT3ca82Uy8gWIUPOFAW2sLzJlMxHGPD4EcCOa2jXAvtsiqG6KhP98B/X5F
         jyl3th4MCu4nb/tgBw2rqCxK6DSZFVLCPdWg9HwI/JhGlFjOAX30w42RmuEInAC0skFg
         O0dS8Q6trzyiFFVuL50blmP/iAUiHac5xW4LqCk3sGLlmEnEPKZMAiQMFe4H9KOjpqEa
         f3jw==
X-Forwarded-Encrypted: i=1; AL+hErFJ+rh4HqFwzEoW+orEJTmbcht2UeUHf5IeLGCYsWSXuvkBVQydNuLGSyNnaZ2ywLnM3BGSbHwfCZOTOps=@vger.kernel.org
X-Gm-Message-State: APuU4Z88ErpL5nS4ns/kI8PsgzkLZ3BQcZVx+bZwTfocJ69qcwkzPijW
	UGE4v2pj1bmp3I8ur4PwrajO9uylQogQvewxbJCYUyZtsjAymbQBXqhhiQ63cTotI7fXIKU9kS4
	pLMbkX9Kj0cyRfqlK72CjzK45ZIA8B8MaRpya5W0Hp/cv9/o6zby9RFFHxzlqfFC4WVQ=
X-Gm-Gg: AZFdTZcYzp7wUJmt8rpqnH/jgINbe+PDPPkZNYZjg43vy2EplCMiDZ9J3eU3H4Tv83i
	6+Fi1J1xmiOiZaBPFkyxYvkpPSok5Ns+q/4pqG9UjI4V1OElMz6SH8S6v2yHyBcvJqxBm1xiMnH
	kXue2k+mLQAdT/4ZugEW+aH8LQmv6qY6Rybw6OW65r+Tdn6tExq/pUNuNEnfb8C15Ap3OPkTN49
	iXfoHS48S2xYmm+mGETjP0AHCD3ntEyjgnGlDATFqO1M0/JzgPFC8NJASsVzsSIt1mEoeYsNpLy
	ZhBwiA+k71vJnlGO1F1W0Su11++3SpijLZ7Ygo+ZyQ/RnYDeHXWePzKXpUAfE47zoghH1yj/xdO
	HV4RcL612J8Oxd7WA2fHmE+5TinKxQ/w1aPY06py+Ee0zbqSLNvCZ5BV5F3On7B44zVXkt1o=
X-Received: by 2002:a05:622a:e14a:20b0:55c:395c:610 with SMTP id d75a77b69052e-55ea6b931d9mr123512391cf.4.1797241831577;
        Mon, 14 Dec 2026 01:50:31 -0800 (PST)
X-Received: by 2002:a05:622a:e14a:20b0:55c:395c:610 with SMTP id d75a77b69052e-55ea6b931d9mr123512051cf.4.1797241831160;
        Mon, 14 Dec 2026 01:50:31 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017a44f3sm155103266b.45.2026.12.14.01.50.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 01:50:30 -0800 (PST)
Message-ID: <428ae413-0021-4d95-8000-786b1bf63e90@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 10:50:27 +0100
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
Subject: Re: [PATCH 2/2] pinctrl: qcom: Warn if requesting an IRQ remuxes the
 pin
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski
 <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org
References: <20261213-rb2-bt-fix-v1-0-2921cff85262@oss.qualcomm.com>
 <20261213-rb2-bt-fix-v1-2-2921cff85262@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261213-rb2-bt-fix-v1-2-2921cff85262@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzOCBTYWx0ZWRfX9f5NT49RNeQZ
 zfg1ptZ4Vk3L8ZtOv5R4Ro+UKwoF5AQsbkjdE9+8L7C77LuHiGwSkOsy+xjqCMKC2QDf4T0w72K
 +bWcuNQtvmg/k1lnZ1d6IriKxBvJdGM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzOCBTYWx0ZWRfX/6O++BL+Bern
 fEbRsGK1/FJ6we4tNq2nvAfQZgKDxN6PbHJEE/dAnmbCI68TmRdp51tGx3YSa+Txkpi4ZFb/KPE
 5jvf5CGQDJ9oi8cpCUgDgigJY+a2ikgzrWl//wyXAWveb9T2cbhi6JnhvXIQMG8+fKbe3EULNf5
 Iqj9hn0Vf6H3IcC8aS/Ak/vxFEn0X4osImD5yLB8L25srwX7vAzXOOpmVHmMrGbdFbsnr2cb02T
 8lc4610KNx+y1M+Z0xrGMWsyUvUJ54Qe6ZwdyMT+aBxQbNENB6sW7gS4a/uXGzcyfGenntFbD8y
 VUCvav5GVtX6K+JZQyqzHRMdwddN7ypLe7hqpYzQWgOAy2X6sNkePt1QPYt8k3PfvFllVfB95Sn
 0VpqpIwHOQWYXLXC2qmzptTJswckuWjDqqVrpgynnLSyUqBWxXmx0IY3QIe5yMwrZPpTNadKm79
 wRyvXqfpF5Z57cCMR4g==
X-Authority-Analysis: v=2.4 cv=CI2/zhrD c=1 sm=1 tr=0 ts=6b1fbbe8 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=VL22DS-8x3szLwj7B3oA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: 2KiTZYm7a8iuhVo0x-8TMUpLDn5YMsGE
X-Proofpoint-GUID: 2KiTZYm7a8iuhVo0x-8TMUpLDn5YMsGE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140038

On 12/13/26 2:51 AM, Dmitry Baryshkov wrote:
> Requesting a GPIO IRQ muxes the pin to GPIO, even if pinctrl has assigned
> it to another function. The pinctrl core isn't aware of that, so the owner
> of the pin silently loses it and can't get it back by selecting the same
> state again. This broke Bluetooth on the Qualcomm RB2 platform twice, as
> the wakeup IRQ was stealing the UART RX pin.
> 
> Warn if this happens, so that the remaining users get fixed. Once that is
> done, such requests can be rejected.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Sashiko is unhappy with this one

Konrad
