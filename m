Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797570055;
	b=V7/AfwLIEwJHWqiX0MTvS3AQNW1zaNAe5pfEfkp1vcTaMdFoPwItEiPK59SIZ2IQdgyr
	 siGh3d8NJzJNhwCi9Ih00AkdIcQ+vF5cxVDjtEQO7lqDMk66A9c+CagNX3dMQy3lcHh9k
	 Wx2oFAYVvQSDThA0ueFtRtvhYXbgO6PJSeZfY9PONb05L/AkGtb3WROnfiD0JFjOcbUp1
	 TZdq+kKXhGbUjMK/ANZ0JbHKQhjZh12pUBcymVRo7qOSlB1RcoAqWBXqdG5Cx84l4T+Zk
	 SF/xvLKrIaldCgfkGnmd2sMpVdGYTlzsG60LlqF3kpjed5clwOABx/lCQYmxZzJrNcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797570055;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9eTAxTDssCwQoeKreKk6hzs4avb86C6/M2fwR3Xaf2g=;
	b=qLEFZktZ7CXg0m7iyfCRNoF3GCIHQKhKHP6rBLyVSOzL2rLWuB/6dO5+79XH5pI8KcAw
	 KHCzsEz3yD8Phm/Q1IixoD0vPp1yznq3mrfMiyDa1mLPaDEEYpsTZY/v+lchSEGUl8vh8
	 lYxcuBI0Af4e5/9OHiWu0YZimgNrL4FmQXXnxNIL+AN5JdeSkhy4swmAutipgiZtvfQTv
	 v96a1719JOnPV9ngCr87DD/9CjYjq2ri6pH3ZWsBKUVzX2j9VLPaHuYoPgEljAEGSJ5rU
	 FhgBRB6dFW5Jd5cBxx2aoPyphIur9S3g6tghbjkvXVvRpa0VHaVc/w/gWRqOh1dscSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=equZgfg1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=goLMpMkT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B4B6606A32C
	for <linux-serial@vger.kernel.org>; Fri, 18 Dec 2026 05:00:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B4B6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=equZgfg1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=goLMpMkT
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3bKOH1305359
	for <linux-serial@vger.kernel.org>; Fri, 18 Dec 2026 05:00:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9eTAxTDssCwQoeKreKk6hzs4avb86C6/M2fwR3Xaf2g=; b=equZgfg1KVA7BD8E
	tg64QfyxAJA9MwBES3joLgoS5uxtuIcR/RNG/Vzefs4c67O42sylLD1Ke6VP5gCA
	oJVz3HI6wcE1Bgudd9kBnS6n5wLu4ty8p70ufa5OYH+HjDPlGaoKLxWYTZS0l+vC
	qzkOGSokdhoBdo4cGweP6sUnEGkWVGai80QuA6XZuOHIBgBvh7Mt20jelbkLtLx7
	oorZvOFeJj2v5C8IkjJ1HRu7jZrC/6eFnqcX1q03GlKB4oEMTBdsgfgdEWA8Y/V/
	fTxIiXBdcM5A2Qw6uNJb+AMYmJVsqQH/LaATyZSMSHJh9Zgn4pakDiWsCG89ELgi
	hqpnjw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a0sr6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-serial@vger.kernel.org>; Fri, 18 Dec 2026 05:00:54 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b505a2bb1cso1446641a91.2
        for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 21:00:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797570054; x=1798174854; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9eTAxTDssCwQoeKreKk6hzs4avb86C6/M2fwR3Xaf2g=;
        b=goLMpMkTQenOofpaXdpF5KoVUmQwdBkyzRMvrv34gdgoIhBxLbnoXG63cInNhUFoWf
         KLGEFGn5q+AYhNCaDvrkyI9UyDQL01bP/S/MkzsFeeGmHptWe437CyN4oj0QkLYZnFBG
         obb29zXpmmY7lA9PZ0+7NnXGqcW4c2OjyMXE14RheyBIbIj5s2OSH8J48bMTsDjAU8Az
         KS+oeVgFISC7vmCWtxMLZL4Gvz+34460GRHgr9w2oJK630JcUk0YXdnEWf2MYTAtuTU5
         6CVG84iw8mImzvqV5NSSi9hiSTo2OP+jfgKqIU0k6Ck4lYMNJkpeciUGdlugxDHp8Fmh
         r5Dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797570054; x=1798174854;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9eTAxTDssCwQoeKreKk6hzs4avb86C6/M2fwR3Xaf2g=;
        b=LCpwiIR+bX3qtsjHTy+W3Jxe7Udw/eO0sm+p7snTn8lZbHg4Wk9G+uOE1bVmeSurSd
         YqkrNYb7Eez358uPRbWLUQqdG0SkpLPjZgiYh2ZfzoKwy0QWqnvuLlqHFlFfHwlxqPPb
         xF8cpXz7d7NWZAOAepkWbzMennx0nKO/iYIGGDcy+3VzkcwdMopPBwr2AAkoGnplubO0
         XrjbMYHikWwoX9ZvUl5ZvEi0wk5Sq8DNtjg28CYdhYJaliVgDOZkopDLje8RdFtUao6J
         0dlaZq6B45SREYZp9CnlJN4IQ9qz4EvxlhSG8kSCdl/MDCS7KdxHgG4LxCLJrk5jX9fD
         fUBA==
X-Forwarded-Encrypted: i=1; AL+hErFoRuP0HRS+PQa9x0qp4BR8FE3rI87wHPNx8kzOopBq4d12en694JacuoyWm05pS5GlW2hNiFw2uGjxR4E=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUOAdcVfc9yUUDpIu9wntLEAwvKUvuytfPRk2Dt6l2Jt0LEsfm
	r1RQg1Ku+LSjajiENELF94qEBh5U83I2Camx+UsVycwt7FJvRqxH1u7oDMjutLUqIPtOWB7p+Wc
	arEgux54q31VLePU+svoP2EuxfLVTiLD9emlUkft0sJSraPJGIqQeOYV/1MNt/NLUjT8f+UfrXJ
	g=
X-Gm-Gg: AZFdTZewYV61vYAkGDsgZNyx7ufee8ifdLZNpZxzzRW07JlnNzDk8siSe3SljaMOgzD
	OvCkEtANFYJX8w/alulLFf600L+VL1aAmcC69l2x7lsmaaNYQ7r56yHW+pKcjCWthR9eXZfjaS5
	ftNd/sPNklMIfS/j1Q5M+tfvJBjWnJFIpD6Gwku9A7sChyeg7m+4X/cGmNUb8fNYSO5QU5Tyab+
	z75NCoaDerkJ1Ahvnb1J8YOKSAPqKGp9aQyUVyf4bCwF6P767oeHeWt11t/sjOlazeX5Ub4GKPK
	7mMp+fuzsWi75H7BmlhKfY0YbSZoBJczGakOPkPaoo5RgJNF4KdFKy2KFEkk4YCskj+lf28YDTD
	iPjzfIXYD9hvvA1wtfxPY86NziOH4fd56SEg1K7ml2Cqhz8m7nR5fHW3IqUyE6OI1cskRdrmFag
	91YGCqfKGF+VF4tPg=
X-Received: by 2002:a17:90b:4a03:b0:3b9:6ac0:de9e with SMTP id 98e67ed59e1d1-3b9701ce223mr2964014a91.15.1797570053390;
        Thu, 17 Dec 2026 21:00:53 -0800 (PST)
X-Received: by 2002:a17:90b:4a03:b0:3b9:6ac0:de9e with SMTP id 98e67ed59e1d1-3b9701ce223mr2963983a91.15.1797570052725;
        Thu, 17 Dec 2026 21:00:52 -0800 (PST)
Received: from [10.218.14.97] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9352ef7e7sm19565305a91.13.2026.12.17.21.00.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 21:00:52 -0800 (PST)
Message-ID: <20a95d24-d112-44bf-ac99-59d0eeb371b2@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:29:13 +0530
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
Subject: Re: [PATCH v3 1/4] serial: qcom-geni: Select the sleep state before
 requesting the wakeup IRQ
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Xueyao An <xueyao.an@oss.qualcomm.com>,
        Komal Bajaj <komal.bajaj@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
References: <20261217-rb2-bt-fix-v3-0-e7cffd2cbdb8@oss.qualcomm.com>
 <20261217-rb2-bt-fix-v3-1-e7cffd2cbdb8@oss.qualcomm.com>
Content-Language: en-US
From: Praveen Talari <praveen.talari@oss.qualcomm.com>
In-Reply-To: <20261217-rb2-bt-fix-v3-1-e7cffd2cbdb8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b24be06 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=FTb9GO07ruh0pO3ez1UA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxOSBTYWx0ZWRfXxt/8atpaCECY
 mAcVsine02E5fJT0q08A7FvdyeUdUMvqrDDpCO5mFKIlV15m6BRlkUBgJcvKQwr1GPD9G0YndLl
 f8NQQl40EWCjZuCnNFHkW/BUSTrDq7ZS50DB1exg4lmL4qeRpf3aijbR93j4kem9GclWzi7NU4Y
 /M6BuuQRNRlzlCDT697j6Zt4zniuNEpdBy5iT70CCW6yILb8cg9mogsUD+x0TA4/9HfgOCbgJCe
 xJMbx/BprmlBB2BjnNPV/BU9llKp6iLzwOO8eR5OyJNED1GubA7SiO5bMgn9pTU1Sw+0SDuZ+gv
 /EPqb0BuhZ9YG2xUG9GfIZMC9ZvbFm0v9xaiq5vOL3SE2Ze+k754+Y+W4xBqcCzJZc4LZWfhW3r
 AgvV3e2k8mP+USEVQpwWrzXwLHJIOW1WWAM8LJjABcRenBDy9BtSLAjdzi6ZG+uwMNRVN5zgCvB
 Bn4NO0iZSkdOD5nZtKA==
X-Proofpoint-ORIG-GUID: bSkeJm9UcLzQ3Z60MDtkaWh5M_mzRVTD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxOSBTYWx0ZWRfXy+A+B6fqJdL7
 uiai3AFSdPKUP6FzrmF2prbADzcTmdNw1fYpRi/tgGeNr+NPLYIt8dOg0VytvpuU48x3npInLr2
 1PayYLCNQiI6FG5LPDM87UKOLsU4qjY=
X-Proofpoint-GUID: bSkeJm9UcLzQ3Z60MDtkaWh5M_mzRVTD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180019

Hi Dmitry,

On 17-12-2026 23:00, Dmitry Baryshkov wrote:
> Bluetooth fails to initialize during boot on the Qualcomm RB2 platform:
>
>    Bluetooth: hci0: command 0xfc00 tx timeout
>    Bluetooth: hci0: Reading QCA version information failed (-110)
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
> Without a sleep state this would silently change nothing, so don't use the
> wakeup IRQ on such platforms, warning about it instead.
>
> Fixes: aee1f94dab13 ("serial: qcom-geni: remove .pm callback, use runtime PM in startup/shutdown")
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>   drivers/tty/serial/qcom_geni_serial.c | 13 +++++++++++++
>   1 file changed, 13 insertions(+)
>
> diff --git a/drivers/tty/serial/qcom_geni_serial.c b/drivers/tty/serial/qcom_geni_serial.c
> index 123d1395c7ce..6b476b0471e3 100644
> --- a/drivers/tty/serial/qcom_geni_serial.c
> +++ b/drivers/tty/serial/qcom_geni_serial.c
> @@ -20,6 +20,7 @@
>   #include <linux/module.h>
>   #include <linux/of.h>
>   #include <linux/panic_notifier.h>
> +#include <linux/pinctrl/consumer.h>
>   #include <linux/pm_opp.h>
>   #include <linux/platform_device.h>
>   #include <linux/pm_runtime.h>
> @@ -1994,7 +1995,19 @@ static int qcom_geni_serial_probe(struct platform_device *pdev)
>   	if (ret)
>   		goto error;
>   
> +	if (port->wakeup_irq > 0 &&
> +	    of_property_match_string(pdev->dev.of_node, "pinctrl-names",
> +				     PINCTRL_STATE_SLEEP) < 0) {
> +		dev_warn(&pdev->dev, "no sleep pinctrl state, not using the wakeup IRQ\n");
Even if pinctrl is not configured (is managed by firmware), the device 
can still
register its IRQ as a wakeup source. Therefore, wakeup IRQ registration 
should not
depend on the availability of a pinctrl sleep state.

I suggest checking for PINCTRL_STATE_SLEEP before calling 
pinctrl_pm_select_sleep_state().

if (of_property_match_string(pdev->dev.of_node,
                              "pinctrl-names", PINCTRL_STATE_SLEEP) >= 0) {
     ret = pinctrl_pm_select_sleep_state(&pdev->dev);
     if (ret)
         goto error;
}

rest LGTM

Thanks,

Praveen Talari

> +		port->wakeup_irq = 0;
> +	}
> +
>   	if (port->wakeup_irq > 0) {
> +		/* The wakeup IRQ requires RX to be muxed to GPIO */
> +		ret = pinctrl_pm_select_sleep_state(&pdev->dev);
> +		if (ret)
> +			goto error;
> +
>   		device_init_wakeup(&pdev->dev, true);
>   		ret = dev_pm_set_dedicated_wake_irq(&pdev->dev,
>   						port->wakeup_irq);
>
