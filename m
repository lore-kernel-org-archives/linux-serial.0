Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797126752;
	b=phCaSo2bNZ2/hun8dPp2WnEFbV5TpSE9W1I7gxDw3BscFMlR3vW9rRxTy2q9pmKJj7xG
	 VAZJ99kKpBo0fMy4Yt64QXIiRLxQSZkmKxCE5Jx+WpaaxhT1yxr8wjyROPd5tkASRxukL
	 soZfhzE1OGptFLoPy6xtvrvvmVBlvDztgkdEOc8MP0Pgirq58jr+CDfsvTIl/8Myy4yDd
	 CWegW6inY9o9IQzvBul543iRrX+47q7bB8UNbJqugyAxb6h+epeBxBS7VXWo+sMC12Pvv
	 7rwCLmUsLkk6AegaWncQmJYpknG6cDN1cXVJqnEW36mEz9p3ZnwdB88tCyvyTtvIbRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797126752;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TVRgRZv1SkgYBRmdKiipRFNpeczgCdGVj3KDr2B/0qY=;
	b=Bkd97sdNmma4GUpgujeFnIGvVqtjVqGMRVvSu4R5607mh2IaLSShchO3Utfr0bUw3PMY
	 RQcHb8cEHPZRPUrg95fudNEsOAVckbiinpept/Ywpu93fvdKRQZEQDqbMkdZBZ2Pt1bNn
	 Mq95RVZ7tHk3W9aGJvkwci/7DDDS5liRYn6/Rlrs5yEEFRz3iaEtFX57lh9ucXZch5KH7
	 MWBxvQJ+PS0d8xkx674AXh+2rN9XyJLfJq8sTgCZbuh6+jiGWP9AZI7tYk7J1IotlmgZL
	 2qcd/b/TFCIzOs1X/bJ48Ojojth2p7oVTY5vRhSYml0Z/61NtSGk2+qfcXdMrOSy0qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qz6CwIOI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fLszBnUP;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B5B0606A682
	for <linux-serial@vger.kernel.org>; Sun, 13 Dec 2026 01:52:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B5B0606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qz6CwIOI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fLszBnUP
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaqqE2191416
	for <linux-serial@vger.kernel.org>; Sun, 13 Dec 2026 01:52:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TVRgRZv1SkgYBRmdKiipRFNpeczgCdGVj3KDr2B/0qY=; b=Qz6CwIOI+1J7C3WJ
	o27hxpAXDQ1B/YBBoSsSHof2gXbgRdIdytjbSPvbeIKJh+qr5RW1ea5LsRG+OilQ
	+Dg5j5Pup2wr/YcAyYu31i+izSg7G1qeQz7/16wJk23SbuD9c2A13emuPh/YaunV
	xUh4cbiplaLetZ+/Od3WT28uW5ks7+wUqGpS8ZQpr9E6zd6EZeZ7AvCyWnxoV/Z0
	fe1ldvcDYU0IA6bu8S1XFY1wUI+HlENnsoFpM2s+zYPSbisshftetXfw487WMq26
	k5AwK6YhWw4yCsE0wJGuUP1n50exeBI49wPD1oi2y0hOqwHkbv6GC+g6rEYCyNIZ
	EB4jdw==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyjq1tg8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-serial@vger.kernel.org>; Sun, 13 Dec 2026 01:52:31 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-9210ad74fdeso40732886d6.0
        for <linux-serial@vger.kernel.org>; Sat, 12 Dec 2026 17:52:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797126750; x=1797731550; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TVRgRZv1SkgYBRmdKiipRFNpeczgCdGVj3KDr2B/0qY=;
        b=fLszBnUPVD8dI4GiLcj/xoi1pGdnjMmQKr8G+xWa/C0qpjRWr2TNJ1WrLN9QqvORKD
         uj162xzvD0k39vdT5kyQ3zeH3OVkhu1G1+kwyYvZBLuhERdKeO4jreWrKBCw4PBAQu3I
         Kwjn0ULzPiD/eZKI4bajZGAQ/pYnUUBPG8dmcg5yzJY3El2IdDs8cFu2JPDBO6NFdIOU
         wP8yohTQv4qhBL8AGdM0BWk3hdQJVC1387r2a3ijwRhzb9cKfnIQO4ofilXZqdYxDHq9
         cLC3SUguTs/K0HqfAYYTsyJ5r7yEZs3hrlNldrDlghnl4eydvyP8vejNGIeb16WqAdna
         pFjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797126750; x=1797731550;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TVRgRZv1SkgYBRmdKiipRFNpeczgCdGVj3KDr2B/0qY=;
        b=NBQY4pk1X/5d9KqjeiMHFyht3AaQqpvD1HSFsqSrdoKzbyJiVxqRf6+rmRTw+Sk3bX
         uVpvpXND/9T41QzipdfHkJ2OAxDcjjNLkDfLGDN3eAkt67pzDhsCB88MIqkYzOnB0Oly
         z+Z1W56oR2geZ18INaH508kxadQyjdyI8eluJHppN9P2FDuIrkPewvkZqVeD25tNPfLX
         3nyQvuSkXPEFxg65jhjI3oF+kCyvX4aowyB8Mcs0A8F579TwAk1mFGJeshOlpWcP5sSc
         dR7HePA+g0+Hk193xqLDwPKqMwz8cvTg9mZvlZvi6sBEr3ibWZszPsSv97ZtwbiGpzfP
         2Kkg==
X-Forwarded-Encrypted: i=1; AL+hErGCuJOLo/nx3nPA3/E4H0uZRKAKsgeuTbl6T+s/s/VtpfqGJL+3ijAzYOcgLE2deNDTKkGj1ajAzyqfYys=@vger.kernel.org
X-Gm-Message-State: APuU4Z9snInfNu+RJyw/5+5FXwwnKx2MCVLB3A2RbQUesozySOcxjrcW
	4ukUbX3HJ57wTXfLMvklxEdtt0DkJ7QKARnLT3MpCLE/EWjFUDE5n4ZpjyWtj7Xt2BiE+tm71m4
	3BGKjL6a6klJ+bl6kVWlrtWVrfV37o/ANuFUe/ZdEMJeGWiHj+CnlccEKAw5K8UomETU=
X-Gm-Gg: AZFdTZcL4kEsYK/3MIhJFaHStoauA1GdruU4AFeWPYCsJw1cEJz22fuOZZF2+cPOyLr
	WhZl358ED3wtani/3Na1GnhUdVoMV/NTeBOP+FExIPClrlrwk5OVUqbihQqtEjDdr3AGZGibWv/
	n2fWDKeTVacKJuOU3qkQasCx5z4wmrHSYH+4NbEs7JD6yUmINakDdhiZZeBoZ0wkgn8XmIbjcAC
	LuX2vdoEomRxRJQjZWPzZDiv/7AZxAZz1eFUOjWqcrznRXmdx3OjlWwgpSJ59fqacZcQCioQe6T
	PDTQ70Fa5ppC/bHkVRKCU/kkd1yXyKeDyZyuU7zqTQlj630Qj7I6MATBOYHXvCkQP/FCctFxYGj
	QIbT7N+1jopPBzFJVHevJCFRYPgceQcaRUCcwfXGjYwF0jBKymylpakT1GWop4EcIY/pUcpp3/O
	ktzrc1uBeRNLlxSFbQohtopyzfn4tRP2zs7jGr2bIGkCpB9X3CIeBhVcTfuqA8bA==
X-Received: by 2002:ac8:5dd0:0:b0:536:5ee8:cca9 with SMTP id d75a77b69052e-55eab583700mr45101661cf.12.1797126750171;
        Sat, 12 Dec 2026 17:52:30 -0800 (PST)
X-Received: by 2002:ac8:5dd0:0:b0:536:5ee8:cca9 with SMTP id d75a77b69052e-55eab583700mr45101481cf.12.1797126749676;
        Sat, 12 Dec 2026 17:52:29 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afd0e58sm400085e87.51.2026.12.12.17.52.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:52:28 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 03:51:37 +0200
Subject: [PATCH 1/2] serial: qcom-geni: Select the sleep state before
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
Message-Id: <20261213-rb2-bt-fix-v1-1-2921cff85262@oss.qualcomm.com>
References: <20261213-rb2-bt-fix-v1-0-2921cff85262@oss.qualcomm.com>
In-Reply-To: <20261213-rb2-bt-fix-v1-0-2921cff85262@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2091;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=vb5ZDIMVwz28GSw5MU/Bopuc+h9h8RpLgiK57/kl0eY=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrHfpVsZtgtwifObgOr8843Ry6mM8OSUWfhgf5t
 3Lrx7iC3s2JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCax36VQAKCRCLPIo+Aiko
 1QCeB/9nVie1Nmr7SEp8St1jqM/oE9U8IUj9FBWsvTo+qgA1g2w2ps0Ot8abhCJsJ9N7vEPOmg3
 vwiftNdhBImcL9nOHc3X25rKvoKKtxo4R38qoL7NJKmkP/f1+kd8i+1ZB1OqVYgZSD2ZB2yTAo5
 68gW5VtbgdMmaVUbEqmB9omqYKmmxPu1/xYeIQgyIO0K+8ov1g34sDHqvrFXTOYqR0CHlZaoHPL
 xGJHooyDhSJuxGL4j4xPHh3u8Z2us21v2u+HKtf+z8+Qb+4bEgcKbS+CkNdh03xm6+enuNU5Ugm
 Kk5OZ10LXfTYiTaykAGS18JFWiaPqXzQk7bPeoDfEb/eIq/Y
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAwNyBTYWx0ZWRfX0jF5Qc9etya1
 npmAYSc+Aef7WtFh1Mg+dF/nsqVMqENfeksW5cUkafiJeZL8vlO5I3zwZ/iic/qnOqIE/H6dh2N
 kKdB5ICaJAql45gcXLt7f7XenyG4jkyIWoEvUYnK8SDSA6DYGYN+09Cpk+htcYU9qiMWdcpOb9P
 cXSPV5PAnVpsRR8FZd5NJbunGut10DGH/n8jAx65bslAoEP4xxKxFsXgC5SK5ebDHGjP36ivgVA
 xY74Ef/Bv4ePD9ZY/hIB+j7wr5QGtzEHOF2653ney84DJREeNc4rCT4fXTrAubZh8mA1+JVb7Fe
 IsVLKmcVBxP5+GgMuE9htK2NWdXybvtuiPzvEEPTwFlkfr0tfUhgR54N4MWojqPlTK3D9y58Wxo
 Ac4i6jXf/tkHu8lUlUlIMwZdyivezqwzccHB2g1vZUEVshPm+U3yHZAbxYvxW2nwOA5Uud6nyPU
 y+IaMrPFjtqb6urXwaQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAwNyBTYWx0ZWRfXysZR25RgrXht
 yXiMyunCi98VZDIiag+Ndp2iBMCFAAiK0s1Ai+qmfeETjbPm2pXQsDI9PNrMoABCEX4O5KQjs73
 sWtkuoXuHj3iPiEdWGb2afDyikCkf7A=
X-Authority-Analysis: v=2.4 cv=MMz1C8Zl c=1 sm=1 tr=0 ts=6b1dfa5f cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=jbOtsAFOC8SzzrdQwKIA:9 a=QEXdDO2ut3YA:10 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-ORIG-GUID: zW9M2V-L6QXxp-EaCs-HbHG9fgncxV1l
X-Proofpoint-GUID: zW9M2V-L6QXxp-EaCs-HbHG9fgncxV1l
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1015
 suspectscore=0 spamscore=0 malwarescore=0 adultscore=0 impostorscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612130007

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

Fixes: aee1f94dab13 ("serial: qcom-geni: remove .pm callback, use runtime PM in startup/shutdown")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/tty/serial/qcom_geni_serial.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/tty/serial/qcom_geni_serial.c b/drivers/tty/serial/qcom_geni_serial.c
index 123d1395c7ce..35cf65c240de 100644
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
@@ -1995,6 +1996,11 @@ static int qcom_geni_serial_probe(struct platform_device *pdev)
 		goto error;
 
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

