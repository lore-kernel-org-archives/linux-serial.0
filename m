Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528654;
	b=f+0wZVTOb1udnUXpomkBiSQR9mUGFlL54FZO/AcwWb6X+YOCBnqeFWx2J4KEtJLsRccr
	 8W+irz2sP4Eem5kiz9uZR+6rqO++8xsv+YvpG4+ic4LygbbgrJWBvnZ5CBcABYnU55gx3
	 BvU8KqUyZrinkgkDJrKOTH7WylrOAMKgSyAU2mdAxSaY0UIRF/QU+xXuoIIC1LcLc0fl0
	 db92fUVurkEk9Wfs0OA6XD2PBdLJyzAsTe64Q9PEr0AN8aXRt+Vi7gk2k8XpNznOqPizH
	 W84mTyTqFgHf50SvxyRN5G2ZRkaiGl5tLtj8CGJr2sWgaZ65fXXpv3sdl6F/ilqvkBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528654;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=UHf31dDNOi8JLABB5L+6bDFCKqWoF6LYJFc9g/j//3g=;
	b=YmpIJL3afIsjVmjAthLbzJbtu7dj8jUeX7r+BIkILXADOnkHl0KgQueCXNNdSrz6ZqJj
	 HoLbt9gRFWlsIQjJHOPqZcaFYVxCwQZQ/1HYWTvC4jog+dFuzsjcu/kAu+6KWI2n66hQH
	 oQWYO9L364c7tkseJ3RpSdp7OD/gj4RKIkYL28NW24jdoxoEznIGoxqJKv0fFFVFjYC3Z
	 WD8AKPC6xlzlc8KMgl50GtvyrxkcaVa/3krsQ3xJBux7/BX4YKeKW+sOiLpAEDnE8r8Qo
	 y0pS9Iievkv2UyqnEdPfH02B+B81IAUzy1P5DIHA0pYy87Fvl6ocypC9f5xp2JRZX4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hlE5I7cG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="JElRP/0f";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F3A8606A693
	for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 17:30:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F3A8606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hlE5I7cG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JElRP/0f
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8ZZj1801384
	for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 17:30:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UHf31dDNOi8JLABB5L+6bDFCKqWoF6LYJFc9g/j//3g=; b=hlE5I7cG/bHJGD3l
	YwWoljg18oN9ryntFE4SYpWjPlB+WFA2JAGdNsRc2i92s+a1kSSB+Y2LHsob9/Kq
	V68uO6uii9KsT9IvF9kkRSymRI8s6iPTHBJR2n73AmY9gJ5jfUM5YG6rHBr6G31U
	w7ZjtkzbpWYevZvNMTvO6QUOzEjWinlWQhTE5e3iXpLZZ/T9KyQOpf+sEW11hnJK
	HxLjtGNZAnkIHZPKsz9RWn9Ssew8S00FFs5IMNLrakPkpsgO4HsKKuzV4HrFORQD
	fLvK+aI+P665VADkyXlsXxN8YVkMi2Pa4jSOwzi2TzeMVSnpckbGFIEYmkPbQRcA
	SQBwiA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90rk60-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 17:30:49 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f32050e72so271494485a.1
        for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 09:30:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797528648; x=1798133448; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UHf31dDNOi8JLABB5L+6bDFCKqWoF6LYJFc9g/j//3g=;
        b=JElRP/0f8qy5dOjGT8foIseEVvtZcxWimE+lIpx6FSWOqqQoxufEJozvKtzVfsBcTZ
         wdKt3oZ1GT7Utmmw7C1RkvtUC0y4tDIGIiXfYn6wdj6aEU+KDry8ssnMip5PCaxPbel8
         5btEr71z7Y0yJGwq2LAg+A/04suIlqfxlU3Okiw5fz3+cN30356lGkxpb9UqOLPYaBkd
         Vzarxg6CyG9sDniIaZFtT9eo/PSA2DUU1uV21MQPAwsLmTOFBhdKZ7YhK9Hj7XlACl7a
         nyeU70xLUJE9/PEjwW3B8DCUXATvMIgrifA9Cxv1vw3s9mHUmeInjVx26EFvQ7D1dGvd
         MpFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528648; x=1798133448;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UHf31dDNOi8JLABB5L+6bDFCKqWoF6LYJFc9g/j//3g=;
        b=yFS73BSfrPgW12OB6m6t2Ip4IMKN2ltqvG6tFQOjxLlYvlSO8KobWvAKUSEKBfZdcz
         2Hy+tuTf546L5ZZqtocO5gaFLdJXjC8AJzmBI9uKcWjYc2vJAmG7Tx3uFzLFc8YIcG6F
         nsFeYiiru04pwKfKT2EcsXADyzygMyYCLxxIBipVrTkJDv1WS7lRe0IYvtcTphyYrRBS
         0ksLyLX3wdOb3kL83W4BlZhdJ+fLDokvqzcvv15KYu2bLbeq2SS0id9m4HdokuoLCMT7
         ym21T+hqdHmoMfUzQVAUcAIGh9w45NN6R2+WZwdlkOCknFB4ZqIeg9+XpuoWn3bTG3SR
         G+VA==
X-Forwarded-Encrypted: i=1; AL+hErHT99xwrIcpuubUAWxZljJSyoGTIWkyEZr9fy7fm01pW0vNo1ru9CwIidT0jvt6epyksOYFtKl2UWveN48=@vger.kernel.org
X-Gm-Message-State: AB4q+uGway3hdViibwCPVH+v+NCcze1CA66+AXPgN1ZUeZ7yZDYY67G9
	vdBvnNyBCi0/kodnej+W9BTSzAAflnbBBFkk+246czDhUizrc/VfNcxdnjX9QkO239l/u6y5AVQ
	hgaYyxH7mL2ibTzuxwb4CHK0PxgkdhPd9NX+oBHMc9BVLl9LMt3ExwdiHqpMWcbEJ+gM=
X-Gm-Gg: AZFdTZe4vqX5k8ogHDpPUJAD36WKpqy4QwhRcQnFt/6Th63VK+PTKSAHANLc3f0nrft
	/ogBCS8ZO0tTreEffVw5pcRAZQww0WiyFHteiQj7BFdQMC/A37gYC3TvSmpG5zCUJtkEK27MS9b
	9aOc+b1byjwSaT1d16VlAU9peRgZL9uqBhyRTuzBp+qbgJ47F3RfSI9+1pg3o31Y7JX2finGIn4
	gv3ZAYaNcM0UCW/B1oB3O43sNE0tHjWT8qRzya9Qb7FsxHli9FhdtXe5i214zHpXwBNya0UtoGu
	V3d0nU4Sb0BMj+qRiz5tm+7cZhbRTQq1WSm473uPjJ+OUqbFVU+gkGlQh70RrBiR/hq1oE7K+Ng
	izWc58iJa1k2pF1DDy7EhmWe/HSr1dd1z02+cHPD4P5mceWKbO/XJRriMG/6f4FORk1ItYFULUb
	UnlOpPh5/r/bue8MwRH74BO23iGMnhneynR02omOt/sToGhtXXG5zSMir0+GmJTPFXf0LIx2gs
X-Received: by 2002:a05:620a:4005:b0:93e:c12c:fbc6 with SMTP id af79cd13be357-94f14208d75mr432368585a.83.1797528648140;
        Thu, 17 Dec 2026 09:30:48 -0800 (PST)
X-Received: by 2002:a05:620a:4005:b0:93e:c12c:fbc6 with SMTP id af79cd13be357-94f14208d75mr432359885a.83.1797528647540;
        Thu, 17 Dec 2026 09:30:47 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bc247a5a84sm2717321fa.7.2026.12.17.09.30.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:30:46 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 19:30:10 +0200
Subject: [PATCH v3 1/4] serial: qcom-geni: Select the sleep state before
 requesting the wakeup IRQ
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
Message-Id: <20261217-rb2-bt-fix-v3-1-e7cffd2cbdb8@oss.qualcomm.com>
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
        devicetree@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2560;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=+kEZ4XOXWbtXGm8SaBjLmpjuusVrsczZlttc6wMxPt4=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJBw9QV9R2JzVwnMfHfEsl8JYnsykSMYso4spA
 aVKF8984h6JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayQcPQAKCRCLPIo+Aiko
 1WxTB/oDjFJiBx1U+ZMncwfD7xnBajsazxKa/MCXF0RAhRF8Bog/c8OYUp7ynhlmGn67YYFozMg
 FX1riSxcysmYGrbr3kj/Gd0kGFz0luyn2avZ2NCzGWqBymxTtLDMvWAIKRPcVrpU2Y0v3LqUjMo
 /vlIPYPavdueK1KuYrqoT5ZLQq3wbKVwNrdkZPAp7AXG++AvjyGYIoUGucKFwhASUhvwCNGaG8y
 /AecQqk+fVFjPC21dC/pkM3pQoTgYIKevLNYLvd9IJBM+oeHE1U2Gqg2G/LppElKMLpiiA/3wD+
 iA4Lf/qXOHVJ0laMlBMJHLGGkBirje5ZV1frtS/rTdwgvmj2
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: XmnCsIvmXC7s5TjxYdG7nxxvftC8c7F2
X-Proofpoint-GUID: XmnCsIvmXC7s5TjxYdG7nxxvftC8c7F2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2OSBTYWx0ZWRfX2Z6j3dczvTjJ
 6ntzlevfYdO6ySiYk459UqeHgS4b1iNzFy3MqcWMvCTAyEP839MMlJhZQbdXx9HbO4hXiwckK3V
 4Cbm7J2YfnONK6M2LnWHQ5pOYwXlC15vv9cIRuinL1q57hNMK2FIP6hXl6ecydOBrCy9fHTRorV
 SqGLIr04IoKM8fyVl4A9MGA2SI73TH30kkcgQ3Ms15jzrIeekrtOCc0aGxm9vqyP3EQwhnJ9Uf5
 OIrikgHzRCcfd0qoPsU6W1g0QPy/PyLjRjiqJgUJiE45MmEtjvYAEIBX1JTZ5mMOnI3rzODi9h/
 YA4HtLAR495AfJ2j9mWEsgGhsL9cFNifvhp38hojpKyCHenwv0P+jAP4sClX2fxJ6stPqS/hjio
 9NIFR3K4kh4kmdC0O/LAEXA6c09neThUtHLEPf44si0kD98DJHwb4b8fexyWmVdePAg0PMVAMWH
 RGssjBiunzhyAiy+9iw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2OSBTYWx0ZWRfX8DOE4Q82lstE
 5eXQwNGnkkWU/yZDB7PqzIM2jQRL4rE9DZvNLP9kO1LO+POkgooVIAgPOq5qEvwmbC+c7667cO+
 373e69lFl+Zb7smPZW/DMCQdrJJ9SBA=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b241c49 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=jbOtsAFOC8SzzrdQwKIA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170069

Bluetooth fails to initialize during boot on the Qualcomm RB2 platform:

  Bluetooth: hci0: command 0xfc00 tx timeout
  Bluetooth: hci0: Reading QCA version information failed (-110)

Qualcomm RB1 and RB3 Gen2 are affected too, but recover on the first retry.

Requesting the wakeup IRQ muxes the RX pin to GPIO, but pinctrl still
considers the default state to be selected. Selecting it again on runtime
resume is a no-op, so the UART doesn't receive anything until the port
goes through a runtime suspend.

Commit fb47423dc7bf ("serial: qcom_geni: Fix BT failure regression on RB2
platform") depended on uart_add_one_port() suspending the port before
registering the serdev device. This is no longer the case, as probe now
holds a runtime PM reference across that call.

Select the sleep state, which has RX muxed to GPIO, before requesting the
IRQ. The following runtime resume then switches the pins to the default
state.

Without a sleep state this would silently change nothing, so don't use the
wakeup IRQ on such platforms, warning about it instead.

Fixes: aee1f94dab13 ("serial: qcom-geni: remove .pm callback, use runtime PM in startup/shutdown")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/tty/serial/qcom_geni_serial.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/tty/serial/qcom_geni_serial.c b/drivers/tty/serial/qcom_geni_serial.c
index 123d1395c7ce..6b476b0471e3 100644
--- a/drivers/tty/serial/qcom_geni_serial.c
+++ b/drivers/tty/serial/qcom_geni_serial.c
@@ -20,6 +20,7 @@
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/panic_notifier.h>
+#include <linux/pinctrl/consumer.h>
 #include <linux/pm_opp.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
@@ -1994,7 +1995,19 @@ static int qcom_geni_serial_probe(struct platform_device *pdev)
 	if (ret)
 		goto error;
 
+	if (port->wakeup_irq > 0 &&
+	    of_property_match_string(pdev->dev.of_node, "pinctrl-names",
+				     PINCTRL_STATE_SLEEP) < 0) {
+		dev_warn(&pdev->dev, "no sleep pinctrl state, not using the wakeup IRQ\n");
+		port->wakeup_irq = 0;
+	}
+
 	if (port->wakeup_irq > 0) {
+		/* The wakeup IRQ requires RX to be muxed to GPIO */
+		ret = pinctrl_pm_select_sleep_state(&pdev->dev);
+		if (ret)
+			goto error;
+
 		device_init_wakeup(&pdev->dev, true);
 		ret = dev_pm_set_dedicated_wake_irq(&pdev->dev,
 						port->wakeup_irq);

-- 
2.47.3

