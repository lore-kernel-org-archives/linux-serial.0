Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587884;
	b=s9OFtUDqeMBU+jEDahBfZwfkPtg1wXHpvFNYkbF+uiBtzrcNog1b0L/0pYUiReWFvGZO
	 tHmw4mbRF36eGKmH8iwKriXNu3HoXrKQ7I4rt3A3mlyj68J2ehVlHm/N240hYiLR/0VKS
	 eZ+WwgZjdYdSSerUhd321UC7Eciqi5dw4Yxl9leFZbJz4IXgkpwSJr+zheyzTepusULhP
	 +Z+P/h6wtx5EjyESL5dUg1jDyri1N4KHBL9sITJazefVDhXLY6CBvtWojbfeh0IBQFcb8
	 pLUmcJ3g67n2aRmFttRPj23BJJ4Vwb+TIzQf8yz+1ExzgFxuHaJW7NDRqHewQOBadqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587884;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DqI1xBh9UMGOxfm0rRuyoRlwkthYrGlM1Y1CZYzKKNQ=;
	b=XvMeZw0OcdwDEatbF4z05ajW0fTrXMTsvechywXwsYADIE8ey/VdDP7VE5eVQmUgrHvN
	 1TGbahDLdCfp+jfoWUwN/L8/72yz5W+68nSJ6bLCIhCWW4vxjqc4NHjqHLOlX2cEi7Gob
	 zpDj58IlcdhBbd75Hmeeu276vU2zLYutxCE44R2urZR90HMuvlFe2LgLn/UXVU7c4dWVY
	 PPFY4ncLuX4EHqSH1ci69zJFvbbQyrt9lnsGxaCO6AtC8jJiTBUhLHYZwFjz2ivaGZtJo
	 AejM30HXcaGgzopdf0EMeY+W9Tu72isWZgttdgRaQqhMxRdewD7edThzTKgSPRLbN9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GLQHKTZv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c1ak3MEZ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF9BC606A337
	for <linux-serial@vger.kernel.org>; Fri, 18 Dec 2026 09:58:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF9BC606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GLQHKTZv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c1ak3MEZ
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q1t21844679
	for <linux-serial@vger.kernel.org>; Fri, 18 Dec 2026 09:58:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DqI1xBh9UMGOxfm0rRuyoRlwkthYrGlM1Y1CZYzKKNQ=; b=GLQHKTZvU2u4rwni
	T4TFWvSvyxoh2DgsZlCiLuJ2p69Z7AWbMBhcQcQdPJUGf9mNeyb7eBagYI4ZZ4fa
	vf/U/G5iWSvTfZGmG0XOT3/3MHLTsZC2y4d6wkEXPOtxrhV8w+bNM5agd3QX5R1r
	4YDH63Rs1vBWokS+0d1Tgf5bpsdhU/r7XDbLml58DfFGfUUSBMsq1ibOTE1Oc3SM
	VuaIDbixgTM8j8xXzBR01ajUiw/g/B55oVVYhZtJJ98OndTTPhNsK21ZlFxu9N40
	hcpTquynVe8++9dXpwdaERaIi+XTS7ERhcfDQ8YXSvkZjofMoRENsHCGcdu5j2sR
	c1I2qg==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp0vta-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-serial@vger.kernel.org>; Fri, 18 Dec 2026 09:58:02 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-9243e09e167so4984026d6.1
        for <linux-serial@vger.kernel.org>; Fri, 18 Dec 2026 01:58:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797587882; x=1798192682; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DqI1xBh9UMGOxfm0rRuyoRlwkthYrGlM1Y1CZYzKKNQ=;
        b=c1ak3MEZIcHpinTlfyRVY/mvTc1sCtw+12XA0vPJsy9/wZe05+72t1/FasoRMXuFJT
         HMTs9ohbqRk3WUeW64Mn22cBYijeTAcXNTytC4t6g0/qY6mYQN7WjWXFfOcxiz/w5Al7
         7gGF+DQSSnelxEFFDALuapwdSwlkSVzQTqETYMBLkXSGmdsQSMR60Q7dFJRPpFIW/MhN
         +Ler5CXLb7eOK8RwKHmoEsvLO1EvpIqefQ9VDnDQvvvf5Qqfsjy13xFz4YYS+hiyqBjF
         5iUc64yv4zucTk2ygk45NbORMlFvvivH0EmYTMjjTsnYaoT07Dboh9hwIFOu1Lj+6lbh
         2qqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587882; x=1798192682;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DqI1xBh9UMGOxfm0rRuyoRlwkthYrGlM1Y1CZYzKKNQ=;
        b=mzF7x7MEqk2JgIZLJhikFLI0w453RzRKQf/0zlT5KamQFiahc5rcOujKV8+J2oLCjX
         vHf+dqEvjXxmbhWV70hRyhp1i5oAu2u7DkFzAeiqvb7JZWinHEmKNxq6JTpNrTtw3KK9
         BcLKtcUQzOnL1nvIGfVUrAI+j88ugjDw6cWVFVn6C5mHCKUO5BwpO9c7S9CjYn9L6caf
         ZJkzqaUrsf4sOHew2LNMVzZmhf4v4RFFSSirwJjmNJOnjuRwVqNlRaQ/FDLkAlqENqWy
         pTiG90zQtYmeZIUbMUzbH2MXAEtgi5+7XmHcb5PeYz/5H0P8rILfY0GkVg/aOjKu+H5e
         7UQg==
X-Forwarded-Encrypted: i=1; AL+hErFtlQsPfCMo3R5aivPKaiptECLc1ESkAcX8owQu3CXv2beSV8aB+LEPffJHaJS1Ma7hxEVFsFEhsaOWiPY=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6ocGDHvE89m5SLG5YPx361iVLD2neL1F6E3IY75/BGevVLKgD
	6ArOHTG7MQo9Mb6lIj6/rxGAEJf471/vhVWbpKfChdcTbI2Wmdqz3h1UTw9OgrblEnAbQyWqXsl
	Z2+hfyRh/NDt3hwitgtEEGccSo2zOWSC0WnDM0vekljkrvujR4Z3mFAgFHNJ97tcyftBXJY4siH
	I=
X-Gm-Gg: AZFdTZeS1PjlPMs6xrWtaWZCb8fJ70wuXZOKYV5104IK2oBdDbrfjsJXIQVvmE6tGzd
	1e+uk85lS5KAnjTysPZ8M/Zs0zMSNO4YD3NfJLTLGOqJPbh22FbAAlT0/IIq33Aq2A5LK8jOWQ6
	rmyh5Q8ZQ9jXbwI7xLbFffg6vCEeZfL4qpObzbmfGcJ7xNHmqMTcmGHUrRrDOZDwoHOVizCAQQD
	OkQVl0MOSy98Yq2vG1BAaOfvm9eKqNjMzsjsNDkG0aLZG8xvIuvi4zxdxUrY2tS/95nPQ/uE9R8
	F1EcUfO3Etc9xin+4J10KF10ZdmL02r5r5eDKiANwNdgUaf2nB0Ysyf/Ulbq/tzDgSYg2PjzvL5
	gs2BoLmYq2i+YPtL/OfxIrvKdBdf2x+K4002hYy5PVK4QCii4HEeU5mSYM7ZQiGaQdILxPErKFK
	Tj/tVoGw==
X-Received: by 2002:a05:620a:2409:20b0:94b:d007:1d15 with SMTP id af79cd13be357-94f0f040c9emr804486285a.2.1797587882040;
        Fri, 18 Dec 2026 01:58:02 -0800 (PST)
X-Received: by 2002:a05:620a:2409:20b0:94b:d007:1d15 with SMTP id af79cd13be357-94f0f040c9emr804482985a.2.1797587881623;
        Fri, 18 Dec 2026 01:58:01 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6cb4a3a7e36sm1563898a12.8.2026.12.18.01.57.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:58:00 -0800 (PST)
Message-ID: <6661697e-1d91-4644-8317-73547e37f198@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:57:58 +0100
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
Subject: Re: [PATCH v3 3/4] arm64: dts: qcom: shikra: Add the uart2 sleep
 state
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson
 <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Xueyao An <xueyao.an@oss.qualcomm.com>,
        Komal Bajaj <komal.bajaj@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261217-rb2-bt-fix-v3-0-e7cffd2cbdb8@oss.qualcomm.com>
 <20261217-rb2-bt-fix-v3-3-e7cffd2cbdb8@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-rb2-bt-fix-v3-3-e7cffd2cbdb8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: A2Rv-y89UwG-7HTwsaVh-oadvCQRwRR3
X-Proofpoint-ORIG-GUID: A2Rv-y89UwG-7HTwsaVh-oadvCQRwRR3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX9lJKaX0vK8U2
 Gto551MhPzhWXNonFKrkae3O9vRIHqVTI/pvcSeZUpPZVdVEQh7Db/J3jrzGlIllyV3A9oB/T5n
 ak+zWB3PI/mEFgnGE+6sQc/Gd18BnFPNYGe7Sbq1KFnJjtuJhlkt1qNED9RZ4a/P+p5GgCx+1+2
 XfuB7MB6ri5UGjFbxgXjdBSVjsxOf7fYRJVGEbd+cWG3bL4rLDq+qeF7stHAtxd2jQNo7n/vCCF
 pEtaQwNrVS9hKZNCW3BFIOri5Vs+mCWZaYXJBQ0zBWCp4o2C3gh9HryUlWI73Fj+gMDYLTPk2/s
 Ka/S9yxyhCSosA0/5YYnWf2oaJHnel7/BT+7DniFqqRKIBVkw1PgLGQfkuxmQKrdumzcwOBqtJ/
 S+7nU4Cet0qVELd7f7udJSUUYIM9H3jJP4B4PtVIZNnKdsBRdUbJyHNuaV8Z1Y3FwsCG7WvW8vw
 PsWTxtLxBElbFlUPn9Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX+YK9T+n2HXfJ
 EdUppRx00/2slC83tBhlFuO/hFE1hiLoKEklFx7snJOTVEoxW095vMEuQQ6DiE4NVAQk0I7mELW
 gFzwebtYdHOy38XEo7/JGOyJ9exHp5k=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b2503aa cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=79uk6wlpNP8uZgNYfaYA:9 a=QEXdDO2ut3YA:10
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180039

On 12/17/26 6:30 PM, Dmitry Baryshkov wrote:
> uart2 has a wakeup IRQ on its RX pin, but no sleep pinctrl state.
> Requesting the wakeup IRQ muxes RX to GPIO behind pinctrl's back, so once
> the port is enabled it would stop receiving, as happened on RB2. The GENI
> driver now skips the wakeup IRQ in this case instead.
> 
> Add a sleep state with all the UART pins muxed to GPIO, matching the
> Agatti and SM6115 boards, so that the GENI driver can switch RX between
> the UART and the wakeup IRQ.
> 
> Fixes: 3e6a70436d36 ("arm64: dts: qcom: shikra: Add QUPv3 configuration")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
