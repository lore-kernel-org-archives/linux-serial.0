Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528661;
	b=sEHBwqPk3NS2MJhnZ9SdiIqdwUoEFy9dwknGth1qZ8H/ADnRdKSmOw4J7FF6493JRzQP
	 8iR3HMsTHo5va5yQyaq2OCFJArAyoX9TluIU26WUrVQEnrS9q1TfkygJf/F9iXi/eAXnZ
	 Fnw0IiM3wtAikr/KIMZa3t9CwpgFHUBYartGbrRXi3Jt5gAyEGgsrN24M87P1lRU+rXvM
	 W1qem7jqX2pDOBBrfUCEvUx/6aZjU6aHq/foH8w+oHOLwRcDrzhWcHzSHoyDaH3zj8+xx
	 xohMrRF/YJ4sFK3cEMgG6U5yhRLm7U4hrzgFSuW/AjvAj1jMstAQulXGHVw3Hp7JyPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528661;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=BU1xw+5SzYBs1OVhWeYMugH4MvKYxs3Z085E4g77hVM=;
	b=3NN3YRlSmaJjL3DzzqPmmJHucWW9wdbkBWt+JVMpAlEetmGFQ6Hf4p1brAjG3n2UzUho
	 wmwNT1lv7oESFjb2NnjsENq/bkKMhVFJp6AU3zwCqnXJnSQkbJlp4kpp/YDTjRSYKeX59
	 LZd+k6k66Qe5LEvJ+2WFe3X6xscercGl1OiniCehZQ+RCVOPLzrvchuHIshKU5E7ZBnr+
	 wSrfSwj/QaIDY5hSTint7WoiRF4GRGtVUviK06xg7ccW+vXzIKX/zIciWeCXninQPXEOf
	 WYJF8QwCh00fA+Jwi2p7rc7Oph6y3zWAkH+qV34ZvcHB7vsfPN/mGKuk0usFBLw6X8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="VTtSzSi/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KGEEqLEH;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D93E606A698
	for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 17:30:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D93E606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VTtSzSi/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KGEEqLEH
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8WJR4068225
	for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 17:30:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BU1xw+5SzYBs1OVhWeYMugH4MvKYxs3Z085E4g77hVM=; b=VTtSzSi/bvfSiem+
	EsNUdm/CoEeKnIwmTd3TC3lNLQL8OChAf9GvVpWh8iBKuYfvaoKbnKDqoLNENHMq
	R8eWspDOSX3KIuMxOBTbTMsAuX+Not7q8AmoVrY1RCefhnuyyWpYuKfLHX8wU9kW
	Yful/2vaBbpPZBpS1uFZEGNbyfrBGK9gsN2/Ig5XnsPd3QdiQPJ1OW5UZAb72Pl/
	wXXfyDX4cSddGWwTu/UuNKqc+GXZ8vETIPDPZ6lGuqwGm6ABR9q0ApbqBKnmg66X
	mL6XOMMz/XgStaapcgQM0DRmUTDjIQR15bEQ+iHTJ8R8V8+ix2pJrWDa3+5xVYF6
	AdtWdg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmb0yjfrw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 17:30:54 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9496ff065bcso150319385a.3
        for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 09:30:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797528654; x=1798133454; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BU1xw+5SzYBs1OVhWeYMugH4MvKYxs3Z085E4g77hVM=;
        b=KGEEqLEH7sTMReMAeP0rf6GpegFeDIuVegOm4dMm/zbBgqHMWRUrv5fe1AurIMTiz4
         3P4wyqzjFDkuscbXXBnDO7mXcpoIWA+2F1gYsANo+VDSw6ayEOSiZvvk+n6hykNnreV1
         F5yXD5Qt0+qaJ0cJmvDBtPt8PnTuCJ6wS3eZux8A9yVCVgg8RfS17FDLNbjOIrO0r9yd
         Xa8/HdqAwHBtplVh6M4rB86nCqLJF4ErmuIFHUWNbeoOTlaybZ9v8Se753ti04yA5ZzD
         cw0NLkV0XM6hcW+By3ArvA8uUb6I+OQjP/kFg1Z1ROECfe/bZAVhs7zn40KdUvoltZz8
         vdAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528654; x=1798133454;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BU1xw+5SzYBs1OVhWeYMugH4MvKYxs3Z085E4g77hVM=;
        b=ULy4Cs7tTuJr4klIgsqtll+lkoa4ZpTxwwgtHP6XlGP+VsBLAYlcpdu7xxtt6o592r
         eB95IfDehFVViN1zUJZRViENVXrQIRw3M5lyvT3/2psDZUETSGACx2cWkd32LmvC8qve
         LnBwD46IUPgGLpkxpSc0bvqmo4/TPBn+uqWFq+Izh3C2A0PTHsAGVRPg93i49xKHXgX8
         d8JoruSkGm3CS3OZsHq0pXXAI8Cng5eD9XTmpdafHCDXmvve2Ks3QqI1iv9rj2H/xjSQ
         F2FYnpvou/AZ7VdKjqLQwnMHu5wiP0Tl9DXJM5IQc0FQrw11r4o0Pujv4Uctgmfa2SZQ
         u2NA==
X-Forwarded-Encrypted: i=1; AL+hErHqT/3xLG8FLs9tZmia1pjYFCKsvKeNxMy2YuJBsJ8K5sGBZDoc7ytuwLLhBMhikI0akjxmmvWrmxtKjVY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGnJ4PJBK7X3QQLVXJLDFvoB9YDY+J73t0Qo09f+9uw8rBM4qOw
	kD+bHQ3FECT9BO6juEuMQVuYkCbOgs4Bks41RVEYyIYkWfXqb5Xy0tWD2AAW/Os9CKlL1EoyWyW
	orgTOkWimaPGHAJKEuUHaTsp0t/yRC3RF0UeQjGv4wSs+nl/1qqI5N0aJwQQ5putChdw=
X-Gm-Gg: AZFdTZeAPGTPz/dHsUGw6wn4K9qOlO36/Iv7wjsojmUXnAWGccJ7xohq5vIhFoLMdjX
	lelE0F5g0DWOjfNsnu4TayrW66HRNpjHl1bV155o7N644F2uStpzbDlpxu+MsPidL/1E85I4Yb+
	7AbzFzKWIAC1PP7WgGNjafdzCvIM1rgFMKwWPICr+Q0+JIlrsvpO3ijeWzclL/iLIPcK9RXNvFp
	aLTwxwYDRN+e+zRIKuCSID1io6+NPSybDSXu9awz/Z8lud82D2lDgntVldtOrHW/MVnw3yjQa7h
	rOdxTzxcJCVYjtejm7xgyPhJ/Dl+AYfkb43hYv0uFkHaQXl7uPsTI7fATLNjcDVEkl7rSLhG020
	TsDl/XGVbR1PW4tw19l0Caou2KC9s1GkhFGaqaPmGRPSOoJlh0iZiBqFUUizVplYSh1qRTTa30M
	Gx6q3o/EJM8dRizLTSX17DggT49B1/usIm8+uPj2riCa7kS3C5WEhSiFNtGCnLfVgn2iehdzXD
X-Received: by 2002:a05:620a:2412:20b0:946:1219:89ee with SMTP id af79cd13be357-94f128b94d2mr341468285a.45.1797528653469;
        Thu, 17 Dec 2026 09:30:53 -0800 (PST)
X-Received: by 2002:a05:620a:2412:20b0:946:1219:89ee with SMTP id af79cd13be357-94f128b94d2mr341460285a.45.1797528652818;
        Thu, 17 Dec 2026 09:30:52 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bc247a5a84sm2717321fa.7.2026.12.17.09.30.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:30:51 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 19:30:13 +0200
Subject: [PATCH v3 4/4] arm64: dts: qcom: shikra: Trigger the uart2 wakeup
 IRQ on a falling edge
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-rb2-bt-fix-v3-4-e7cffd2cbdb8@oss.qualcomm.com>
References: <20261217-rb2-bt-fix-v3-0-e7cffd2cbdb8@oss.qualcomm.com>
In-Reply-To: <20261217-rb2-bt-fix-v3-0-e7cffd2cbdb8@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>,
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
        devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1098;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=I0cz36hWXZV8k6n+yzI/Ra7v72qj7cO2Xc1EjH34KOA=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJBw/uIyUlAp7bejA5rJFjtHJ9y0reVlqVXXF+
 kzdu4ZFGFSJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayQcPwAKCRCLPIo+Aiko
 1a8UB/95eLRgytE0apVVUAeot5jjhm4mfJaw8Y533SOaTBv/98kRWHHxfZKz6czfj/oANiG4Nh8
 +V7MzSrSo1FI1c/PHZ/2fdWSBP5LbWL+0TdujExmLe9x8TIf+cs3s6rRkTZpOr8eV6Weq7xEJq3
 EP9ukjmGnXLpnMPD9OnzjNEJYPDGXtI1jp10nf8DyrcMH4PlO4QrsfduOkLjGQJ2fSomAbVPGm6
 HRzkN8WAq6VUUF/HaFAKpaPwlFMEdYJn+jEUqUmzhmeTmg8ukk5OY6SYMhuaf97bP4wvfPLQK4o
 vy56nE85SUj4MH8JoAb3Y7t7pmGmKfgcE2wAyM/dma/j2GrN
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=GdqCDgXL c=1 sm=1 tr=0 ts=6b241c4e cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=Je-HSj1cPlR2RAhmBNEA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2OSBTYWx0ZWRfX79CMYevM7YJe
 sJJf4o4GonA7TJ2mU5coRo0jujw9ty20225dym9YTmRbnNa2knaKQcMM2ozWZ4F7T+ldBrEaG2x
 5XUVixX+ovKr0xr6owk8EkzCwWStrtk=
X-Proofpoint-ORIG-GUID: CB6JJsSAg4A1RvTIT_czY-4UcBGyk0dK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2OSBTYWx0ZWRfX9725wvJJEV7p
 d6PB8dLY6CtfIi1dKcNP9IVTbQeF0pWVWFjXUrS/SDL+H0MSy57h6oVno6Xjdri8G0me5B+yt8w
 /5Of2JuUJsX1ypb984y8TeduP+a9N5rdZHnTzo6oU4m56+PBJXLmifwVPCe4HTurKT1kKQwA6di
 k0/RIh9D9vuznq8eu45/q02jDizqWOPiIKUmWCZ74kL85pIXozSyF/uJCbgVhG4CRSFWVgKm5yd
 7WAywf99ch5zjo/BtK6CZ1fThY3DPckS/GW6SiniFzVEjRmPyObdyQq3v4vD2KvIFLXg8mwcoWR
 RjcNHDfelV0RhZEk1bJp9C81u5GBN/46fKU9mna2XWnWGUVpfcF9cyAmivopE5KF0BAEIiyR9+r
 EhGBH7xvhk7nL3CWz322V4rfiKwOivdRIsnx7m36P5bxN4LtjsnMLgcTzwhjrcige8Na8u9hvbB
 1AEbqcz0ztDpxDQeB6Q==
X-Proofpoint-GUID: CB6JJsSAg4A1RvTIT_czY-4UcBGyk0dK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 bulkscore=0 clxscore=1015 lowpriorityscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170069

The uart2 wakeup IRQ is level high, but RX idles high, so the IRQ would
fire continuously whenever it is enabled, waking the port as soon as it
is runtime suspended.

Trigger it on the falling edge of the start bit, like all other Qualcomm
platforms using the GENI UART wakeup IRQ.

Fixes: 3e6a70436d36 ("arm64: dts: qcom: shikra: Add QUPv3 configuration")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/shikra.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/shikra.dtsi b/arch/arm64/boot/dts/qcom/shikra.dtsi
index 96bde9296bdb..c301581faa7c 100644
--- a/arch/arm64/boot/dts/qcom/shikra.dtsi
+++ b/arch/arm64/boot/dts/qcom/shikra.dtsi
@@ -1731,7 +1731,7 @@ uart2: serial@4a88000 {
 				reg = <0x0 0x04a88000 0x0 0x4000>;
 
 				interrupts-extended = <&intc GIC_SPI 529 IRQ_TYPE_LEVEL_HIGH 0>,
-						      <&tlmm 9 IRQ_TYPE_LEVEL_HIGH>;
+						      <&tlmm 9 IRQ_TYPE_EDGE_FALLING>;
 
 				clocks = <&gcc GCC_QUPV3_WRAP0_S2_CLK>;
 				clock-names = "se";

-- 
2.47.3

