Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528656;
	b=UF3gy0og6y9Xz9nE8Wy19KCz7uNhwAXIu3jtmTegLUuxFnkEdv5LbniuvbiZ76EG7u4A
	 jEDPQwDJiGzqdY35o3DYGHlE5r0U55q58u+0uTZHsgeNxjcHSHE7+SnIeAmCz8fzsOXOu
	 v4v5wlF6F5jRo9xoV0T/j9c2ya4CWe1gVCjEk8tq+AkRkDWnl7O2EbVx8EOkHyfNTilsJ
	 cF4xffp/OeXQDF9SLqqWaL2PxLtWZ4drDsCk3T47FbylAzaacZ9JUbWyufa37mkFA6eLC
	 2icMPmvW2Gh06cgDH+UvAn1pbGdk2Y5TIr/oANNTRABGTuXoqK213+jXmikT6Qkk0+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528656;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=isTMXFYNZIZmdZ+MxH1Y5biuVOh0mB70/qTorludt6o=;
	b=qCUDgKHKog/7zh5SNC5goiOMx+S4oWDUlxpqxq15etT0bven3pjXreuehrkNdkmSrAtr
	 LQQUUlhAaW82Q5ZZl9su01PD1H8MjLLGgSs4Ii/o95ftjcHPTBDmYBlgatZFmE0bIArmB
	 QwEhmJ3x2DkX0D0rWbJtLgKRb+ecKcefgSXMp1Tf33fP37LfzySISmX06zxpiY+G7udml
	 7ZtNK/XMa1JTrXq9QZ3JwSdN7vlje0rnTq5M9iIAHszHge7Fj8y5jMYGKHyKgpO+O41ba
	 CMysidull/pWY8t2vvOvXsPk/+t5Oru/4Tdo+pV9y37Gh0yMJ1KC9LC856AOWVYWA+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Sb097LAR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DNkmYWqZ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57D79606A696
	for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 17:30:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57D79606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Sb097LAR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DNkmYWqZ
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8Rgg3696508
	for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 17:30:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	isTMXFYNZIZmdZ+MxH1Y5biuVOh0mB70/qTorludt6o=; b=Sb097LARdUuF2oqN
	Mu4DECd63sesNRVtZMDcwRoJ3KTW5VAtSlwHQHBi42JsYY0zo3GJeB1R/Pl+zdhN
	7nYdVxkxRKTC5Xrl1cYpy4hrPugSKrN3Lc0d5EJl3wm6fBXsHmVo2P49bXB81aTE
	gnZr7ZB8Xhlwza7+Y/r0jg6RwHAjcKYq3iYDvElSomgnUqIXHjufit+i7u9OcUEg
	YZClYbQyXIXy0NlZ0B2RXzq3TWZOVovSG+OECWeD/rOaxjihCw1+xM+flUBxzdjy
	v67OZqZdfGEEXS2czqXCmuOkcGHeTpCrPlzETfxQWGGPYDU6+5JR4vliGCwnOwP8
	Zxd/lA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmhjwrt7a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 17:30:52 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94e09c4d687so172794785a.0
        for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 09:30:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797528652; x=1798133452; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=isTMXFYNZIZmdZ+MxH1Y5biuVOh0mB70/qTorludt6o=;
        b=DNkmYWqZkgIAx5pRWIeY30DqRrurtlUrZ+xyXfd3DzUHEhP6ZH5M2gta7R7zFGi+gN
         HXtV3ygk5q/oK7BFF+Mj28sokh9bE7XCv2K+A+Lch9WbFCQMclDocNNWZQnwrtts697K
         YKbaGWuS/ToZZlWm96OXcdY0uUsLij1vbX4d2vMqwGsC+Jce/rDGRTT5lo+ZRGmvZqYe
         3C6+r3g2G60uk24RC8Tulo3NejkXhFT5QUizbNaKQ7C9Ymsn7Ql2YByY696aJLhSrdrf
         Q0iroPSnPJBS/9mnF0n/0uf8HTUad1Qw/cY/ULGApnJhSNLO3plFwlBzKJsN8ZvM1bNx
         eiLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528652; x=1798133452;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=isTMXFYNZIZmdZ+MxH1Y5biuVOh0mB70/qTorludt6o=;
        b=q9QhA9TkBX9vBbp9fYvKs0wPW6WB1Lk2it5T6sJTfLmyKFmXy2QCwdT3SwnOoQJfXh
         Y7G67Dwik1zYVyXHT2NOvPbXbuCSWA3NSv0QkTFCOV/3wY5he6gs/WqCKA3Uo2yXtjeC
         ay1447UN4dWtslQ6I5Hc6xY78y9+VSsp03jxaL2f6HTRc2ErSgW3a0SlhMWptErB2JvT
         /kCLTIEOewtaa9qqtPWITIRUAUv8yxResLTfB0md7zk7Qlo7ZtcEbsIpEAvrjs0xboX4
         x0qlOfllAsjM7fABWYArLwSB8/n67xa7AX0WZyeaEDXCIIVkUXjEibfW13W/YErv9/h2
         0K4w==
X-Forwarded-Encrypted: i=1; AL+hErHZ6vgl4jFsJ/yZqKq7I9N7eYjtqfWYUzZgPpALZE2XpOs4LzLsn2dXL+p4YHJ2rWEONl8v6XUBNH6tDlo=@vger.kernel.org
X-Gm-Message-State: AB4q+uG31Fqwb1QXW1rdTW5R3us/QNBs9yvjyF0MuPSb9TK0BlCfkAqp
	CiKstmmw7wdM2ANPrtRtYeQMFpdMlgDmfaIUZ9xJqBfoGMdKt0G6EKyoE5QjYiv+7K2fIgsOyqi
	5pKb9ETPcBkvnONCCabwA5JIxSqqAT+LcP3X5CV7PzGjBrVBNBfFSmiuYo222xzbJCIo=
X-Gm-Gg: AZFdTZfleYwiHAYPmohMkji2Iuz0AQpOItACLkSQ+xPM44hxxMSq3J5/AHxj48siqFd
	oEcJFa+40nlEghrhzkobeeCL2nHURHCgbm7O/LalmJEIAbw6lUSA4sAV4vrbBn0v8XrpFGKjK9Y
	8Pk/6JvTy5dJ6RhspDfa4wpQsw2pNBfKtMQUaemV3Z0s87LVLjO2ji+SRTwUrVtjwijORy11yPK
	YeUUzNaSTnlDfk9hthLOtcFs7cZCpdADQXGtOd0tI+gazaRqr6rodWsFh84noDVKTIUa0Dx/lg+
	Dk/DAk/ZOBm2nGJNEePJIz0nZW2eFqhGZAkWxZ6FEC+4upoX+5Lkb6sSsWsH5vfLzhc8+/Yy49h
	v0vzJSDebMYVj4tLqwytCK9ONY5UozMMCUSxrf8mypWaYMFR6jvjRKFd9spnK3qCxdw3D3Faqrk
	InTWJWx14FFr3ATkdNCGdnpzc0iEomqH6lKAtfm1dbXYkwaHTgcb7TGDFPZ3TAe+kVIQDjGwV8
X-Received: by 2002:a05:620a:f04:b0:94b:735:c04d with SMTP id af79cd13be357-94f123dde28mr397719585a.56.1797528651445;
        Thu, 17 Dec 2026 09:30:51 -0800 (PST)
X-Received: by 2002:a05:620a:f04:b0:94b:735:c04d with SMTP id af79cd13be357-94f123dde28mr397712285a.56.1797528650807;
        Thu, 17 Dec 2026 09:30:50 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bc247a5a84sm2717321fa.7.2026.12.17.09.30.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:30:49 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 19:30:12 +0200
Subject: [PATCH v3 3/4] arm64: dts: qcom: shikra: Add the uart2 sleep state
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
Message-Id: <20261217-rb2-bt-fix-v3-3-e7cffd2cbdb8@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2054;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=IM/ZrGrZe4Qc9STs0G+9XHjNyE2o5KaxNO0BNiLrscg=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJBw+TyeqWA9QqXrKdm7sEodg60h4GDHyb2nse
 268wz0WoeCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayQcPgAKCRCLPIo+Aiko
 1YFSB/9fvf1iX7snwtbErFyXa8zjMu9UT8VSD18wH5/8YHQENcKSoAcPnAirIj6ssSNGSSuhpAd
 AYDdisn2LMiox86bHRdS4nY3S19Ma82qQUVIDPVrw1PPtDk0l7udG1wJqAF4Kj4GxJKzgMsqXJ6
 2ufGEsPGa6ZwWq72XVWX29zsCDkeA+OutQcIesm0CdS/+FzpYSMvQ2KqAsu28/YHgYQejGaESI0
 LHYTXY6tW2t+KnIhHEAYpsmVRQ0+u8Y7ugLe7sTg9W3oaC61uBWW02Jei6f6qLwql8gZPp/VpOU
 ZSapjn1CKCuhSLLpbjdceh3gEIOsCC4f8uCe/7hWQ1sQAwGM
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2OSBTYWx0ZWRfXwOKrYn7S7XoZ
 2qlzUbhIIQ/B0gLs+ItI3O2oFjHM/EI5KYT+cokZgXelPV686L/q3oxLPqlEtTDADqZJEMx7MGk
 dGnwn0jjDxPl6MrjZFboWPGstR+yfXE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2OSBTYWx0ZWRfX4h24AroNDzQz
 UcBHHk4FFOB2DL2rLpvuhTF/uDc886peKaR7JM/OBWVfry8HgNPKC5h6ZvLVNr5HKjzXYjf9SYJ
 e0S3PcHJFtX08aLWd7G1XuHGiyAorSNSYnFzppiLpIVJ6srailOYS0WfepJ4Hm7kI9UfM3Ouke0
 xn6iZYx5eZybWaaAOxYDeCua+moS9NAIXYyAbz3arZG3ox5+ipqVt5Kr+B6+3aLmvWkxhCqW/r8
 VxkQVawp16bBB8IuOH4UDvCQqVW6Djli0Ffv86hFbIYtOz4juKxxSdwlqne+S2M2TKumbzmDnNH
 5iEofYF/VsmTPu+VjrN3mGFWDeekO6e5scNTrRvvW+xEgOw4yZDmoAnxf89texuwtBhiDXLYkYM
 y14sJOS6eQ99bblIinZXgI3PKqGXTJ2dAsEH1ABxs7ae1y7l939LO+bBGsSZl0dB5XVHO0d0Gp2
 w+YsA/oVtiZV0qHZTQA==
X-Authority-Analysis: v=2.4 cv=JeQpPkKV c=1 sm=1 tr=0 ts=6b241c4c cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=gW_0erXYIfWoxU0kQ88A:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: wNlPQlXLc8ATnqUwGRVF3ba7xPVzNLQ0
X-Proofpoint-ORIG-GUID: wNlPQlXLc8ATnqUwGRVF3ba7xPVzNLQ0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 clxscore=1015 spamscore=0 phishscore=0 malwarescore=0 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170069

uart2 has a wakeup IRQ on its RX pin, but no sleep pinctrl state.
Requesting the wakeup IRQ muxes RX to GPIO behind pinctrl's back, so once
the port is enabled it would stop receiving, as happened on RB2. The GENI
driver now skips the wakeup IRQ in this case instead.

Add a sleep state with all the UART pins muxed to GPIO, matching the
Agatti and SM6115 boards, so that the GENI driver can switch RX between
the UART and the wakeup IRQ.

Fixes: 3e6a70436d36 ("arm64: dts: qcom: shikra: Add QUPv3 configuration")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/shikra.dtsi | 33 ++++++++++++++++++++++++++++++++-
 1 file changed, 32 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/shikra.dtsi b/arch/arm64/boot/dts/qcom/shikra.dtsi
index 6860db175698..96bde9296bdb 100644
--- a/arch/arm64/boot/dts/qcom/shikra.dtsi
+++ b/arch/arm64/boot/dts/qcom/shikra.dtsi
@@ -761,6 +761,36 @@ qup_uart2_cts_rts: qup-uart2-cts-rts-state {
 				bias-pull-down;
 			};
 
+			qup_uart2_sleep: qup-uart2-sleep-state {
+				cts-pins {
+					pins = "gpio6";
+					function = "gpio";
+					drive-strength = <2>;
+					bias-bus-hold;
+				};
+
+				rts-pins {
+					pins = "gpio7";
+					function = "gpio";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+
+				tx-pins {
+					pins = "gpio8";
+					function = "gpio";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+
+				rx-pins {
+					pins = "gpio9";
+					function = "gpio";
+					drive-strength = <2>;
+					bias-pull-up;
+				};
+			};
+
 			qup_uart3_default: qup-uart3-default-state {
 				pins = "gpio10", "gpio11";
 				function = "qup0_se3_23";
@@ -1714,7 +1744,8 @@ &clk_virt SLAVE_QUP_CORE_0 RPM_ALWAYS_TAG>,
 						     "qup-config";
 
 				pinctrl-0 = <&qup_uart2_default>, <&qup_uart2_cts_rts>;
-				pinctrl-names = "default";
+				pinctrl-1 = <&qup_uart2_sleep>;
+				pinctrl-names = "default", "sleep";
 
 				status = "disabled";
 			};

-- 
2.47.3

