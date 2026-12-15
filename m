Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326399;
	b=o+66ubEeYK0swbJfQQY2kAL2uksBF2pj3aancfx3K86Q8T+9x4HkxlqBfUxTei2DXG4W
	 /1EnQwZWC6ZAKGwWkyJPn3RTUjabIpvIxTykljB5pB50yLeoUerIxvV61KGk7rzCPvCU5
	 oBPyd7H0lMkUcy80kIro9y+NIR5kTz4hgkdUDL/Muqqbmrj/j4GRqtxdfGJ1FxVtuPVKo
	 cbpruu2LPCPUh4KDO8Zc7ZGQJJEcCLYtKlbIxSnXpa7qKmtdawKbM2sNdR+9GD3y6FvsI
	 dKge07OdClrmCAWROFV/rjDKfNx0pyUu2+fyGYsAH4anPE5bHb9hQ0VxSqFVPCvKxNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326399;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TVRgRZv1SkgYBRmdKiipRFNpeczgCdGVj3KDr2B/0qY=;
	b=kTKINe1WOXMOlOL/0G14buOAjj1n71NB0ZVRQDjSCwBFH2xa1IrkDPwiM68bgjPpDZ5s
	 AUWZEhEGlMbdagnMCrcCqhL6p8Zt5CwZjyjM0IG13d0RmfByUdtLxzZ6XmgyzdE5JxU4h
	 ncMeN9Wg9vPifJ7F8LMegwxUVHAwl4J1PM3h3U32eyn3/pRpx8ZAdPPTXvYK6TTQy4nRs
	 HLc3/9FRU4DGRjIArVaxYmT0jDCvFW65KCF+fJ2XBeJWGidDeKeKnFDjqrZe/yT+kEp6F
	 /vbvlSr3E4sl+Nr20T6eNOKEoA3Y/2mNZdP1kkYkT/Rj5SYilAASkMJWX3aVWl+6YlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WtOpscv7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Soyt2ckJ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B1CD606A32D
	for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 09:19:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B1CD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WtOpscv7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Soyt2ckJ
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF4tuwC1465427
	for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 09:19:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TVRgRZv1SkgYBRmdKiipRFNpeczgCdGVj3KDr2B/0qY=; b=WtOpscv7WSPpTxzR
	1cfopEJUIh+WRYVrvX9KbRtv9MRS0UYha4ugJ/SaIsahBmYD0bL9y+l8qJ3ULtZx
	gPzN80XIYGiJfupuwyu3LuoHvXc9fM/95gCbIjlns+SDcQtF7+KeyoN0gqWkhNh3
	bliQN1wii0zYXRkPuBPea+ByLw98zz4YpZekDAOcJfMFI9RncYrimts6MkxXR0mL
	tTVeNMT94MrpKXkPY3qZDAApEEY1YnLE2CzEweTCpzkl3tb3/D3LwnGWMj7YPQYj
	7QrC2GzGxfaNucuyOnrU18ByV/OD/CRZGPRbYDrfIq8hpZcF5LBwAzHjDwLvMrzY
	u5m6GQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy410q4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 09:19:58 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55effa881b1so7075981cf.0
        for <linux-serial@vger.kernel.org>; Tue, 15 Dec 2026 01:19:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797326398; x=1797931198; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TVRgRZv1SkgYBRmdKiipRFNpeczgCdGVj3KDr2B/0qY=;
        b=Soyt2ckJW3BN5OfmFkG4urWcDQ5TOhCfUwPJWwxlw3SEbrRYHZWXinV6K1uWLynEwz
         qc0s9f8lFFNUU5Z0ZCY3MVinQYxz4Shf0twIMMAU3SmCjfDXNAjjRdWAJSs+4BMKdCdd
         Bcs31/m4OB2nz+NtK4SRGUrsojBzj/wM65Jwr/VSrml1VRXwMAIJSPURWXA7XBgjinCZ
         AiGFmKCoCMB5DTsrE9U+Z00kA/uvePIDCxGQx53kkL8N7GNRBjCVwdL3Z6yPqjz0d6vQ
         sIIUfOt+0/7cI6VzSr42LygA49rC3fJYgvYK8OdRt7bPzm1Wq9XA+8VuOJkvFpDtvCh+
         +ouQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797326398; x=1797931198;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TVRgRZv1SkgYBRmdKiipRFNpeczgCdGVj3KDr2B/0qY=;
        b=1SrzNj4TX5tZsIwgtt0EflK7MOhSFja8J9NujBCKXwUKPWtkEn2mTb5eni2uxqfmkF
         guuhQU36eZivQmiK3o9H4i055t8/GKpUm0k+PCkWng5fegO2AEZVtgbsCyrCgdslXuXs
         ZCZc5Gt/mNOS1JnYeusZ+oafMWqlrJ1YlYEF1iRTBAmYjZQFa5Fj74TECSrpmW4CjGNy
         epWF+Pl3jKByjZvWSz/iEg43vIkb0XyWYjL/iz6GOqXWTZFs340et/+OceNZpffSYeMT
         ujsowcm3DRDFDT9r4lWAuxYiMvbv67FlgiR3/l+rik+cbkM4ws2kJ8IowSc9YFSyJeUd
         GLMg==
X-Forwarded-Encrypted: i=1; AL+hErEEe9EPQWSIzX+1QiEUUoBLxYKNumVutXTsZtxln9g8tTmzp2aJpZ2fhk40tB6WzTzV+q4qAE1OPsDDyKo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/gre3+JrfqU4VdMn9RYRWrcfXUPJ3xWst5AlyBh5mEHdctEG+Y
	1WDkjKMDRQweRgDvWNL6MlWHxFK61gCLbLI3x5TdxB3GF09PPNTKQo8Lg3br94kmWhX1nmPGZg2
	gHK8StKUgLb7G+FjG88IFadernHlXfyFKYTTtTmx7dCoQuJpMPzlVvGj78EEhA7pi3vM=
X-Gm-Gg: AZFdTZcEaFhu26rwm9scQl4rVNMM6RUG0sFhVVq2DrjqWhxcHbh+w9J0cfeYT3CBXPa
	skRqC5C3GedX2biutjp32coeK6UaCuZ5CHeaBJK9HQYb5SD9Vzja94BmOZFIP6lOKkrJC+EfGCI
	nsBDZwM1mrxrvoR8cmq0eBIWtxVcMuSJz5Vy3H6bJDJlQmh9wpFhISACubZbeVc7yGDkkPbs65t
	TapQyFEoWD4UCN55tqt5sb5cv5soG6O4tLyl7QEOnDU4UqIoGXq05q5j/arz50rNbZIzCkHdtTZ
	OQPQKQFX0xs4JxlTnzLiyE+exlg+ElNQunYuHaJ3CbPlUxZ5Wlp/VytEJennGmHlR9UZd+HwusF
	XlYYQIug/Qg64TRDwLUw7uNEoW8BrvnPuwcgR55aNrvgi8/Is6gFxLNa6+6iryW2G0oBnpJQhwt
	kEsGrIxbbqRdndYIDzD3lfurISDAhwRO2m6kUtrGnjvT2R1YfgdZRUGI/IDx0DBjimLcbenrgO
X-Received: by 2002:a05:622a:38e:b0:55e:c53e:6b5f with SMTP id d75a77b69052e-5602fdffb1cmr32986131cf.27.1797326397728;
        Tue, 15 Dec 2026 01:19:57 -0800 (PST)
X-Received: by 2002:a05:622a:38e:b0:55e:c53e:6b5f with SMTP id d75a77b69052e-5602fdffb1cmr32985901cf.27.1797326397271;
        Tue, 15 Dec 2026 01:19:57 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54046b0d9sm308978e87.83.2026.12.15.01.19.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 01:19:56 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:19:49 +0200
Subject: [PATCH v2 1/2] serial: qcom-geni: Select the sleep state before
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
Message-Id: <20261215-rb2-bt-fix-v2-1-4917e6ff4a5d@oss.qualcomm.com>
References: <20261215-rb2-bt-fix-v2-0-4917e6ff4a5d@oss.qualcomm.com>
In-Reply-To: <20261215-rb2-bt-fix-v2-0-4917e6ff4a5d@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2091;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=vb5ZDIMVwz28GSw5MU/Bopuc+h9h8RpLgiK57/kl0eY=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIQY5CFQYyPhG0ZLL76G1Hs72Bjyn+gmSYTxC7
 26jGgogYQWJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayEGOQAKCRCLPIo+Aiko
 1fYfB/4wanVJQfGjnmAfAsyYf1p2AWf7MRAx4eOBVYTIiVeM49biuogmOQMxrM4vKmutpskn1iC
 b/TYXo6ujmzB0bUOM4f0VCh6xlvvWzesjGk3opBY4rcxNLNh+k7miiaoJaVgzLuNUk5fN/iMAgN
 xCz6lpo7Evncpi3o9yCPmJV2kSUzv4gSz8F+sqOpyyZq1oJyUNO+vUuJ1ZwzZT3bhSQ8vXghEbn
 H5kyP/LLKmsmXGGB5oEAMMRAcoLQ72QCARaE1+hH1K6CjQ0N98oPiPjqovYdwJOfQSLQrtl3jCa
 ZSXw75p451hhtYEvLyjsNAjdlyHqbHmmDtiReJDfShhDJCAF
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b21063e cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=jbOtsAFOC8SzzrdQwKIA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: nA_nw817Bxn8eiqQH_rL-3-fAkD700Wx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNiBTYWx0ZWRfX95pjfvIeiILL
 6qQswEsqzrreGeZud1qO6LfaUUyZ2FtGwlqXxjl0co6kzrGcoJjk4NEa6FZnl5GlKNDFhiFjdVC
 pdv5LIhGKm55eaydOjbk3S+J1YCy4nJd2Ggyu5W8i2zWTqvDRBag0CdRjhahwZ6M9ZJX0SwPE7k
 fBv3Pg5D6ninrXZ5PI+sKLQeWv4Su+gWK06Y8QMOzYI2yyxqFsDQ3++hSgqhsGQ7PSD4CrQlLP5
 0p0k+SwEPGm0PjdHJ1vGaZ2d8hjwRd42plwN9tNjB+Q1szJx0qZ+VryZX3iOfn/kmBYBIM9kJsa
 ZwoZ22cIcZktTMBYDHAQiRr7kck1fQa1uC85REkXoWplhA7TeyrXA3pXspMCYM0DPn45Sy7LRyc
 X52rEoO/8wCZDa5if9OMPKhG0GItvOESGI8U/JHKOpxx/w/iodFjceSFHMk4rWH4Mv6PbSqfDS/
 /+mQkJTgzvwrY+DoLEg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNiBTYWx0ZWRfX2z9LB9QGAY/I
 4Sem4RCL864Pzi+4G4ZdDXWrL8c3EAJm82baX7zXaIpQfW3hpIvqMZOSsXaTvzE8b3oyoTISI4p
 toa0VAsj2kSQCZd7C6L0MA3xRdUgU8g=
X-Proofpoint-GUID: nA_nw817Bxn8eiqQH_rL-3-fAkD700Wx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150036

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

