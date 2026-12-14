Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241762;
	b=4m/z/MIRCBGur5AxcT24m3bUjuYH4dfZZ41yBPZdsL/hNspGS02aX4pjeGH3nmPkCFrq
	 WiQ+nNDMmkr8NLMiXsxCqV30QACO8TQBsERaN+PvXC6wnsHtk3VLeqzydY0PNhdDgbDwC
	 VIUMHX+4FmCDO9Xvr3c+NiKn79aqBSERM/kxWurfqsh+54rJiyQv0PfMUJzLiiweploOj
	 A7jFD1qUwoGtizeeAOQTdOYaVeQqpnAUQbPhTxAohZekRnZq220MNlU6re/ORkJ8eqhvn
	 LJaF1+wCvTULfjcknykp+fZnKYzEKLnM74lAbH9Y+t7sU/PFfAMKXbie954TqahKgPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241762;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VCQMTXiKbJGUGON+0rgr/n483B69nn0cpIe4SCE5fUk=;
	b=El5DGd8B0rqqeQIjt6tJgq5JIukEPPiYQwIYtf80T0BOf2hwcc0QXLIB1RSlnmJmxfXF
	 tdwbTyEnWJRTx242VG3nfzIWJ44Gun8g4LDhIU+s+G9+W3LzImveUoxnGeStKUyvMmD0u
	 06n9PUG1xLbNwOCRIo5bqyJ2jOyKRsPWWOQT2KRkWMOXQ36l0bYFuNdydG784FKFYW+Qn
	 s/rANsy3EOA4g/PFLbjC99cFBFNtLEoVzkA2AEjBUyFOVvpiXW5fTVKChCFfWjjKpEsIY
	 2cWSVQrFb02J2n9W9sltJ8uYLFqSfTvDUUJA/lUWPkGKa1vTjUl1XAmfEB+LVgeeVVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dFtDydtu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Ku/m8Ldy";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92777606A327
	for <linux-serial@vger.kernel.org>; Mon, 14 Dec 2026 09:49:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92777606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dFtDydtu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ku/m8Ldy
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE8oQSs3893155
	for <linux-serial@vger.kernel.org>; Mon, 14 Dec 2026 09:49:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VCQMTXiKbJGUGON+0rgr/n483B69nn0cpIe4SCE5fUk=; b=dFtDydtuXdrNthNO
	3ny9W6Hm4uZ9JdP7yjlr5/pc2ZUBnrwXZknUCu5GH7xA2g4C7f9zbx+EJVNaGTYV
	fKKwJU+FjpvtuAORZMuo20S6ZXPUkgLlZPaUhWxtavM3lQZKENHQrPKHVG+7tqgV
	ySNRYSsSNP94UO0kpS5f8oQK0JDNW/fEwjPuNLOPowk+z/3eu1uruS+7igpmZ0nl
	PxqNBb+518mnleoRzsxkezHyCXDaES69P0MDCyCkVDLRUXec7mbRqn0xFDvjwKiA
	DgR91aHUJna9jeKHiuyJ0qArt57exi3iUVJSPl1GAKTd71vDk9lHYz6NwOYPh+yK
	2nX3Sg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjda2g83c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-serial@vger.kernel.org>; Mon, 14 Dec 2026 09:49:21 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5360b8cf8f5so8536831cf.3
        for <linux-serial@vger.kernel.org>; Mon, 14 Dec 2026 01:49:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797241760; x=1797846560; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VCQMTXiKbJGUGON+0rgr/n483B69nn0cpIe4SCE5fUk=;
        b=Ku/m8Ldyn7Z/vyGq+eUv5kXYOfBQLzGPiMLJJLoWyDLQa7xZnnuzeOrJm86R3hqhkg
         7A3+ggJVIOnCUHaCAVRxHu4pefzJOTrbsm88xl/Lcdz+iPj/46LciE6EsfecWH7f1PWz
         WRu9rTM7fFgwaVdmzFlp2V2CO7gJTJagvTIcyWC3Yqf/Lg4pMmP3NavPGhdfXJC0/Ui2
         pCf4Y9yOr2uuBzRqJDVUa5aPGsboMlqOGFzBCbO2wxfejGVECtgqnOLbwYrAmGdmp9MC
         8PlGVEL/rjSNM76rgCeE8tlSm4+70mMF1EY1FmQ+b4tggME35GDlIZEXODDXlxftklyw
         rGWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797241760; x=1797846560;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VCQMTXiKbJGUGON+0rgr/n483B69nn0cpIe4SCE5fUk=;
        b=MPX0wfky0bZ1z7ZsUqCgFFhG32GhMqzCSasNk+MB9vvVnBQrKz12FX6nTjIU9nXu0h
         LydGU8F7yyLVy5WOM4cNQH7uS/2S1CvJeOd7eoZ13Lc4zWTMq3Uq/KlfBpHzn7XaCVW0
         rQ96sSMlrPzd/VTlF3EdeQAX01Mu2Vw/v3BpnRFN08juNmQgzXltvR0hdE900Gf4Ir8f
         WG0WYuKlqArMyF4B9l+1p5DYutbZCXjnebNY/3sExp/wf35VstwQsF9XNx+G2OLqaPWy
         n9IXONBk2nOsYTb71vr1z5UBi4eYYI07AZ+sEWWzKNRu/6KzqvcSInSY3gTC/bLXiqQ6
         a/wA==
X-Forwarded-Encrypted: i=1; AL+hErFXxqXtUZMpx2AkeZHvoavM6fUJeaHwTIiJEXDfJ0yAKEvlnxEAO66yeAjMFltouukjvTDOtQ0q8M1Mdyc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8/YdhEIqm2hMQkEW8diQ490uBKVU+OsTfxDs4cpQMLBuL3qGfd
	qHPNHcOXw5F1qTaZgX0WXl9BAGBbSJnu0G4xjdAaZE5wNRfSqDIXGMvYHgUl08xT5thT31LNst9
	oQUnEuvkjeoLAWE0hYYlsle20gOZLAcnkb6n4z5dG8RQH+dNoEUmJ9KH8TQ7oMYI75MU=
X-Gm-Gg: AZFdTZfKvz9R0D1fj+A9jd66Nn9ZuuN6szr/yKv5uCOJSwEV6zI5rvuKDFB5yiZjU01
	eOhs63GQ+UhOszxywD32YYnGEoC2jJrwCdt+8XIQrPnJvzjoGSl40OI2Y7sKKi1a6NgWHZkxKwb
	MrOl7zNufm4avAfaV90PBwKqhq0ou0qeEU5DNsAcKea3qEXEL8fZUBJ447JcJuFt6olzaTfERIU
	9yM4A+ISKJSZRPjakCxyyXDI85tDt8MzePneEGLeIRZo6l65Nuhvi5tlPip2h41icrnLhqCEDhn
	QMnLnfj4zpSWoGc+3Nn8l1pBWsRCf+NnvMqjX7tj/1Mllk9Mfkl5z/rn9E3ezmLZl2rZ35ywJe6
	uMAOsLdXNolHdNX16uZoLjc/kI9X7Efjum4Ey3F4ZvNut5LBmdIjLx/LnYjOM+6VrX0Cl2AA=
X-Received: by 2002:a05:622a:aa8c:10b0:55d:37a8:9d96 with SMTP id d75a77b69052e-55ea6aa3ce4mr125200931cf.2.1797241759842;
        Mon, 14 Dec 2026 01:49:19 -0800 (PST)
X-Received: by 2002:a05:622a:aa8c:10b0:55d:37a8:9d96 with SMTP id d75a77b69052e-55ea6aa3ce4mr125200371cf.2.1797241758992;
        Mon, 14 Dec 2026 01:49:18 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017b684dsm155746966b.50.2026.12.14.01.49.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 01:49:18 -0800 (PST)
Message-ID: <c677c545-663a-4d57-a353-e0bd7b7d4f90@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 10:49:15 +0100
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
Subject: Re: [PATCH 1/2] serial: qcom-geni: Select the sleep state before
 requesting the wakeup IRQ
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
 <20261213-rb2-bt-fix-v1-1-2921cff85262@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261213-rb2-bt-fix-v1-1-2921cff85262@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=L/mI0OT8 c=1 sm=1 tr=0 ts=6b1fbba1 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=RGYMJifS2nHHJXhC3rMA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: Pc2OGcoLIxkqW4quIYsLuu20tbFUUo-W
X-Proofpoint-GUID: Pc2OGcoLIxkqW4quIYsLuu20tbFUUo-W
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzOCBTYWx0ZWRfX844qqOooL0Sl
 oNxj9nZpTon2XHPZdMXodydOOXd0w7ptbxKzjuvowQSu00y3NzBGGKHsCpnHqhk/vtNlewH2ES2
 TQp+T+zyhc4zOelzI/ObK+Z5K5uUYVDhNvr88lV7hTSHWs2a/trBzjNECDslHlaSPVF5EcjdoGK
 tQnj4nGhvD6NmHrNWEupvekpSe6mNogDUJWtA/jYj/47zYaeWsfLRxIxaZ+EH3lZMcqi4jLBqNp
 DyBn7taY7dlFTa7IJOXH9jcGAyXjntIlbpdEKb8WHVIUZbdKDpHKMq2dgeV5Y9ddqT1pnURTGms
 1oTJzlvQRcdqaOegLPMN8OAyqkBlP78xngpem43/DFBcWuQBpNcjTDGlwdjIw18+xgHSZxUl9Dl
 CzZFUZJ6SxK/D1wUy4hy6FkP+YWHEgLRw5rvD5uwQ3vqlGOPUdrq421gD9ROesM96zmPPAOKTZ1
 XGquUOH1NtcHSqW/thA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzOCBTYWx0ZWRfXyagi3PULRmok
 Z2hxohuV9zLKi4igO3Plt79Nzr5es91Oqci3gmk7C2Vl9QIMp/vmN8/kuop0fguez/GIJPNSIBN
 phx5r8i0o5BIwHE6EnBMuBhS9vMclsE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 phishscore=0
 clxscore=1011 malwarescore=0 priorityscore=1501 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140038

On 12/13/26 2:51 AM, Dmitry Baryshkov wrote:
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
