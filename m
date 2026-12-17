Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528658;
	b=NQFRZAGyOG4wB5lIVkHReK3CqidVTux6MmEYFLQCnKAY3fscoxak58KQ0tr7HMW8LQcM
	 6RIxpFNMtd282z1KAGhPidSdkKw7TMoFKlP1l7XSz68Yv7nmUbFCVWwyoF+/dWsxUKhNP
	 pTo8Cn2Z1oBqJgFqGdl2rAdxNkE2/WcCqycaF9qwfc1c1pa0w282p/RcfYl3iPaYOE6Tp
	 91A4avIeHjTlUnnfVfRaVL8M4oakK1I8MOcdOE6+l0Wg5A+mCB7yDXCJ2PeZqFYKeHmKW
	 X+aAXfMr4P63RotiVEYZMFQtUYZsJrifEUG7f4/e93MM3v9MOTog4EwWKtueHIz1ZZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528658;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=84wR613KeQipJEUgnTdW+inO+5dISwGqCq1vXZYNs20=;
	b=HDkSaqUSaYXJXM8LwKlAjW9ICyVv+U9f6NgOhUZ3BxhiIlR530q5KQO3eOzc1yl3kOHI
	 Cw2sH96L2Y7hBR0MZdlGUtAwJhIjLaa6ltNxTbjR9ga17woG7nGwGTUAV5x3g6UIaH/mo
	 yDcgvxre+rICBI6SUDP26xCDgvQRYzV7o7ido4kiM4WR2zOqbPEjN7UcY7P3yAL/1flnm
	 4fSx9guI3VKqFqFoKEY+rPSsVGiIzPvkBhoOT68TeIgeiLMS92Sh1iruvgAHXZmsKsDKf
	 g0tcj6Q0TWpgGQbsSbDAIDS5YL0OMQpbUgBZym/N2qGoIW+pm1v2e5Vybz6cEgN21GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="AjtQW/ry";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XW2MCFiF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2D54606A6A1
	for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 17:30:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2D54606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AjtQW/ry;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XW2MCFiF
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8WuU4068223
	for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 17:30:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=84wR613KeQipJEUgnTdW+i
	nO+5dISwGqCq1vXZYNs20=; b=AjtQW/rySRe5MiL2dsbM2Si2d6VK/6KhjXskHm
	+jZXatOdVed+0CFc6BBlct37jvoeqDUEBJOhEcDobBNUJnmBM2qJ0YDw97VEcoiw
	a0aHDOdHuTuhOfKzNzzuAnYmGY5qoWIaREeuElbh1qh72Mgr2Txh4sb3CInteiiV
	QWfKu0hVu3jqGebsxdrWsWQBJWyIl31xQxThtzqOy0mXu5VpcxzH3VGvUdwsE8ya
	keYq7duDBauFzzRIY3XuZNhzLygTjFHM6fknCbR7U7tkVrWWVrzQDZhqTffio4xY
	uJA94lj4/FtNQdmwnAy5rj56tB/WxhLJ8pJzk0AL7FLOrK4g==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmb0yjfrn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 17:30:53 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-947a607ec40so107925585a.3
        for <linux-serial@vger.kernel.org>; Thu, 17 Dec 2026 09:30:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797528652; x=1798133452; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=84wR613KeQipJEUgnTdW+inO+5dISwGqCq1vXZYNs20=;
        b=XW2MCFiF8E+BIztZGH0mfniGsfFsZH+4/rHZSJaEqsU06MYhQvRRnavXUvoFQV9vYM
         NR28UGUl6FRGM4R5tDPbdyxOhm1CF5ErwW75Z4V2E9xxO4dnZ4NRlDrrgJzKMZdHii+4
         Xi04bBW50V4t6PBaxDj+ZJ/W9su1vZTks4nW7qJfw+qmRKjmG17a51US3W0AzQmb+sS2
         /Jyv4WLRhz4yugXZfeYqiC3DVHAjMauXp8MrbSD0n8JN6fQnzidpLo/GvvzUrAq2HUtn
         uqCostgMFahJOWf3jHItlrdQkTxq2Z57AItHoKM5Oaddr1DZDaJtCfM3eiMIts8Sxa0t
         9jfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528652; x=1798133452;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=84wR613KeQipJEUgnTdW+inO+5dISwGqCq1vXZYNs20=;
        b=FtZUZ0llRl2pb+b55S29fBa8zZZKYdHek/kdu2xfufz4YQUHPYG8AW+JYtPWxbBWyy
         NGIyuzsjpfisT3s82ItMIw7NkPy2VJeSJuu3hNI/LyUPoSgbWV7+s/SgANKLCzUafZE6
         4m11rEttVlghwJa8s8kahwxtjBzHy6kp5KAC1b+2tKxTVHJ6GwNVm+LXl0IYYspwSSq1
         jfA9clNlXUMiTdOSmGtIrGWo77hwQW1SFZ58oedaZzylTypHr29TJWb29bfQF7nu+jR1
         uiIcsEqwoNe0RJFOAw93u/rXbEPhT/QofupImI8vz9c6qd/5DA0Z6CJxg1eMQv4kq3Cy
         Y0LA==
X-Forwarded-Encrypted: i=1; AL+hErFFJ/Q5V5ssxXWCLEeCKY2U5rttHMz0WKCJeCZkgoI+LwBbquTm3P4mlhoJpu7CxZ1ILJBEM6LkhqmIkq0=@vger.kernel.org
X-Gm-Message-State: AB4q+uErt1IpaZQXI9xmUs98fMr/ODIwI86lTS+stzG1V5lojWuz5qou
	gi+wTfrzujvy4kFvd3JsD42HNO1zijgQQOuGaRBWIcpw3w6pEszqZ0WCZ6Bkn7lY27LS6DMIlLK
	OJ5kCZH6C2C1PHU8+E+VxFXShpBG9UKjVVRV2hqzZqv9f0DdYrpdCSK0Is7ZGtSzZR8g=
X-Gm-Gg: AZFdTZeMc90xx4KOJM2uut6sS6xThdQg8ZPU3PpozzvWeE+RJ44hPUBv0oEhcBBDUWr
	5zO/Lh1x1rQRkZLFuDmeBTHsM79iVkyWkwFPFGuX4GKpySkV+tzVzT5TSCtrqxQGaagqQMY8btl
	1HYSwH+9TpL8o0U0dT3Lc0rV5+sfS917udHA/p7lSPOm3148H+DtZQrUvyZnuabzo5qLDRDBBCF
	OE9486FASzOiTQ0o2QPiQMj3hRpzuB8xh/Uv7fAS91hLqgb7dE8OlSYvtwNLz3tN7wCT6tyDcw0
	FRU24oFZkWTkBp81PqLH3RT19q6EHDyUCIPDy3Me7A8L34vGpfXtLMlDD5vkt8lMOGdYIuNgvyj
	fu4QYawfSwtLxhNB2Hqp6ExAB9JHFzHNwuzeSqUal7QjAquiVzafPqZnrZqPjHOz+5c3w715MbJ
	Suutnl0/obOlYFUzgLLd9iSBj2T96c7sMVNgSW2xdRbBxTGoUMFJpelXD52/y9ls78anmXyyKg
X-Received: by 2002:a05:620a:a813:b0:94c:a370:37e6 with SMTP id af79cd13be357-94f11d05073mr372514485a.45.1797528648652;
        Thu, 17 Dec 2026 09:30:48 -0800 (PST)
X-Received: by 2002:a05:620a:a813:b0:94c:a370:37e6 with SMTP id af79cd13be357-94f11d05073mr372460885a.45.1797528644438;
        Thu, 17 Dec 2026 09:30:44 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bc247a5a84sm2717321fa.7.2026.12.17.09.30.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:30:39 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH v3 0/4] serial/pinctrl: qcom: Fix UART RX pin being stolen
 by the wakeup IRQ
Date: Thu, 17 Dec 2026 19:30:09 +0200
Message-Id: <20261217-rb2-bt-fix-v3-0-e7cffd2cbdb8@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIACEcJGsC/23PQW7DIBAF0KtYrEvkGRuMs+o9qiwAzzRUTZwAt
 lJFuXsh3rRSNkgffR4zd5EoBkpi39xFpDWkMJ9L6N4a4Y/2/EkyTCULbFEDQiejQ+my5HCTpje
 jtp6xNZ0oDy6RyvUT+zhsOS3ui3yuQm0cQ8pz/Hn+tkLtvYRXkK3EEcEzG4Ua3+eUdtfFfvv5d
 NqVQ1R/xb+C+idgEfoRBtLMvVXTC+GxjRjpupS18za3cDaRrKWQ982gzUjKWTMAjayM9tyC5n5
 QYAbubAese+Wmgj1+AeA9JYVLAQAA
X-Change-ID: 20261213-rb2-bt-fix-84896acf2083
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3034;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=x3XEWNWztXw8c7JW9CaNjk9z39p2EuaPehF7+h/fOAY=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJBw4JaQTAM+L9SFrHI4rGHgIKDl2y44K0ustV
 hZxWLmflaSJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayQcOAAKCRCLPIo+Aiko
 1aR4B/0RFRDCWuENMlwqqtto79nilbKCVBsmDklrlba+kag/hAYpXJPpLq4vvK/80yYQRBdbTJb
 31m11lK+Uz+Iz14J4ax44Tk2+NBAkcdyNntdTtrFPe/qP8mneG54Rzeg5IHkejSO0Jg4RLK8LR/
 kCoodRkDOcv3MKbRzTbglkyXN0DkR7mfxAHGlkZRKYsgwn73bMeRVm/NyVmvXKBEO210bFmbsNp
 pyPZ+UQbLviXXoMRTLYnKtXpHEN7D1tSmjYevHq254MqZz6dgFxTavkVlo+8ZIt2oJVrvnNCgP/
 wAUde+0+1958lGPa/oOf8C4Zm17vN8xFM6pzT8u8uNIqsbq4
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=GdqCDgXL c=1 sm=1 tr=0 ts=6b241c4d cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=ag1SF4gXAAAA:8 a=VwQbUJbxAAAA:8 a=87GbnC0rgiEDriOnYxkA:9
 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22 a=FO4_E8m0qiDe52t0p3_H:22
 a=Yupwre4RP9_Eg_Bd0iYG:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2OSBTYWx0ZWRfX+wD8Rz1NDqDT
 gJJoEwW60hGttTlrMplNV5Iolik0yRFYqUNTv5DIi6NUZQrxkxc0VzzGW+91U0U//MDrTS5acRe
 4vlnV/7YjrsTpyPAOKNzdIsX+NmAjzw=
X-Proofpoint-ORIG-GUID: h5I1fTnEK5tYeoqbIbwPF1rtrLZ9LeKh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2OSBTYWx0ZWRfX+E1ak2Nez9lX
 F23I8XvX7RBU2COtmZcLvfFonuySFxlQgc3C4RaBVDF6SomcRr14HvCbXQp2yklJbWvrPuuTLfS
 LcmjWGyAE2vv9Xvj0LG/0NspSeEHjzgnLaBJVr93Y5AdIzwNQ1aGj/bjKJcyA81jJsKgyRJl4jN
 NgcUvubYSu8W44gD1tw0jMrBGEdhY5sAoZ6aZj01gDZxgq5BitEoZSHj0I0PWfO5giptUaDaK4n
 jsTGDk2yfd2QHLiIDw90oohfjYEqiMepnZ8EeIdOu6mWOYqDBiUNR9S/UlcFI3LRFCsg83Dk7XF
 KvZJAcNl2kuu2VXVqSea85GT3sKBh7g7/JALK4qT4Kb27pNGDPhEqQBKpWka6TtutIoGBQ4Gf5E
 8OE6dlXAZLstFzKluvfVGlQH2wUX060KQ9QXgyyyHnPeysU6oJquB5sTpn8yQb4zfafYHp46kw3
 pK5SBvHng8fyV/vL+Ew==
X-Proofpoint-GUID: h5I1fTnEK5tYeoqbIbwPF1rtrLZ9LeKh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 bulkscore=0 clxscore=1015 lowpriorityscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170069

Bluetooth fails to initialize during boot on Qualcomm RB2. Qualcomm RB1
and RB3 Gen2 are also affected, but recover on the first retry. Requesting
the UART wakeup IRQ silently muxes the RX pin to GPIO, leaving the UART
deaf until the next runtime suspend.

This is the second time RB2 has been broken by this, so in addition to
fixing the GENI driver, make pinctrl-msm warn about such requests. In a
few releases, once the remaining users are fixed, it should be possible to
reject them.

Shikra is the only platform which has the wakeup IRQ without a sleep
state. Its uart2 isn't enabled on any board yet, but fix it too, along
with the wakeup IRQ trigger type.

The patches can go in through their respective trees, but without the
first one the second one triggers warnings on all platforms which use the
GENI UART wakeup IRQ.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Changes in v3:
- Skip the wakeup IRQ if there is no sleep pinctrl state (Sashiko)
- Count pinctrl claims instead of clearing the flag in .free (Sashiko)
- Don't drop the claim when a GPIO is released (Sashiko)
- Add the shikra uart2 sleep state and fix its wakeup IRQ type
- Rebased on next-20261216
- Link to v2: https://patch.msgid.link/20261215-rb2-bt-fix-v2-0-4917e6ff4a5d@oss.qualcomm.com

Changes in v2:
- Track function-muxed pins in the driver, fixing the race with pinctrl
  (Sashiko)
- Link to v1: https://patch.msgid.link/20261213-rb2-bt-fix-v1-0-2921cff85262@oss.qualcomm.com

To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Jiri Slaby <jirislaby@kernel.org>
To: Praveen Talari <praveen.talari@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>
To: Bjorn Andersson <andersson@kernel.org>
To: Linus Walleij <linusw@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Komal Bajaj <komal.bajaj@oss.qualcomm.com>
To: Xueyao An <xueyao.an@oss.qualcomm.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-serial@vger.kernel.org
Cc: linux-gpio@vger.kernel.org
Cc: devicetree@vger.kernel.org

---
Dmitry Baryshkov (4):
      serial: qcom-geni: Select the sleep state before requesting the wakeup IRQ
      pinctrl: qcom: Warn if requesting an IRQ remuxes the pin
      arm64: dts: qcom: shikra: Add the uart2 sleep state
      arm64: dts: qcom: shikra: Trigger the uart2 wakeup IRQ on a falling edge

 arch/arm64/boot/dts/qcom/shikra.dtsi  | 35 +++++++++++++-
 drivers/pinctrl/qcom/pinctrl-msm.c    | 87 ++++++++++++++++++++++++++++-------
 drivers/tty/serial/qcom_geni_serial.c | 13 ++++++
 3 files changed, 116 insertions(+), 19 deletions(-)
---
base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
change-id: 20261213-rb2-bt-fix-84896acf2083

Best regards,
--  
With best wishes
Dmitry

