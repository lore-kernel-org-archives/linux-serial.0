Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797126756;
	b=z6ZFFzJILg+5TbyhkV03pbwUEtM91YXqJq2j30vpqWrRHtp3PBnDn+eXiSR2Sfd6dN2G
	 Q7ymy+gFKXEx8AN15k1Av1PSxZoj0CSIoi3np7rNV8clst3vhw3VyvX8Pf3rlytVjQ0je
	 lfNqHHselAxbDYa5WZ05Q5acawJHhgoCZ/ar2F1+iukckT6ZXRtDznRM8MLxPCJzOpyD7
	 M9dxzNRhixWgyVZ3BPQvbaCt2Far0Xv2EiuIZVBFyYRJTIGaJ0i0U/vEPgJL3gPCJA1sP
	 +AiKPrgKpWAsrZxYebXIDynhaer92X7SEnI+Lwu+98X3s81sicsWHcp0AnJEEvSMo+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797126756;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lX1IduYIDNXehF/VGRXXUa0dYRQeg7B14oEmzSF+Opg=;
	b=eoXGntUmH/9UUA39XFxN2d/9yu9raL9OMSuB92Ra5mVaYreJkI/NpqloVUgKWDRQV6VO
	 X7ZbN1mQDqCFAFyj3F+vsAZDXVrEJSyeLFGjUy55ffr30PVFaEIEbtTkE3j1XVSWfWhK8
	 hHMkiQxUTGXQ2I9EIThdtk1+TKIYnNTkn9FArR0EHhFLeB3ecWn3+/46WkVEOFqqNrNRM
	 o5oAm5Lm79dJXURiuGCeSIDBpjN+QYCbM0p79PTA96REOJFRlaT+Ftp1LdVQeofTD9Sv0
	 64OuR02w2etKmPV1xolYk2I6+Rvx4DW6x1wo4ksPvgbkfU6Wdns8mP/C+C8gym3pQRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WYyTmmUT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P9ATjK0c;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5E11606A33E
	for <linux-serial@vger.kernel.org>; Sun, 13 Dec 2026 01:52:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5E11606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WYyTmmUT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P9ATjK0c
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIbdaO2777559
	for <linux-serial@vger.kernel.org>; Sun, 13 Dec 2026 01:52:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lX1IduYIDNXehF/VGRXXUa0dYRQeg7B14oEmzSF+Opg=; b=WYyTmmUTNO44umLf
	kb8PyhYXq8nx2odaR6ICjDiXLORdChZwTpBGvHAeP4p6P0UHk28opYEhBSrWzSMV
	9FTmclYbqajuCXrzaZfIgeGAn3xGOOGlrW8dtdwkSNYs5bSbEKaP4LpV3hE+W+wf
	CfZQ6WhYj9d+hhmur+iEX+JbSEv5n6HjgmQ6BuxJWLJNMlAxCMnQT2JSHHzt392H
	DYqMJqZC0nxzLwM2JetBfHX5cKSAlIlQNrapBvt1kHH2Fu4RjtJHygTh5U88EpWq
	RavgA4SeWmIozpaSJE16Z1Yj528HT2VX/tRHgi+0ghtIlFKsf9JvWihlokgWRyIz
	czYMjA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfqst1v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-serial@vger.kernel.org>; Sun, 13 Dec 2026 01:52:34 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55e66b88b31so33850911cf.0
        for <linux-serial@vger.kernel.org>; Sat, 12 Dec 2026 17:52:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797126754; x=1797731554; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lX1IduYIDNXehF/VGRXXUa0dYRQeg7B14oEmzSF+Opg=;
        b=P9ATjK0cdyixAw6c4Fxu/bzoYzVGgAmDGVjs6p0YkYJI/a1MEnYKqyd35fgfiiQUMI
         DIAz860ClYVEjLCNnCywnp0YVPN4YY0hV7h8BoHSblMPYCD/6GdFOLy77ooYRsJ2jXaz
         iGrhlsqr4JTipQH7F8kwKjWLbyQ3yQJzJsE8exwBj+1OVu31cwwTRGSSUEzP26Fi4GpJ
         BquhgnF/CUhD0BS9Me8vBjjbddyUu/eTNgLB3AP46cZePRc8ocUx2g5C5b70SLrea1tt
         faxj7kIy4wDAAvfm8Y2Qrd9WAVt3k0E0zIMRohNDx2u5wv4s4gF4Bi39wiEZzKdYBiJs
         35MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797126754; x=1797731554;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lX1IduYIDNXehF/VGRXXUa0dYRQeg7B14oEmzSF+Opg=;
        b=a84vLhz3EV0qVYcMG6DEks/HYrd4DfRd5KAvrJrQDTDA37hw1jcWEAsEDpl6pwF0N+
         vyZ0YRAPgpmZH1Us+O1aBaE45ZqLx76cUDW42yHUKguG8nQhDTwly2c6yRfIbt/adJq3
         59X+9kiSH922EHQPHMmrKZ8W2pifRfsF9dpyn/x0ynbMeSWInTfc4iRiloa33QFQLOaY
         86H4Vk2NST5rMn38PuyBhhYzN25AXXbayq273bZ1QJ7AdOsgWJAXhEEDWDM8K670a74r
         CnyeKJWecEM/uUUWvhIBQvOJJlI5kpFIjApfcRsUNBwa1/HkxUdIzLBmTglFna9qYe+v
         HHcQ==
X-Forwarded-Encrypted: i=1; AL+hErHKJlkjGH3rOZcYIR2v/p3ggM2yD6aJl/6o9RCw7fLan92xZBvTB27bqmZZHCrSF0FSQ+Du02D9bpPmbD0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8bk5pLL5IoIs2cy7Y6eAwzlOz/vPtyDP5dgpvLfeo4P89lrJWu
	f4Uu2zPZe7ZIlg++XiIsv6ooBz1/CCRBM3ndil0dG13aibVBfHHz4cy8e5FoAFhRlxBdn5Y+u8k
	GU+Fx7LnjUrZblkRpUiIOQbQ9VhhTBEG42GextacxllDntTqV2sS95yAEzbL8CNH3mAs=
X-Gm-Gg: AZFdTZdmI0Hh0IIzdHfufFjM+0XyF7s5jof+3XzEz/S7uOkM84crGOXB4H46UeghEE3
	TxM4ym5MXX/NYQoSGT+4G3z2MqobmXKyybmzETdgQaxrD1Q4cMiikx6QQzT1ehpFVHcumq8fxUh
	HF6rSgxspGLIw2RVm9Hywgzz2Zc/AsaLJyTprlXMY2LQX2XGB3URsAoYJOx6ToGHEfculgCps2w
	0I846iVKBGREkDaZTw156/MzMHXoIbBoBzi+J5xBqGTlKG8ytF8TydPygUOXOhea/rotiaznivM
	Ox5C25W1DNmvUpOT4nI/tkpiAtBYGzRhRB4DzdGEBZcFe5248lrFWk2XhiWMVloGTbVA3rtA+bR
	SEfJVQB8+D5OcCDEqa4AhxHAeRYkltWDwKLGV0dMbotma+FCD0DJSSt8ZJq9TM6/1vrK4beAMjD
	FEdZeTPLq+q2jYgPmIlB2JFlitHTSzhAhIwngzHyW0NySh4YhFFg/x6H9njxJhGA==
X-Received: by 2002:a05:622a:e155:20b0:535:70b4:3f83 with SMTP id d75a77b69052e-55ea9e1a39fmr34057331cf.73.1797126753857;
        Sat, 12 Dec 2026 17:52:33 -0800 (PST)
X-Received: by 2002:a05:622a:e155:20b0:535:70b4:3f83 with SMTP id d75a77b69052e-55ea9e1a39fmr34057201cf.73.1797126753438;
        Sat, 12 Dec 2026 17:52:33 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afd0e58sm400085e87.51.2026.12.12.17.52.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 17:52:31 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 03:51:38 +0200
Subject: [PATCH 2/2] pinctrl: qcom: Warn if requesting an IRQ remuxes the
 pin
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
Message-Id: <20261213-rb2-bt-fix-v1-2-2921cff85262@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2166;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=jImz7f4DxAYvCuH8RhVdk7S24swTIBF6FbQhyNM1OFw=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrHfpWBdCnsfE7S7lzTS9Og+KWEwvQUAcip+O4y
 C/krugxiy2JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCax36VgAKCRCLPIo+Aiko
 1YzYB/9rDbcjCGZfdVt6FqlMMnQn+0gVhQrVprOFasOoGyFekjDkGl1gxbkV1dWEnFVRxiq7Ms6
 U1EK1iQeImuxxOiShzqrIdIHdmWUKvnlTmNcoBxPtvRVLzZ9z6Qa4KTPTy9gcGhWuy9LiG0G4NE
 5dsHXdxCtqJisp8MhqsdSiGybGKImIqQN+Ez1k85BVZKj3CVEpmK+oWbLzCWXNhByVAyKRt9A6d
 zVZQGdr2gdzBw+yNxEote2javch2LMbUg4ENN2G2H8H3dz9n4moULsnDvZd6kAavONYwdVP4O2z
 EIjsJyLqlXDiM4DD5lghE0iv5c9MFmQpAlRt3uXk+VWJgkp9
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: PoUUnefT62QVlUIYL-05KdLRG60RzEqW
X-Proofpoint-ORIG-GUID: PoUUnefT62QVlUIYL-05KdLRG60RzEqW
X-Authority-Analysis: v=2.4 cv=Yuya1IYX c=1 sm=1 tr=0 ts=6b1dfa62 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=pQDFJbUlvU5G4JvW8dAA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAwNyBTYWx0ZWRfX4IRIXKgqNole
 e3TSm2czX6w1dmHx/mPvH1avAky+LrFFXPSx7PvVSmyg+dwUw+XkEamlQ8/OUOljjIMZGfHewkJ
 II5ZHOregWxevIYhs2vlzA/X5zurmqY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAwNyBTYWx0ZWRfXzX4u2eFoW7xu
 KSe3N8Imb3uubnqMh++j1vtHztGZ4c4DETF2HJQTyET0dR1Q3JrF4b7JT73IglsQO1U6MuhyPi2
 4HorGyZIGCtxAnR57WbIP8ZX3+7eHbc56QHy1Wv82tI9Ll17vPoLLNe5wpe9BVkeJeIsGAryHhQ
 ByAoTDl76kaa02AY1asQ7lMJEboRhgQrL3F/GPGKArPwkfJCbEr9GWHPgTBxvQ0kyoZN67mb1t1
 nHVmB4rYO9L/k6wzCVq/sLj78ZX+xZrCRXXuoQmlrqKIkw138pq9jp+qTmx0WWxoCenOsFnORTT
 BOwnWqk1tjYKqPXLtFhMEuDrTYNCXuQMtBFaCtj6Rsq1Mq8E1f8v2xI102N4FVr2GQJ+jitX4e6
 8DaFQpWAqw+PsSeoeg5dWPDopgCSKRaUmXERzfhvuFQhbH7hOOqqVgRlbJm9lKk6+i6SNLoZqi9
 tgXyLCllmmWldapx6Aw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 bulkscore=0 malwarescore=0 adultscore=0
 clxscore=1015 lowpriorityscore=0 phishscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130007

Requesting a GPIO IRQ muxes the pin to GPIO, even if pinctrl has assigned
it to another function. The pinctrl core isn't aware of that, so the owner
of the pin silently loses it and can't get it back by selecting the same
state again. This broke Bluetooth on the Qualcomm RB2 platform twice, as
the wakeup IRQ was stealing the UART RX pin.

Warn if this happens, so that the remaining users get fixed. Once that is
done, such requests can be rejected.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/pinctrl/qcom/pinctrl-msm.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/drivers/pinctrl/qcom/pinctrl-msm.c b/drivers/pinctrl/qcom/pinctrl-msm.c
index 7230780ee8d2..1cae855b8525 100644
--- a/drivers/pinctrl/qcom/pinctrl-msm.c
+++ b/drivers/pinctrl/qcom/pinctrl-msm.c
@@ -21,6 +21,7 @@
 #include <linux/spinlock.h>
 #include <linux/string_choices.h>
 
+#include <linux/pinctrl/consumer.h>
 #include <linux/pinctrl/machine.h>
 #include <linux/pinctrl/pinconf-generic.h>
 #include <linux/pinctrl/pinconf.h>
@@ -1230,6 +1231,21 @@ static int msm_gpio_irq_set_wake(struct irq_data *d, unsigned int on)
 	return irq_set_irq_wake(pctrl->irq, on);
 }
 
+static bool msm_gpio_irq_steals_pin(struct msm_pinctrl *pctrl, unsigned int offset)
+{
+	const struct msm_pingroup *g = &pctrl->soc->groups[offset];
+	u32 mask;
+
+	if (!g->nfuncs)
+		return false;
+
+	mask = GENMASK(g->mux_bit + order_base_2(g->nfuncs) - 1, g->mux_bit);
+	if ((msm_readl_ctl(pctrl, g) & mask) >> g->mux_bit == pctrl->soc->gpio_func)
+		return false;
+
+	return !pinctrl_gpio_can_use_line(&pctrl->chip, offset);
+}
+
 static int msm_gpio_irq_reqres(struct irq_data *d)
 {
 	struct gpio_chip *gc = irq_data_get_irq_chip_data(d);
@@ -1241,6 +1257,9 @@ static int msm_gpio_irq_reqres(struct irq_data *d)
 	if (!try_module_get(gc->owner))
 		return -ENODEV;
 
+	if (msm_gpio_irq_steals_pin(pctrl, d->hwirq))
+		dev_WARN(pctrl->dev, "IRQ request remuxes gpio%lu to GPIO\n", d->hwirq);
+
 	ret = msm_pinmux_request_gpio(pctrl->pctrl, NULL, d->hwirq);
 	if (ret)
 		goto out;

-- 
2.47.3

