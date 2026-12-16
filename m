Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407338;
	b=4rLM0CWC2TwlHOWmA2mRiFe32NLEcsrzjG8W0z10Hsv+zh+bEYGw9CxvrOV19IqS4KPd
	 3sFJKnAa5XV3SZYzg4SAl6QYnxAJr53y19UhZJ8G3juhHmzXre2Y1ebcVwqutOun1z7Id
	 N40qdfBobD90yjPQGtEzNsnWqnfnlGbWmdtOuyT818+ATmkEAcM/SvUT+p6sWysmIcozQ
	 cinpfuGTC3NyEJciEDg55h4B8OCpBnTgsqaE2PM1CfV24NrM+a1LE68aZXi9BD/tLvb1k
	 Rc8XGudxTAbB4FcJtRnvX0pO1IrAtnYudLUYG4ej7cgraEEL6yLayqxE6n+cgTRTrDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407338;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=w+lYs3Q9ftCWH5eSG+DKyjd+7iYr3rjZ50gsagVXeVM=;
	b=nfId/78RRWPnZG2wqOJLJO1BPkt9PCxQjARY/D2Z8yujSi/LydflKSJOyr9hYB1Zwd6p
	 lD13N9n/l3v1DLEsDRAaFE6Rw1faR+wb2gZv7cJx5+nTPe5msaoHMKzILpqjZJdG6jQ68
	 xzv7gDNjYXgYYsfo9uctOMdXQWcGzJDIgFf67RHUTF3U5DRF6C/3UbSJ4r5MdCJSZKqe+
	 Hy6MzGc104gIMeg3j2GBP/IgKbzW6wG+n8ta10HhHkChBltcSHpjoJvQMpAI6HR8ufGjP
	 j2+hfkK7+Qjp+VfbBy8edNRamkqRac6F+itj9My+2P9iN1dIctlDXmpKsWVg1Hwzsyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c6visyFU;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E34CJHiF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30883606A31D
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 07:48:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30883606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c6visyFU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E34CJHiF
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1au2Q2025723
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 07:48:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=w+lYs3Q9ftCWH5eSG+DKyjd+7iYr3rjZ50g
	sagVXeVM=; b=c6visyFU2gQPxqjITK3gPreP+4ciaFstGgpdXzEWu2Xe4N6GScz
	tM4AXd1ldt8tYgyCdC95vxetCuzAHQIklbSiEuhCtBbeaWgaV+2LROs8zhBaqT+S
	XdJP0q/HDc5mMgf8bBea8RtZ2wuux2miO5n2KHkeshcUPE/Si0VLPuYU1y1BtVmh
	Gjor53ZMHwqNi5QwK+0iC5ht7U0ntUtdtwMb+2vd2dfzG+5KlwKol2aYCktK2cqs
	VCzHhs/tyZ0y1FlBrUSJVdvf+vlthflM4xp7DiQ17+rN1DT7AHIE08g/S1WVIVII
	yOAffQkWh8+dxxu+gPX/27My0cv5EDS/gFQ==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk8m4b8yr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-serial@vger.kernel.org>; Wed, 16 Dec 2026 07:48:57 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce1b4ce4493so144191a12.0
        for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 23:48:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797407337; x=1798012137; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=w+lYs3Q9ftCWH5eSG+DKyjd+7iYr3rjZ50gsagVXeVM=;
        b=E34CJHiFnwWOtcZOCBLk8Zlt8ZvltN1bR1YnPUQmhv4/wrhPpqGVQRrb9zf/lgsKv7
         VO8P5q5TcP3ELEDtoTrnI6ws+OR5A5GuuRD58Y8bUXYUerMbnPoVCwCGMbdLwuspqJUK
         ZUpr33YpOnvKFqZ5ecYVELUOeXQ6UKd+ce59TGqjaKZmboGjzlAAflhiBMABU11YadoS
         GLmXrZ1MVl87/ADneKCJojWEaP88DESdRzd34/AF5zvsHSl3p0/j3l31b4n6oKf5vdTd
         vevbbLbxouMeBSGY0h3jiBwj3bkxfNnzX+1vZWGCBLbQE3VFQF/IJl+JiMlZOe2EHfWf
         0VBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407337; x=1798012137;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w+lYs3Q9ftCWH5eSG+DKyjd+7iYr3rjZ50gsagVXeVM=;
        b=w7H8+sHTJdTLvZhgevCEy4FoHZlO0+xfS7RnNLoEPBbOmfACzjvg3+wp7N2h6hMNnJ
         1lk04KfGpouLx5DeqUlzKEXjGv+kWFLqNRGJaDy0yQ28tc4UbHV11MKDqKsCF/gMCZKc
         qFx2IpF8nI+r2CtOfaXLwu8K4kifplknuhmH90p+RextItiZZnlQ9IP48zaUO389bePB
         OMkGyYET0aY8yg8/gy+iKQOvmBm8FSZECee31E6MWn8ScFF7a3D1rbPeOJlp5UxBsrBE
         YbytI7GwpIEjb4/J6wzg0g8f57u9gxNBk2+DdYWJoaATgHQgV+/iVEtPsfdtIleTmQkk
         rxAQ==
X-Forwarded-Encrypted: i=1; AL+hErFEtZ92eR7ZAJEECOMUrbGJAVMEyNjTjYwSOWKGLBfz5nOzdHv8fU7GhiZL8UFhEgTxfGvrqv3UPqCZLJU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGudDJxBBYoxjW9rsXaPmLBZ7wR/3cdctj6dVTlSk94pjETaria
	cpVJ7kee9YQlwf5DJZtRmRN/vBR9yhPosMm+86f7WHbfnw38R+S3h42lAQVN1R89FPqQOyh/5wP
	/T2iO7eXYpBmOga3rT1U7Cpj0gsKm06LsbkiCX4aHtenahUFPoc0Jhl+enU+HazfHQ9M=
X-Gm-Gg: AZFdTZd65wEwFJVo6v5puuV4zJwf0+9Mfp/QsR1/m5LaRJB/tUKLNeW67S5e7RTBaCd
	z9HpwLgBMxV/ppPZ5+b4d2bx2Hj1mrElFWQPLORFWhV+AutQER0VBhtBLNhThXnqhWhKiuNGy0d
	LhnBmUdAeurZUX17vAcJIjZRWo/SvjRdQMJ+A7Bk4K/z69hm0YarWSdBmG1H0fSq7Ro5/YafPvz
	Jd/q2FqqkVymO5UGovRPulHgrT+/R/QxFgWyAhq/nEY7+76U/IYg7JneeAwMTjsXkB5Sna3udEg
	h/U8fGAviww/ofMz0c+wApXAnS10n0sy0PG/h3yf43amolHyioKTo8UzOWS+8r2mSfdjVExjyL7
	5Ho6DSbhtsd08OI8ZJoHIZTFAfCc/grNjfO96p+mtDzMlIkpnNQkZa0krM2Qy3hwHgvaB+WtvOc
	U4+qeqUuGIKHRsKc1GoqL9pR4/DcPtC2sqOrULJouWzVwyE+U0/afRG6ktEse/HRseq3K2sZaqR
	2USqg==
X-Received: by 2002:a17:902:d987:b0:2f0:7d6d:4a09 with SMTP id d9443c01a7336-2f51f15162cmr27084315ad.1.1797407336902;
        Tue, 15 Dec 2026 23:48:56 -0800 (PST)
X-Received: by 2002:a17:902:d987:b0:2f0:7d6d:4a09 with SMTP id d9443c01a7336-2f51f15162cmr27084085ad.1.1797407336340;
        Tue, 15 Dec 2026 23:48:56 -0800 (PST)
Received: from hu-ninanaik-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9adbdsm38129415ad.49.2026.12.15.23.48.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:48:56 -0800 (PST)
From: Ninad Naik <ninad.naik@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-serial@vger.kernel.org, devicetree@vger.kernel.org,
        Yadu M G <yadu.mg@oss.qualcomm.com>
Subject: [PATCH] dt-bindings: serial: Add compatible for Qualcomm SA7255P SoC
Date: Wed, 16 Dec 2026 13:18:48 +0530
Message-Id: <bc885a8fb12af6c337159f68e8e1e4d22e8774b9.1797397676.git.ninad.naik@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMCBTYWx0ZWRfX6ZiaEMU9pE40
 nt0ncVh3eL3KLi0AHGUn+V3Bnxlh5zUSq7DD3jxdUNbr4BvUEli5vFBkEm3ms4NNzsh1QfIbuKx
 zQjMmMC2fTc27r9RxIunVxwMhP17UD8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMCBTYWx0ZWRfX0W3J8DN3rXMZ
 FXTwNOWPaPCoiQtt675W7fOFcDy9/n2xwBmKjEBNTWekZRpNJY9a0U9+SFHOlv1PS0Q0+lhLsy2
 FtIXmtsww0ph8TFO/lP+Jv+xR5CJyzfx+kYq7SVGW7oFbyds1H+714jfzSqUHhWC8T/WLyGLk5q
 xbzb4PJJ0Lurb2GiBiOffIH0/IG0pcZ83hpZiYi/qwILXC6pHedOO/N5qviNDojEXXkNhynAPPo
 rvguAgAl9LDhcPXCF3Mo+BuKdZt5c+qOjJ+1hgkndZ/+3Y2li+ltEFPTu6dpzJtaGX5dVjNGZ/y
 PO/Xyq1V29Hfa4a2HNR8SuzjFp2nn5TJcBolrZnKFzBazPGUPRFMgNnffgirmagXs9+4Spoo9tg
 O3uLd2QuYO90QwF5cFl6T8pyrWVcevHf9XZOnrzZPIe+nGQ5Re45LYh6lJiRIFZXX9m5+iPfQ15
 QdtjPK4ZwPBs8iPd+OQ==
X-Proofpoint-ORIG-GUID: RGsaJCeiUdN_l2U58BSKDntUQtTz48YN
X-Authority-Analysis: v=2.4 cv=Cukq4X4D c=1 sm=1 tr=0 ts=6b224269 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=QnjJ4k82wJKekNlt-_UA:9 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-GUID: RGsaJCeiUdN_l2U58BSKDntUQtTz48YN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160030

From: Yadu M G <yadu.mg@oss.qualcomm.com>

Document QUP GENI UART controller on Qualcomm SA7255P SoC which is
compatible with SA8255P controller.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
Signed-off-by: Ninad Naik <ninad.naik@oss.qualcomm.com>
---
SA7255P is the GearVM variant of the Qualcomm Monaco automotive SoC,
where firmware manages the platform resources over SCMI.

The SA7255P device tree using this compatible is posted separately:
https://lore.kernel.org/r/20261216-monaco-gearvm-dts-v1-0-39a5230075c0@oss.qualcomm.com
---
 .../devicetree/bindings/serial/qcom,sa8255p-geni-uart.yaml      | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/serial/qcom,sa8255p-geni-uart.yaml b/Documentation/devicetree/bindings/serial/qcom,sa8255p-geni-uart.yaml
index cbad726163e3..e00f89c333d6 100644
--- a/Documentation/devicetree/bindings/serial/qcom,sa8255p-geni-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/qcom,sa8255p-geni-uart.yaml
@@ -20,11 +20,13 @@ properties:
           - qcom,sa8255p-geni-debug-uart
       - items:
           - enum:
+              - qcom,sa7255p-geni-uart
               - qcom,sa8787p-geni-uart
               - qcom,sa8797p-geni-uart
           - const: qcom,sa8255p-geni-uart
       - items:
           - enum:
+              - qcom,sa7255p-geni-debug-uart
               - qcom,sa8787p-geni-debug-uart
               - qcom,sa8797p-geni-debug-uart
           - const: qcom,sa8255p-geni-debug-uart

base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
-- 
2.34.1

