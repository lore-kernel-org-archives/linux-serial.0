Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591163;
	b=PRqmOiwsMmEIrahUdFk3CZXSpS0sgtrZj1xD74U4gfxjpFj0tZ7XQhr0FvdYBFU/O9YI
	 z80IOLgpNT40FarmKHbmJmiehH7m1JwgUphZgu+MM7f1k8GKQhZZfSC0VJFQAS9o+xY0q
	 dvbLMiLbJ8rnF7UYZxRWH7TmcmU2aE7bz8avONWYdwijJrBBN9l5U6uTTygxCxEwp3fPa
	 UNi8UwQ7xtiUIgk/fWDz//JlDkjpyMngpR1GLKDltUdUiGdyEU2KxXf4viHvZc8ArSQwW
	 xSAcKt7DnGhl97O3aSiysQl+zNVntzCkEtMQ+6KLkFsTBkPca/otZAHfyZhvjgvHBMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591163;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=F+9xTBRONQEVKT3eYrqYbURCnRhbQ5onDzGoHrE5NR0=;
	b=PNQD5jJwncl/MQpKcLVhJumB+HMf9l1ncvaICrNrXdbkwsoDtlgTPKilYXMowTAqDaqT
	 O8ZmCAk97V5W2OphD+DtFfL3XmNSE1/VHYsgzFyOEhrJB9Hmu1NojvRy/gO8jSZv5CLGG
	 U3b8H4twZgz3N5TJHrewxuPVufR5nbbFrnl6CSvoUDpiUWbRBUTWZL2JYREn906czGZn5
	 57P5QV73iyEWtKdoCBQqheLAOxoEVc5sR/WZ/9QWjFuoV6eTXa7OxP+uuL85QeVCQhZxS
	 yZj8XG9wo9CLBlLJrrx3xmiff4+nn3fgmdLbR5yQ9ahebIbgIknuiiJNaEkjMBOM8Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DtxRyITO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="jIc91rR/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D9E4606A33A
	for <linux-serial@vger.kernel.org>; Fri, 18 Dec 2026 10:52:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D9E4606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DtxRyITO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jIc91rR/
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q7Bu479544
	for <linux-serial@vger.kernel.org>; Fri, 18 Dec 2026 10:52:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	F+9xTBRONQEVKT3eYrqYbURCnRhbQ5onDzGoHrE5NR0=; b=DtxRyITOkood/ddh
	f3hcPYcMeqztUTguLvsVMYMS0BRveWWQPrjMRhvaOVtlCLlMBwrcvJnnuuvggdP/
	3doSuCOzl1LmDmaL4LcQTOqKpdMbmPl8ZcGXpvtTGR9lTFJOMCen68++qzOkpNr6
	jZIoYAAo5BzHP6AZUDR/VOl1ZfUUIFMxT+pMiNH7p3BPs/+lQcCq1Vy4/cZ4OfrC
	q2TrUc1GojE3L/6/NJ/Cyt+Aal92C4I9wI+3xytSGYV0JF8I2yTMzUdhkbJ4X+1y
	QCcI1tW5kMpOqLMotVruqDUxTTyH6bKynLF3yBBNxlksUb7yKhdrEkwXqu12achp
	VKIryA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hb9xd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-serial@vger.kernel.org>; Fri, 18 Dec 2026 10:52:42 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94f7c41163fso19691785a.0
        for <linux-serial@vger.kernel.org>; Fri, 18 Dec 2026 02:52:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797591162; x=1798195962; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F+9xTBRONQEVKT3eYrqYbURCnRhbQ5onDzGoHrE5NR0=;
        b=jIc91rR/+z9TyGstFkL1ozp8Wu0FL7Wrf2giRqlTgbFUITPUMBlYNxy+rx+yxo/1aH
         TP40+VIEgH3ezT1jyOmHGLWTSb+b9Ylad2h8ciwi5Dojg7sxhVHyaUx1c0zQnOd25NxH
         hJCY2a0IW/5r265pQV/F96CpZtKThHaOv158k3aBIx8XO/eIE8eU2ldowIxwgW0o6tdQ
         QPgrfNThqODQg8YWggUBdl1YoWJLlzwjSM6RJWLM1Mhuwhq1fmA1jg3oK0uT9NNvhCP0
         jLK+RHnPj+PLZs4Ung+Fvc+gjsRAtiyxj0uuZ91/AFZbFNdlNgkDwQWLgxMZn1GzSAqn
         raMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591162; x=1798195962;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F+9xTBRONQEVKT3eYrqYbURCnRhbQ5onDzGoHrE5NR0=;
        b=UKIG5Mtr80wXegHAsJE6S7kMF6jWmcIQWQvm4hJs50i1HbLAMkWklmB/QuSKlTUpqt
         NvXAPzIgsjqtReVO8Z0/kNu0NBlREzZlIBC5rFRnWBAVHvq1+BIBLMNtbHZdijcTOazz
         eUaKrVF+I3J8b1eCFAZt3ZHSdvM4q+dx+9kfU4JVCI/FR3ci+YByRe3GR6ukVJI8jkqj
         Jwu0pB5lYc4iAHHCycejpCwWZdQxbBe0NIXJMpgwXlNduzM67PyHm5IEcHsv/+s2SDiO
         WjdAW5B2EG9g3EZUM+RgWZ3wKp1ko9Zs1BP6hPgXuoCtyM91kS5wEj5OQ/VaAuexid/8
         msxQ==
X-Forwarded-Encrypted: i=1; AL+hErHJ4MOk143UYhrqpk6byMUIqsHkQAcEyoA/ajFR/V/I6c60G/0T8TVEe5MSrtmD3drXeRT+szhZd5MtXUg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVsN6Q9s5QeHJE0algMa6fnc2iVl9g+djrwtNWwjMH6gAZICe/
	yTAyTWF/twL8JlnSA50w9yOJpZ6gg5PXgxmJfcIIgxvAoO2X1gu5Ss0qjSJlKl7OJgMJMX4e5Gw
	4/MzSbexKGFoKkBGhdAp7CslJFev67dQSkgIJkh82sdvehbAULOHarFE1A4z/TfnbPF0=
X-Gm-Gg: AZFdTZfvDjztA6HBCBvVmQzGtF+3L1m22PAyvmWzhU01qv6MdIN71RDiTPNa1Cckjbc
	qqtOMnZZghtyhp5jnk3KGNPUJ9c6EaItfh54TGZYYIZ5UtYf4HVi8JcraSvp0y37aurU0vwiU1V
	srHXwACAShnNo+A0/lpIQtXb+Ky2Lyy6YhVmd6RikJwWbY72vho7edK7ZPK3Gk0EU98HwLrS3P1
	LHkcE6apCgdmVk/ixUzIOac79w81NCCqmiJTe+jIdDWpnbc1n1isLhdZiMX51UdYBrY0kq2IRAL
	ZBXnnHteCdwhqylMlnShKI8oBBaCE5AezD8Q79H/nm1lEURBHe8CEXIOxFWBbyOkUlo0EGJvrx0
	tOZjzqwe8EdqRjnWq+5vc9DwFzLCmp5//L265sCCIcDj61/MWyBevUHl37SyIg0ZROZn4Z/NeSw
	NuFMavvw==
X-Received: by 2002:a05:620a:3ac7:b0:94a:7c46:8103 with SMTP id af79cd13be357-94f0f51742fmr712294085a.1.1797591161468;
        Fri, 18 Dec 2026 02:52:41 -0800 (PST)
X-Received: by 2002:a05:620a:3ac7:b0:94a:7c46:8103 with SMTP id af79cd13be357-94f0f51742fmr712284085a.1.1797591159046;
        Fri, 18 Dec 2026 02:52:39 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c598ad56247sm5834966b.37.2026.12.18.02.52.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:52:38 -0800 (PST)
Message-ID: <adc67b12-b5e6-4cc4-9806-5e1858ce5c9c@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:52:34 +0100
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
Subject: Re: [PATCH v3 1/4] serial: qcom-geni: Select the sleep state before
 requesting the wakeup IRQ
To: Praveen Talari <praveen.talari@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>,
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
References: <20261217-rb2-bt-fix-v3-0-e7cffd2cbdb8@oss.qualcomm.com>
 <20261217-rb2-bt-fix-v3-1-e7cffd2cbdb8@oss.qualcomm.com>
 <20a95d24-d112-44bf-ac99-59d0eeb371b2@oss.qualcomm.com>
 <8a66536f-a74f-44aa-8bfd-8016cda9c403@oss.qualcomm.com>
 <051326f5-ad1a-47a9-bcab-b2a60a60e155@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <051326f5-ad1a-47a9-bcab-b2a60a60e155@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MyBTYWx0ZWRfXzTc1P0C+5Wbk
 f/5XN9g5abPIuhg5VIOJwcsPW8YUSaZmRt+dq+qgVRWwEGZ306iMpRFAkHTMQKcRIbePsTE4U3A
 1YqJk/af8OrHgnPjlryeV/TS2KAK0n4dxAqq4kwKuih/OvFE+pJpv2FTow8Aggb05fLHUzD9D1i
 S7zkyYNKJMtQJlYVlQJ5hoKqQa59WWyRaJan8LxCOhisYfrsdyDzwapFpv7KNA6ACy1MpYsv0cR
 pYCoWaQx7+HBbkoOy1ev5g5dPnZmYflh+tkmd3KfPe479J1JVv5bmZa/vSTPvVAaT814N84M7YO
 axFVe1RpL49Q8Z70uco5L9rKE9GA3WVw7kya3gh+RkvRNtMngX2Jw8/XtyM7vyf9bcRyIDJQsdN
 yMgF1GMcaflh9oaBBOXzU8GZWx6Fcu264/zGYqLGBKw7q1YRltzWXjkfsYdgK3qmf7+/BWohmXo
 665FomsPwiNrNNP9yAw==
X-Proofpoint-ORIG-GUID: 0T5p8i0nPfi8vZy-Bs0G4DXml5fl8aIv
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b25107a cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=4yrI1F8Dn4W57O4727QA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MyBTYWx0ZWRfX8BEexZ9PgZ0H
 GC4dVmpUJXIakEmxzSXESTiELMYkcTVLvmMULfpx6L14RuWIlQ0kGpsAwvusFr2LXpRauQ7UpI4
 Bl0ChEk4tdeM94ROl12NDOd/WeOtz5c=
X-Proofpoint-GUID: 0T5p8i0nPfi8vZy-Bs0G4DXml5fl8aIv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180043

On 12/18/26 11:47 AM, Praveen Talari wrote:
> Hi
> 
> On 18-12-2026 14:16, Konrad Dybcio wrote:
>> On 12/18/26 5:59 AM, Praveen Talari wrote:
>>> Hi Dmitry,
>>>
>>> On 17-12-2026 23:00, Dmitry Baryshkov wrote:
>>>> Bluetooth fails to initialize during boot on the Qualcomm RB2 platform:
>>>>
>>>>     Bluetooth: hci0: command 0xfc00 tx timeout
>>>>     Bluetooth: hci0: Reading QCA version information failed (-110)
>>>>
>>>> Qualcomm RB1 and RB3 Gen2 are affected too, but recover on the first retry.
>>>>
>>>> Requesting the wakeup IRQ muxes the RX pin to GPIO, but pinctrl still
>>>> considers the default state to be selected. Selecting it again on runtime
>>>> resume is a no-op, so the UART doesn't receive anything until the port
>>>> goes through a runtime suspend.
>>>>
>>>> Commit fb47423dc7bf ("serial: qcom_geni: Fix BT failure regression on RB2
>>>> platform") depended on uart_add_one_port() suspending the port before
>>>> registering the serdev device. This is no longer the case, as probe now
>>>> holds a runtime PM reference across that call.
>>>>
>>>> Select the sleep state, which has RX muxed to GPIO, before requesting the
>>>> IRQ. The following runtime resume then switches the pins to the default
>>>> state.
>>>>
>>>> Without a sleep state this would silently change nothing, so don't use the
>>>> wakeup IRQ on such platforms, warning about it instead.
>>>>
>>>> Fixes: aee1f94dab13 ("serial: qcom-geni: remove .pm callback, use runtime PM in startup/shutdown")
>>>> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
>>>> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
>>>> ---
>>>>    drivers/tty/serial/qcom_geni_serial.c | 13 +++++++++++++
>>>>    1 file changed, 13 insertions(+)
>>>>
>>>> diff --git a/drivers/tty/serial/qcom_geni_serial.c b/drivers/tty/serial/qcom_geni_serial.c
>>>> index 123d1395c7ce..6b476b0471e3 100644
>>>> --- a/drivers/tty/serial/qcom_geni_serial.c
>>>> +++ b/drivers/tty/serial/qcom_geni_serial.c
>>>> @@ -20,6 +20,7 @@
>>>>    #include <linux/module.h>
>>>>    #include <linux/of.h>
>>>>    #include <linux/panic_notifier.h>
>>>> +#include <linux/pinctrl/consumer.h>
>>>>    #include <linux/pm_opp.h>
>>>>    #include <linux/platform_device.h>
>>>>    #include <linux/pm_runtime.h>
>>>> @@ -1994,7 +1995,19 @@ static int qcom_geni_serial_probe(struct platform_device *pdev)
>>>>        if (ret)
>>>>            goto error;
>>>>    +    if (port->wakeup_irq > 0 &&
>>>> +        of_property_match_string(pdev->dev.of_node, "pinctrl-names",
>>>> +                     PINCTRL_STATE_SLEEP) < 0) {
>>>> +        dev_warn(&pdev->dev, "no sleep pinctrl state, not using the wakeup IRQ\n");
>>> Even if pinctrl is not configured (is managed by firmware), the device can still
>>> register its IRQ as a wakeup source. Therefore, wakeup IRQ registration should not
>>> depend on the availability of a pinctrl sleep state.
>>>
>>> I suggest checking for PINCTRL_STATE_SLEEP before calling pinctrl_pm_select_sleep_state().
>>>
>>> if (of_property_match_string(pdev->dev.of_node,
>>>                               "pinctrl-names", PINCTRL_STATE_SLEEP) >= 0) {
>>>      ret = pinctrl_pm_select_sleep_state(&pdev->dev);
>>>      if (ret)
>>>          goto error;
>>> }
>> select_sleep_state() is inert when there's no pinctrl-N/names
> 
> Agreed. However, port->wakeup_irq is set to 0 when pinctrl-N/pinctrl-names
> 
> are absent. This is incorrect for SA8225P, where GPIOs are managed by firmware.

I think we can leave out the first added hunk and correctly error
out if there's no "sleep" state then

Konrad
