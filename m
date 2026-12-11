Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001130;
	b=RscPDcbiRkagbiockyK1hIu6nWJ4ot28j9ZZRSrK1i7gfabMB7Gt0rMsT5EIkrCJEhwS
	 tpOGGFQb6eB25+oEg/ZkdBiUzQhvRqRnIPwGqUtJ4CbNeunQl+2AEs3El+6YURYWogwVA
	 H+KlDgC2Nz0DUi6lKADjRkAkKT8df6G6b51UhyQl78ixBqErCjSVZtWAhZGkC+0VAmx+7
	 8CLa8Xb25WvD+HGhjh/dAnhQ6Pw/nFesT6NZ5P3PD/jSg2tzEvgEchwDJjL2Hi+vY94ol
	 D7jBl7Q7O+zFAleCCe43ZUwbU4mqFFKNDzpHzqpAlISzgnnHJO+B4kzHL+r+6CHXjpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001130;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=d0+qVhZb4dnsMSPKW6F3Wod01tnUgTmuAzoEuo8Z5Vk=;
	b=MHOmV3j+DtkFAb6VV4fGj4phbaW4VZLQxrSSTQY7kv2q6b4/lceDw8Tb9D8Nnqq4wlkk
	 SfpTmTCiS62azME9T/1yDiuQir+cjVjxrjThVlLbmp8dVNn1yXMvtIDzjxOBXMwZi5hbP
	 Id9ChbN+UjmuCL+QyhU3k/DQ3B1pE+UrdSmbJ37kwM4PtgxbcbCEKflAUYvnaGJ2VjgXG
	 ilSmxkph20NQ1BihZ+UHIbvm93fOBannPQAJpDOxTfo2L3g2TbJHkZqYxG10olYjnEu5k
	 mhDClAkQqx+iYIXcxw37qVItVpo3+2WQAVGTQyLPgR1PY/VO5iFdJNPieBaL+gefA7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VKo9NHWC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dp+Mcn8B;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66899606A329
	for <linux-serial@vger.kernel.org>; Fri, 11 Dec 2026 14:58:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66899606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VKo9NHWC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dp+Mcn8B
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvOUP511199
	for <linux-serial@vger.kernel.org>; Fri, 11 Dec 2026 14:58:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=d0+qVhZb4dn
	sMSPKW6F3Wod01tnUgTmuAzoEuo8Z5Vk=; b=VKo9NHWC8wKsVfkvCH8JsqIZ8az
	kE1CYXgdbkUNjtnUAvRzzsIpre6x4WwxTiwOcG8MyqANm6wsUGNXI5couGp52aNL
	XhrRPuDI/G0V3xBYJlCA9NWz2glkhYej73hI1c7WMthrkU1U9qmtOgpLXv89NVVJ
	61A4lLmyTvovW2rbApmTk2zvnxQjLVenW8HPcB03InaVanSPs+lSeIzSakSC4+/s
	5l3KXgH5ZJAGqIM+g2UgEFNGc6RgR2SRmjeW9FkfwES2BzuEbpTUm4Zf1OCS2J+R
	0jVWBbk8ZAJYbTDY5cAFw/5Kj/lkimSu/w4hKLmClsU/8sOP+Oz1cgI8g5A==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbsv1se9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-serial@vger.kernel.org>; Fri, 11 Dec 2026 14:58:49 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b5361fb600so901562a91.1
        for <linux-serial@vger.kernel.org>; Fri, 11 Dec 2026 06:58:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797001129; x=1797605929; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d0+qVhZb4dnsMSPKW6F3Wod01tnUgTmuAzoEuo8Z5Vk=;
        b=dp+Mcn8B1RnQT63li3/oNt+kxSznRxdk8EnqOieiY8iTbWq9a4vt2eWpS73HWNxSjt
         ZuXVB6C6T8qqHyOfcNqeffylb5cC3wqT5i1bv+YEzmlGrNYOTbqMDkXddnuGW8hJ5NY8
         XjXkgZBO9jAvHQ13Vf4m0s0TxEbe1PIfZoK/uio+eDBORFDDEzRNa5df4aiKFoGr0+N0
         VEW2oPqyAKsl37himkK4go/woYdiytdkR+hXU3qlCymLExxMbXW7gjYO3OTh9xyNya+x
         0vmNX3Dxvn/jNcFaNf5dmxMG3pLxQ2vIKfwapVog/ra+/GiJ0jtR++AV7MEDZQHQlg8k
         fNPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797001129; x=1797605929;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d0+qVhZb4dnsMSPKW6F3Wod01tnUgTmuAzoEuo8Z5Vk=;
        b=M0rgxUU9zwVeWpq/2fdB/iJSQC1NUK/3326e+P2fiPYKbwguT/otVywBIomMIpEkyB
         uRvNo2SRFZmKWj8ATl+tENsEEMGt5jq48E2P3a8sfZ3kr0+9y2ABrg6VQ8o4d23+0Ghj
         au7SVW5MG9pP453LmPl+9rsUvbstMlcYbEdx+FUH/rbUtTs5XCMjVsOwVFaybn0C2hJf
         O47TBQVqeXPNzMlUgyVP85kM4NRj4bWEMiXH2dqOX7ZdXh2amCFVMEFUdoRyU5ThVzKq
         7iv14dRp3zWQZ2K0fJedMFxsHaWxC/bDFKLvoCit+YZHopdvW11BUD4IdN4NIYiduuPR
         qpGA==
X-Forwarded-Encrypted: i=1; AL+hErGRZCGw07G/en2Ui/WkNRPu/FjdiVnr9yfunRBptWLjvQjTafA0kAa10tdIcUCSO7xsiYJXYJ/TB6yPmII=@vger.kernel.org
X-Gm-Message-State: AB4q+uH69YZbiWUOkZ/N93LhWiw60PRpsWqIWM2pIOnMadlu+3h8NuVQ
	c2cECiIPTFEMG9LJdoD9WdM/sfD3JLFMbSo9pkKtiktgPBYyw0Opk9TaeQyGV/kqs5GI1gb6seF
	M7fx3ZYipZgt8Y5XZunl5wgX7/7WJ7wqGIqvuF9gw8uwkI2aKM2lGXy+nwuZlfcI0RcF2xG8F25
	U=
X-Gm-Gg: AZFdTZdWyM/XZ3BDE0h86cHrOkbbdpWoX4VzAiCg02TtCI3RycI+7yH5DWbA/auH393
	Kis5zT47FVruySblqtOHnqBwNgfUYLxutXCSr9YaRcQ36QAgxcJ2A8ylbOPTTNizP5QKBo6PvTu
	RKZK6KRxl5+fRRndvjaab6QeS8Oc/CLYW9cvQHExvqDhaGksAa7i/0auKUih6u/+gJ6FzGJz7FX
	Lfyj0ctlN4PUqwILsHiJNS+NlaZZUIZeUjbRC/rMNZ+KlRAxoON3Gg89QYaDKYq3jsX9S+F5Agy
	pZaEt2ZHNkU7MPjiTVf8pJF1G4sWBFOeF8YmrvO+gwAin9KsJGgqFygmoCF2LgHsdWf/ngLg5b3
	Pezu9E7RSGEgdi2WKu4opKC2cxqxKjqOhuULEx476UoCx7lY0L/4sdFrvuBmBxZYMe+/AGqrBLl
	DFhnwZlIe1U3l6Cm8Zmgcp7LjRrD35w6FukmEIQxzN+hCjgp/xltx7No4=
X-Received: by 2002:a17:90b:528a:b0:3a8:545a:9e87 with SMTP id 98e67ed59e1d1-3b8ba7ea0ccmr2468854a91.15.1797001128872;
        Fri, 11 Dec 2026 06:58:48 -0800 (PST)
X-Received: by 2002:a17:90b:528a:b0:3a8:545a:9e87 with SMTP id 98e67ed59e1d1-3b8ba7ea0ccmr2468829a91.15.1797001128323;
        Fri, 11 Dec 2026 06:58:48 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3ba213sm2622204a91.2.2026.12.11.06.58.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:58:48 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-serial@vger.kernel.org, devicetree@vger.kernel.org,
        Bartosz Golaszewski <brgl@kernel.org>
Subject: Re: [PATCH] dt-bindings: serial: Add compatible for Qualcomm Seca SoC
Date: Fri, 11 Dec 2026 20:28:41 +0530
Message-ID: <20261211145841.1261977-1-yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <9ec98ffd6cec85ad77738128329ec77777a1f69d.1795517676.git.yadu.mg@oss.qualcomm.com>
References: <9ec98ffd6cec85ad77738128329ec77777a1f69d.1795517676.git.yadu.mg@oss.qualcomm.com>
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
X-Proofpoint-GUID: sC_6SpMxhVZSs3YyefLUXic9KNjnlJCw
X-Authority-Analysis: v=2.4 cv=EttHPicA c=1 sm=1 tr=0 ts=6b1c0fa9 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=lyWWFILrSlIJG-8nHvwA:9 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1OSBTYWx0ZWRfX7rVKSqNPlgZ1
 T9/0eiZ99MAUR9JIiHG4KiPAWAabF1yAgMHz1e/CKIbe6OA8MNAtvIaEAoS5jj5n+VkJvzYZOoS
 feZvbilLSkV+IYGf1a9FlQYV8pfCGIbczLVWlp6S4OrxbW2vYQsfVsNllp4yhhe+Vvz1R52S80T
 GlVSOL9eYX3cA4WyDygrMYoRkvoTlePl0fWi7xBTBCgFeW4Ca2NKfCF96JdsdX/BDW1+AjQGpjT
 o7gdMzWUXPfMG4lxoa8hhFoE712BeTwPT7w1RLWd4A/tO84vQAXVx7a7YPG1Qmq6wzvpFhriMhq
 a60WLUWI5ITLv74gGB2cg1cAt4AI278znjaaqsoxylYZpQAW/DX3D4X1J65YLOTYLiegjpdKnRr
 vzKfw+AkewOGsnoKnkwgGk4Zi1Xww0RALSXQ64NxbsrIZZPytcuN+7sYDPv4fWMyO8C0JMVwtH3
 HujN9nNIymkL3ptwoFw==
X-Proofpoint-ORIG-GUID: sC_6SpMxhVZSs3YyefLUXic9KNjnlJCw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1OSBTYWx0ZWRfX3OGtjw+XOr09
 1PAwcw+wJqWJkdGED186jn2hUo238LcRzvkhzqtk7i/AH/QSHZ4tyYiXiHTAsPJQVoG2c7S1mXO
 0HhaCGuZv6ej3olNM8JhiZ80Pc0UVzU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 adultscore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 priorityscore=1501
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110059

Superseded by v3, please drop this one:
https://lore.kernel.org/r/0ad61e54ae14ecf042b85bf073f28f22dc9730ce.1796844750.git.yadu.mg@oss.qualcomm.com

Yadu
