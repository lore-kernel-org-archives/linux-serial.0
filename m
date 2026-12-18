Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587900;
	b=xK8vEi1buT1ebbvHYwpg8Jw+LuhXUzkjfnsHXcnhenoWUTN6zwZ/nDpn4vnI+zuQAZmj
	 0r/EKklXjy2I6UpSbcASg2YrGSePnr1pb1nEDYJ5apy6bBGDaF8C1AvuY3+rJplBxdm9i
	 rGXTAJ2XcrM/daFOnJJn5y9aoGjHKuTyGNVbYjALk4OysJvnLRocwqLiGlZRr3hEvL/TM
	 VNRnGFxHwfjsizF6svIKCHuCwVlsoODVKpqxvbszfa9UpfsbyRC4BhLteGabQG9IO/Qmu
	 PO5gcFX6LEtHwjplZP0l/fxZ5SiDuPgoxhAVt2dyqCUap1xOaxGG+hyOlZI1O4BFKgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587900;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qAn1TO8bZdHbK7AanXBfFeUduhbDrmMx7Eo1cI0lH3k=;
	b=gLOn25/WLh+SZyl/y4Ot2sj+Ju2e4RwyskZ6RY6Imea4gPt4vsb6luvm9toC3bv0w8SG
	 Dq+wqRCL/Uf+F4byqZixaWYYA+GzGZ/2x6ReJ9fb0OrccoURv8Gy474tI3HZefV/sr3lo
	 yqq30ob/cwxfbQkZwnSe2ZVLknVaEgDYMtLE80NyNFreslMbAu6C5xLNMb59+zgq5AdU8
	 YLQ37b8jc3vIkGp77tNYQVFEe5SwO8Tx+KxWzHRxDwoWyTydh9HirLwJNIrLA0Av06mNA
	 qO9qZez6R3zugt4O0ir+Yv2wXF1Dxf9GmWr1P3uq7LE5GoRbDvNpjQVFf5JimfUCTSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L3JdlklZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JKlHFSmb;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C8CB606A6A4
	for <linux-serial@vger.kernel.org>; Fri, 18 Dec 2026 09:58:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C8CB606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L3JdlklZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JKlHFSmb
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q5Ag3189071
	for <linux-serial@vger.kernel.org>; Fri, 18 Dec 2026 09:58:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qAn1TO8bZdHbK7AanXBfFeUduhbDrmMx7Eo1cI0lH3k=; b=L3JdlklZx8/0aLb1
	H2qgebgoZyP65b6yenspKJBXCu7Z+c8UvWl2wWRTtgpNGIv566f+JaTt5+vQD05m
	Ttl7bXhhXMr86wf+Ayvtidr5rMpuhf85mW3LgzdQRCOBoCrTycrvFPFSJmTHxnwn
	CQhwU4skQ+/ay9pV3uQqn3toSAQfvqVhvpmxl0cdaU1/ik2HGa2D8O6V45EO9GJ5
	HJsI1kNuwo9Ezl4Kj2lRSzSv/JDuX0aMXOzrx6IZn8Ic+ajK4PZL8DdsMZaFcS5B
	vTX4FtS6TPKo3EDGKYcdJ9O5OkRmPa+tXXdfuvFrCmPwtBRyXfto99VDbPp21yPz
	LQeFrw==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmm313mq4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-serial@vger.kernel.org>; Fri, 18 Dec 2026 09:58:18 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-9243e09e167so4984726d6.1
        for <linux-serial@vger.kernel.org>; Fri, 18 Dec 2026 01:58:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797587897; x=1798192697; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qAn1TO8bZdHbK7AanXBfFeUduhbDrmMx7Eo1cI0lH3k=;
        b=JKlHFSmbbVSox3E/yPXeFxFVGvg0Ykk5qQegC5jLYYWZIdP7UhKAekWyugPS6n/IXb
         jONxzleoEK410LPNLzTg7oGH335kvOtZalg2TZeWm014Tga1hOFwGHZl1m8j+uvjLYZE
         q39JkSQOQDAkwZwfJB32tFi89zRixYsEUskHc8qLm2UMggzP/fxKhYi+0dL3ntvd1Yji
         PUKAlmTJfcgLZFblft7571gcLvPE8kKB+dRJkwdlJKeGE3UMXOsL9u0a+8O8o4Pcs3Xn
         sVU+nUF5And02uO5kvTVZeK9IgkfJnz5JN8kUUPnW5NwnAYKmtQsvJ9JC3aWS9VvJh8W
         JbOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587897; x=1798192697;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qAn1TO8bZdHbK7AanXBfFeUduhbDrmMx7Eo1cI0lH3k=;
        b=PDoCVhoMMgQ1xcSOXHI9fAZd9n+XRAPiYde07f7Cud2iBYfRT26Kwd/mjDiQLcnmTx
         EU5KO3KeBkH9/iygXeyODvRIVyQKnspdzx6DuVWe6DPcc/KiA6yTMEnx0YQpOLDiBCrf
         O14FVuDYuHJRC1XU5MvdF/6QMlvUj89B4zHoWX4ekA3OJSFmlwdozrl7dspxqg8dRPGV
         02hsHDmJj3HDpNQnPcKKkBkDerKNMwsmGoGfEiZjZ1Gr3o7fJh8t8pOILa66ovq2N0oi
         Cy3n0MT2l436dh8gl4jjdjmLtC44XvP0RgLB8HcFfDA26JM3ajw3T99UpImVzNM0iF7Y
         rqNQ==
X-Forwarded-Encrypted: i=1; AL+hErEZPJIdRcRBUDCvydr+c+ZcKHWIjmCvbP0/1GuLb+LsmwbBDNbi+jVwlmPEHfniavvhrln0fVmZPsp2NWY=@vger.kernel.org
X-Gm-Message-State: AB4q+uH5CiUVRigg2SNhXtBf+lBEC8IfYekO+KlkHzEzmPajRkuS5mnZ
	DqlopydI0Cv99s5zMj9vji3RAGkaD06IgSM60/ffp7iG4O33Su4oytbYPqboctqx9SmjR0PHDDl
	wWyW5N2VPyYbimaDasM47+tBL2lrNCHh6I4zeRezWWyeP6ybpdGMPRtpYbAi1cd7XaVE=
X-Gm-Gg: AZFdTZcNKXSqlIRCtpoErhwtZ2mRiPoJc6XdbYd0PLzqgUO+NugHx5yd3LN+DF4jfzf
	P+0BZ9Fsyj/JpTkASSWsaMyyo9nW7loU8JQVLKWCjvBYfcIYzODpZtQvaPsPkkOsInaG/6OQXvI
	NWV+wIvGJqCgmxGAmLbsxYQumHKRkBpEWMIIiIz2pvSC5gwhh6Id6PcCD9XtCuszS8R2XLamzzP
	wKK2VhZnDfQfon6Sptlxt4ZHshmv37Jca5Nwjtlr3tCqeFdyDKr5gWSfzKYaxqkKoNGppbhq7rn
	mTR0SqdkJrGMqMH8BMWTBWhfX//Q103LmrRReYPV0ep9rW5L6Z32N1ETdkFy55dIpbpMzMBXdaF
	WVNza7o5+4/tfQp42DJ7h5WXhpD9nN6WyZMmKUoK52H/eFKevWWAA5R2Eqk3pH/Ofo/cHG9+x0h
	f/b9jonA==
X-Received: by 2002:a05:620a:2cc5:b0:94c:9c7d:3e3a with SMTP id af79cd13be357-94f129b15c5mr710884585a.4.1797587896866;
        Fri, 18 Dec 2026 01:58:16 -0800 (PST)
X-Received: by 2002:a05:620a:2cc5:b0:94c:9c7d:3e3a with SMTP id af79cd13be357-94f129b15c5mr710882385a.4.1797587896398;
        Fri, 18 Dec 2026 01:58:16 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8064d7f8bsm3789796a12.31.2026.12.18.01.58.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:58:14 -0800 (PST)
Message-ID: <b2225d02-e976-4584-93ee-cc30ea2efb41@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:58:12 +0100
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
Subject: Re: [PATCH v3 4/4] arm64: dts: qcom: shikra: Trigger the uart2 wakeup
 IRQ on a falling edge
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
 <20261217-rb2-bt-fix-v3-4-e7cffd2cbdb8@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-rb2-bt-fix-v3-4-e7cffd2cbdb8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX/aPH3TqqGzQk
 rMRDZLd9AszlYqWq9dTquy+pTgCT5Tnrf1Fs37l6uIT15RshRTg3OPHRgNmDJc9llYj4nDIOOue
 XYOjQRD3K17lpsJc7Z7hNMi0iUgqudw=
X-Proofpoint-GUID: X8hySRNMnRY64GNCKdRjiY_i_vTpqxiX
X-Authority-Analysis: v=2.4 cv=AqR7T+9P c=1 sm=1 tr=0 ts=6b2503ba cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=oDBlyXLoEaYTYYZA4G0A:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX1mc6YQpCYdnt
 jXY1BQgBfJza9q1MAQamRgGwmE6lOlpzG8kjotx9G31AVT1AVOUYlARzBM+KxthXJhGWmZIu/Q8
 Ofyd/W96Uw/49lyX/3AhF3kyjOFJnsYlr/rzYo1pwyNtmj5aH6WuHuW45Q3e72CN3givg3PBnml
 6JHHe5X5+g749kj6cnxIvAaOvxTTeYj4pU/vn82+KWMWuLsQ6iJ/6dYjJ9XOEQrH7kKHcNkjIXV
 3hUxzaOWzFm7I90R4DL+zmA8mNxDXdOlHat4Hdu6wdz0++/+lE7ucO2T77kkpM9gbelASnA1Uuu
 4nu05AVjCfjwQDcYd7ZFAjsSnJnEXPXTXmkxNzVQ8qpUW596X66BakL13mcmMgdShjckiQjNsJs
 MwmTH8CFxlQOq48ugexZk42kN+toI2LR5mTXmxLfIu5mqbDH+YYcp+xc8Q4Zzp8MzmJ5EliSmIg
 5uavmsHH9Afr/jtwbkA==
X-Proofpoint-ORIG-GUID: X8hySRNMnRY64GNCKdRjiY_i_vTpqxiX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180039

On 12/17/26 6:30 PM, Dmitry Baryshkov wrote:
> The uart2 wakeup IRQ is level high, but RX idles high, so the IRQ would
> fire continuously whenever it is enabled, waking the port as soon as it
> is runtime suspended.
> 
> Trigger it on the falling edge of the start bit, like all other Qualcomm
> platforms using the GENI UART wakeup IRQ.
> 
> Fixes: 3e6a70436d36 ("arm64: dts: qcom: shikra: Add QUPv3 configuration")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
