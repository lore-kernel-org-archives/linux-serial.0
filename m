Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797425789;
	b=C7pH3ySVx1rj1iWakyukzkTpmTJUYKAG5zokjsrg2YVkAonCFCekco06aLGc8HJ4uFwa
	 WiEGo+yxFT7cjrcLAoai8g04pSkxJLdtk3Q3d/is2Nog3ebizNajBMqhPv7ztG2yctVgo
	 XYMqoiKVQpGN5TGzKy/Tiobd+XYJG2qPDeoex+e9P/2L4a4BgS0sRBbxzJouxZZfn4t7J
	 4WZBKcl72EVaStSmRP04gDOza2sZcVdlHySv4aiZg7DC3Im13yROfUxr0yn8wNbVvOJn9
	 qzFfHTyC0cDLQmrS3tcx+wC5RjeCwGGqLOTy982CmTm21VFHWbtjCQNHVAc1CunVsow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425789;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hAIZsjaB35lvCfkdBXJpBnTzCC9t+B7nR9FJAGlZvWk=;
	b=jZK1dBGT0ijQE2hyxTRdfG2v9sOgEbkjPkujpAeMPhoDHwLDp25J/mxTjYSaCjOotdWE
	 PCjVBeX6wsbkUZYtqRJIvUSiZBg1rinWjXG8q7RyGucSMKMsB+V9uPB+RJG+9/Edg0Pdp
	 +5dF/i5DA/o4uDWDd2xgnYTLROHMgxFVGdB679JisGuWmeaB6cjYZV8WcGcDYPvZbE0eU
	 8QRO/gv3tk86we7lfNmb4o/TF0KQcmOtZd656fcj+L5in1Rx9Ayhi8RbsG9bbK8ggO973
	 lQCaVeG+24WzuwjdcW0uWk9GQpvnUkEio7vGz26m/21u5+Q3xp5EnyjdybIfhEswAgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EN2GkyST;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g2AvFuwM;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC8CE606A31D
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 12:56:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC8CE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EN2GkyST;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g2AvFuwM
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbMho2030862
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 12:56:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hAIZsjaB35lvCfkdBXJpBnTzCC9t+B7nR9FJAGlZvWk=; b=EN2GkyST/309xaEO
	xPKX+IAe190hqTLs9qogBUZ9q40V9zW7dO63bHpbmOHbUCk1xpQvb9Xomob2dofD
	hlpod0mf1KTOKNyPC7Q4/Lt3UKlIHC7+AvuZoYaNSrCT4XDLEXGi/pPAxWh7xI7C
	o2XB9hl2EvtSpgPD/DmRMDxD1Sb90AXYeWF1md1tgcLmExQ9FH726U9E6pSU//aA
	28vlIl5QknVKqhRC1is1m4A7IzTRXa3KPuq2Pzste0dBdO64QU3Fq0xsXVBVwUth
	qsVj0lN9va+ULw/Mr0+LqJSQ7NUveeBb72bB030T4mee/x4RegQaHMFSUZtM2BBC
	pTEBrQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhhjjhm7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 12:56:27 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f439ebdb49so4141995ad.1
        for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 04:56:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797425787; x=1798030587; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hAIZsjaB35lvCfkdBXJpBnTzCC9t+B7nR9FJAGlZvWk=;
        b=g2AvFuwMhqo3TgBvy/QxYznvt6WUTJaZXjc03w7Ixyqjgzxou+Wnd0gmEg01NfbC4f
         9Gkn2YpM02xz1wLSeP6kVibjcxWooc5wIXox6TNYz+OXVikoKt5b4Cqk8tYd5MMfopZg
         aFMvfJCKqSd2/BynmwtARWUbJnuROVAEfNB9E27OtnRJapG1A87Hs3v/0lpmYpxMzrWY
         2ZO7YAhAuRoukEVP/igilCwf9XNGhQQ3+Uj6VcSklSbVIK5ImilsTGaaYx2TFnpmd/nj
         60vUG9DpqrQoFLTN6eWcQnvBdvwG/Ult899v47PmLBZe/+XBHw3iz2rm+XCj38zaCJh6
         ga9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797425787; x=1798030587;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hAIZsjaB35lvCfkdBXJpBnTzCC9t+B7nR9FJAGlZvWk=;
        b=lynJUP4sqh+ga35PWnEhSH5agg4OnwSOOAnYwr8F+u6NaSEqpgtX8dke9z50LIkJk1
         9NikLa9R+nfvhMj9+261154+9iLXpp8ektBaMSYZcCm6S6lHhQJ6AEu4G+csEt/gLTLC
         Mf5uKCXt16Ki3lbrVjdYCV+jn7bq6m/o0Z4A4s0mNdn0hFCzBD9ArCoHhjuvzhe5/MOd
         HEilE/k4iQ8qF3mx7gKR7dT7UaeyvGpB2rITYV++QSzC+jtQICB9XNOi5ZIfFSxEZGiH
         vHZosFBvkSrMhNq7dPM86L70hnW8jie2rKNxWjcXlGSDo2fD1Etw1I8NHtZFaEcmrUsR
         SU5Q==
X-Forwarded-Encrypted: i=1; AL+hErGGrJ09cBGNb2WpmkUFNuD3WwG8CkcJJdlwHp85A17AzlryQVHI7zFotf/oHwOKtJ1NjqO9qbubNWVqgj0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEBALyUvvmgyfkFWkmvsJjN6UIydkpsNw4UUJQWpfbW04kOjQyu
	Q9zr+XfLO9W8OtCE+BnrXJRkme3ms6tcPFqy3qNFL2AWrD+B1aju8a6dD85bK4klldFzFdHyrLI
	35Z0vJxkxVNMCBlkNnLdxmJGyCKyhAo/t1goVFy86Dcv+5nqDWKJsEB+oOIOZ+BWUAvo=
X-Gm-Gg: AZFdTZfv8TvPujjSP6sCfHT+l8IeWY+IPgWYJqi+15rJdeIn3YRoTap3DO8o0hIXj88
	yK8VPWizhsksfvj25WlxhURr+8L63XC1d1hKsRZrusL8/lS4N2gqK0Cj4qpmIRRF/zhg+KL2Wkh
	5pG0niG+aCwfUp/deuxFWZv6L/h+hA1LqBG7AI89khfXMxeIVcYTEaQjcFBm7JOL8MsT+cReRuE
	YKKyeYbJK9WG2zNfYtI9S/F2Oks6+rV0J1D2vMbz9TerGNZrG9TaPJdnvRM8zOhAOLl+WLKZU3s
	0p2hO4LusApGbmvN+ZIBhpoM6f5fpcduDTZkB0+JjE5gPCHSQdjHg7ciH/FJ62qnWPJk7lzH9AA
	31KzGC+Esr/Wh0xUwET6g7tlYns5p0Ycg04f7DyDj0pEOqFOj541KClT7QwP9uT9X12S4pBWzgJ
	YA25SAkmxTYVKsYEskaHNBdV2gppCVeLUGjKIuBvM7vNTCyLLOMiFolUJhqigOpEmDo1zshmWxj
	+I=
X-Received: by 2002:a17:902:cf04:b0:2e9:5714:607b with SMTP id d9443c01a7336-2f51f204a56mr41748545ad.0.1797425787153;
        Wed, 16 Dec 2026 04:56:27 -0800 (PST)
X-Received: by 2002:a17:902:cf04:b0:2e9:5714:607b with SMTP id d9443c01a7336-2f51f204a56mr41748305ad.0.1797425786711;
        Wed, 16 Dec 2026 04:56:26 -0800 (PST)
Received: from [10.149.117.242] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f51ba87aa0sm24973085ad.76.2026.12.16.04.56.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:56:26 -0800 (PST)
Message-ID: <47d61ecb-42e4-4420-b1cd-520a95e2c484@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 18:26:21 +0530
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
Subject: Re: [PATCH] dt-bindings: serial: Add compatible for Qualcomm SA7255P
 SoC
To: Krzysztof Kozlowski <krzk@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-serial@vger.kernel.org, devicetree@vger.kernel.org,
        Yadu M G <yadu.mg@oss.qualcomm.com>
References: <bc885a8fb12af6c337159f68e8e1e4d22e8774b9.1797397676.git.ninad.naik@oss.qualcomm.com>
 <5f2b147d-fbde-44a1-a91d-4cf66d15adba@kernel.org>
Content-Language: en-US
From: Ninad Naik <ninad.naik@oss.qualcomm.com>
In-Reply-To: <5f2b147d-fbde-44a1-a91d-4cf66d15adba@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: FOjFT54gKRtYkthdBfsIjN9aQhxnnrIi
X-Proofpoint-ORIG-GUID: FOjFT54gKRtYkthdBfsIjN9aQhxnnrIi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MSBTYWx0ZWRfX6iiTN8Mf15DY
 lyf1hNkkRWc5XC+pB0kgc8fHxTM/gkwkRK0ovCh05Zsh+kiLjGWwihmJim7fXoxh5svTnuxzV/b
 ti/06CsuwnyonGM+SziBiz+D4mPxXeQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MSBTYWx0ZWRfX1wCdEdadCVsu
 fyFBvzxAfrD2qF2sddY22/Vu59pFP83jxje4xBDaSc5YIAwRcwizjpdxsVadNzIihgE9fs5E6Iw
 mXbZjFkGXatAPi27hgmTayW5CvN2PmMVGywTOo2usEPndCpTWE2pCH+QPxfRys/nTZyNyvGIfS0
 26BcvmCdvfbNEwnXUMOkiEuDOIsHY4V2kDu7Xz/rmFevmp97i1p29wYzTTft00SaC/5XhbDhnT+
 uSoM7QrPvxBZqOyLtibHlFNTKAWQ8vM2bOax3mD6+cLrWSb13lVqpWxsJWSVhKzFHyAMe9mM8ns
 57pk0i7vg1MJi3iZnxF6guYmvCsKFd0bPdMAV/OHkPaBZTorcF2GcCMt4mnTkYltx2KOs2pyEjJ
 BCWKNcViw1O4X1ruVZfps3rAnwh70EKu99szaKSaDS3tJxmQHIc9zCaEGs2pHr/dn8xxD5Z3/FD
 ANCXPuf38NGZKEwCMIQ==
X-Authority-Analysis: v=2.4 cv=M/bYuCws c=1 sm=1 tr=0 ts=6b228a7b cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=EB_trRDZbl3c1btRtYgA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 adultscore=0 malwarescore=0 spamscore=0
 suspectscore=0 impostorscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160051



On 12/16/2026 1:23 PM, Krzysztof Kozlowski wrote:
> On 16/12/2026 08:48, Ninad Naik wrote:
>> From: Yadu M G <yadu.mg@oss.qualcomm.com>
>>
>> Document QUP GENI UART controller on Qualcomm SA7255P SoC which is
> 
> Here you explain briefly what is SA7255P, especially that "git grep -i
> monaco," gives zero.
> 
SA7255P is an automotive variant of the same die as QCS8300, where the
platform resources (clocks, regulators, interconnects) are managed by
firmware over SCMI instead of by Linux, like on SA8255P.

I will explain that in the commit message in v2, in terms of QCS8300
and without the Monaco name.

Thanks,
Ninad
>> compatible with SA8255P controller.
>>
>> Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
>> Signed-off-by: Ninad Naik <ninad.naik@oss.qualcomm.com>
>> ---
>> SA7255P is the GearVM variant of the Qualcomm Monaco automotive SoC,
>> where firmware manages the platform resources over SCMI.
> 
> 
> Best regards,
> Krzysztof

