Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.92.39.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796272692;
	b=Ute+cwM/NvfOuEeByxvC3D2+pUQ6oqNFTo1HGrRqfuVHjwqJDUWXREPVnDei1drPIsp5
	 RrKdiV3+pu3JMiIW3Q19MDJZjdzwfqVIl+CuC1BTiNA26EbbRZhVMEUfP6h9Ve4DQ8PGj
	 XE/LRj2kmFclPjxWNU5jHcLzyTDk1ltwmxtBqsSBNWGcmWVladBAIjNCCXYo4htxY0/Pt
	 LWNncoTwdGT6G9G3cDf6YrdfQv0Z/6hPSParow6H0XASmdabYHPnFMDb9XRE6pu/zoQg/
	 5b+DiwgRAJGQny5ONefmnf9/Ng0c7NuMZHEz0+2rSlpdIwv2mvsgLsZ+zMmR6kxAY2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796272692;
	h=DMARC-Filter:DKIM-Signature:EX-QQ-RecipientCnt:X-QQ-GoodBg:X-QQ-SSF:
	 X-QQ-FEAT:X-QQ-BUSINESS-ORIGIN:X-QQ-Originating-IP:X-Originating-IP:
	 X-QQ-STYLE:X-QQ-mid:From:To:Cc:Subject:Mime-Version:Content-Type:
	 Content-Transfer-Encoding:Date:X-Priority:Message-ID:X-QQ-MIME:
	 X-Mailer:X-QQ-Mailer:References:In-Reply-To:X-QQ-ReplyHash:
	 X-BIZMAIL-ID:X-Address-Ticket:X-QQ-SENDSIZE:Received:Feedback-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=XdKhEKjjrWtM5Xj7mOpSBUzXkhGuKjDMx4x4hK3zB2g=;
	b=r/4x8Rj+Oc67CHDP4YoDuUCyV2bO8IV6bvyPG1h5c08UocFgOX9ZW9z284mEOE2zRqKl
	 IHVyXjXaL7x2Fjwipk1TlILO30RcEQ+6nRXdIBsNtHOk23ry9/C4FmLtflxyQ3ixRg7Xp
	 ZI93aK29VZAfQibH3yAgjCaJBkeD4eLGIFSGi6YrZlIDXJ6dey8+DaCKkUozdUAUAr1hh
	 gy3/9KGXFJj/94te7zN2EcmuzN2AH3J4JE85bxRNL0tfrR0sCe6ge0LRv+MVdtFW+oU0G
	 GNkAGj5aXlvDThPWKQS7NnRZnYl+8RrtEFO9jWE1qYGLgVCKOSwp7HbSnkMeu/osYMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniontech.com;
	spf=pass smtp.mailfrom=uniontech.com;
	dkim=pass header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=IhIp2fp4;
	arc=none smtp.remote-ip=54.92.39.34
Received: from smtpbgjp3.qq.com (smtpbgjp3.qq.com [54.92.39.34])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFEFB606A322;
	Thu,  3 Dec 2026 04:38:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFEFB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniontech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniontech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=IhIp2fp4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniontech.com;
	s=onoh2408; t=1796272631;
	bh=XdKhEKjjrWtM5Xj7mOpSBUzXkhGuKjDMx4x4hK3zB2g=;
	h=From:To:Subject:Mime-Version:Date:Message-ID;
	b=IhIp2fp4GRHHZVIfHZArkCJkV0Do5ALD0ww22xHSCOEQ53AE0GxYGfFLoHkV+0T6z
	 0i6XKmmnKLG400u/hOpTshBrHxWw1lNwgkk45JnwNt/zQ7r0iqIEx1Qk0BoKKIAfhG
	 qxbS7e8wI3ZI2lMgbcFd0FhvdCQNdhlqAEnKqKEA=
EX-QQ-RecipientCnt: 8
X-QQ-GoodBg: 1
X-QQ-SSF: 00400000000000F0
X-QQ-FEAT: D4aqtcRDiqSlXlpbK7AkXTDcolCrkFqn3C7Hjr8FHuU=
X-QQ-BUSINESS-ORIGIN: 2
X-QQ-Originating-IP: D90ZmC6SYZY2yMAYTAILlT+WE6A7a89wpil15XCjTFo=
X-QQ-STYLE: 
X-QQ-mid: lv3gz7b-6t1796272629tf45ec07e
From: "=?utf-8?B?5YWz5paH5rab?=" <guanwentao@uniontech.com>
To: "=?utf-8?B?SmlheWkgWmhhbmc=?=" <zhangjiayi1014@gmail.com>, "=?utf-8?B?R3JlZyBLSA==?=" <gregkh@linuxfoundation.org>, "=?utf-8?B?SmlyaSBTbGFieQ==?=" <jirislaby@kernel.org>
Cc: "=?utf-8?B?Sm9zaHVhIFJvZ2Vycw==?=" <linux@joshua.hu>, "=?utf-8?B?bGludXgtc2VyaWFs?=" <linux-serial@vger.kernel.org>, "=?utf-8?B?bGludXgta2VybmVs?=" <linux-kernel@vger.kernel.org>, "=?utf-8?B?c3l6Ym90KzA5OGNlZmMwOTExYzY4ZGI1ZGFi?=" <syzbot+098cefc0911c68db5dab@syzkaller.appspotmail.com>, "=?utf-8?B?c3l6a2FsbGVyLWJ1Z3M=?=" <syzkaller-bugs@googlegroups.com>
Subject: Re:[PATCH 2/2] vt: let the console port hold a reference to its tty
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain;
	charset="utf-8"
Content-Transfer-Encoding: base64
Date: Thu, 3 Dec 2026 12:37:09 +0800
X-Priority: 3
Message-ID: <tencent_5A5B49A41A6B01751C5CEA28@qq.com>
X-QQ-MIME: TCMime 1.0 by Tencent
X-Mailer: QQMail 2.x
X-QQ-Mailer: QQMail 2.x
References: <20261202180556.4149260-1-zhangjiayi1014@gmail.com>
	<20261202180556.4149260-2-zhangjiayi1014@gmail.com>
	<tencent_3AE33D3111D129544DDAD431@qq.com>
In-Reply-To: <tencent_3AE33D3111D129544DDAD431@qq.com>
X-QQ-ReplyHash: 2582620389
X-BIZMAIL-ID: 16421827781661853313
X-Address-Ticket:version=;type=;ticket_id=;id_list=;display_name=;session_id=;
X-QQ-SENDSIZE: 520
Received: from qq.com (unknown [127.0.0.1])
	by smtp.qq.com (ESMTP) with SMTP
	id ; Thu, 03 Dec 2026 12:37:09 +0800 (CST)
Feedback-ID: lv:uniontech.com:qybglogicsvrgz:qybglogicsvrgz3a-1
X-QQ-XMAILINFO: Od5NkcYPf0eInu9tWCH0oKOBC1tNL00t7oHAgEMVJk25TG+a5LbZzdgg
	Z/bSV2Ahmq94NM62ck7LSH7YCDAFQgtTMtAE3NpbhTA8R0JTEMCv1s8q5QrTgd7qIlD88cy
	dhlYGNaQItjG9PXZukSAo1X+yxBiPFHj2akM31JQRlz51y6De3yB0fQMAC4gjiZBpIUKlkC
	0uhRwEfYZtt+lytTWNA0Jc3kFftp7aH3IjIFSWu7aYK5UBd+pQeUMOGIPRPm0yYxexvFdIt
	qs8HXRdX5msxJ9HIDafnt+BxcFyVKylTfFDszTIQ8ZJMTHvpTFxZhadKCqAZFy+OLycoSRa
	uZoetthFwi/JysUcWchYK0YB8dyGmXTwZJ92AWE/phwfy6ZhXUSjWlwxZe+7H7eAC4jxqXM
	AIczJ2+68EcBHLqeCgICalNi6UXRAOOI4FsIzE+/gQBad+KN5k/K5UBxAfxi54HrvFHl+tG
	VFLojlLf7SkF8wSsP8wbQD8VL1LChPdqHB3gRUEF8/HShuHNut8av53ilVyVGqarugZp4lw
	wGULchDZHYb79VE/QRDg0Yp8SAECE2wTJTakr8cu1knIae579f6ZMYwyIOZvOfkkYO/nF63
	c9KjBfxvXpH6pyiPsFqh70rdkiIEdVOnBz6n1DzwFokGtMyQCd0qfgmetKfX4Ejb1MuQvRi
	QeeYc1/blCrO1VKBwdWNRm3eM+qyxJsAMc4AXoM6EweuF8YNEfAyGzxkBvWxLocHyN9Q+EE
	2aiNQxE2EILSIc2J7LK/kqC7k6Jo0u/JXQGyq7/sWzcxzc6r8lvhAncTiZ1zCC0dTFjA/Xj
	iRSHNW64+8QAIUqhJney7ws5HfEhBwb1R0GI42tzm3Hq+SEM+mZbsFrd9GRkRhr9z2f3R85
	h7RGFt4zckCRJRY1Vct+zMeFH2Xxf2II8PNs06LtocFFoZ23iZcl9ShcitZtJcdky3U0dmb
	FfVZ5VkadZWNTEXs12oQ6TPybYkl/nQzPlRV+hssHyB86TMM94G36pOIKCGLehRGAjN6pKF
	YNlCD3JU+At20p/6aMiR7GRzvnSOB7V7zu8zpLEh2uHpTPqB3VZmhi3yXKIjtJl4eHiIhUQ
	6etiLIC/enRTizdr6XqggEovGhCfNsOZ7V3zocvYwWH4+aoJ3aYK64=
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
X-QQ-RECHKSPAM: 0

PiA+IFRoZSBrZXlib2FyZCBoYW5kbGVyIHJ1bnMgaW4gYXRvbWljIGNvbnRleHQgYW5kIGNh
bm5vdCB0YWtlIHRoZSBjb25zb2xlDQo+ID4gbG9jaywgc28ga2JkX2tleWNvZGUoKSBhbmQg
Zm5faG9sZCgpIGdldCB0aGUgdHR5IG9mIHRoZSBjb25zb2xlIHdpdGgNCj4gPiB0dHlfcG9y
dF90dHlfZ2V0KCksIHdoaWNoIHJlYWRzIHZjLT5wb3J0LnR0eSBhbmQgdGFrZXMgYSByZWZl
cmVuY2UgdW5kZXINCj4gPiB2Yy0+cG9ydC5sb2NrLiBjb25faW5zdGFsbCgpIGFuZCBjb25f
c2h1dGRvd24oKSBzZXQgYW5kIGNsZWFyDQo+ID4gdmMtPnBvcnQudHR5IGRpcmVjdGx5LCB1
bmRlciB0aGUgY29uc29sZSBsb2NrIG9ubHksIGFuZCB0aGUgcG9ydCBob2xkcw0KPiA+IG5v
IHJlZmVyZW5jZSB0byB0aGUgdHR5LiBBIHJlYWRlciBjYW4gdGhlcmVmb3JlIHJlYWQgdGhl
IHBvaW50ZXIgYmVmb3JlDQo+ID4gY29uX3NodXRkb3duKCkgY2xlYXJzIGl0IGFuZCB0YWtl
IGl0cyByZWZlcmVuY2Ugb25seSBhZnRlcg0KPiA+IHJlbGVhc2VfdHR5KCkgaGFzIGRyb3Bw
ZWQgdGhlIGxhc3Qgb25lIGFuZCB0aGUgdHR5IGhhcyBiZWVuIGZyZWVkLg0KPiA+IGtiZF9r
ZXljb2RlKCkgaGFzIGhhZCB0aGlzIHdpbmRvdyBzaW5jZSBjb21taXQgZTI1ZDQ3YTUyNjkz
ICgidnQ6DQo+ID4gc3RhYmlsaXplIHR0eSByZWZlcmVuY2UgaW4ga2JkX2tleWNvZGUgd2l0
aCB0dHlfcG9ydF90dHlfZ2V0IikgbWFkZSBpdA0KPiA+IHVzZSB0dHlfcG9ydF90dHlfZ2V0
KCkuIFdpdGggb25seSB0aGUgcHJldmlvdXMgcGF0Y2ggYXBwbGllZCwgdGhlDQo+ID4gc3l6
Ym90IHJlcHJvZHVjZXIgdHJpZ2dlcnMgaXQgaW4gZm5faG9sZCgpOg0KPiA+DQo+ID4gICBC
VUc6IEtBU0FOOiBzbGFiLXVzZS1hZnRlci1mcmVlIGluIHR0eV9wb3J0X3R0eV9nZXQrMHg2
NC8weGYwDQo+ID4gICBXcml0ZSBvZiBzaXplIDQgYXQgYWRkciBmZjExMDAwMDMwNTI5MDAw
IGJ5IHRhc2sgc3l6LWV4ZWN1dG9yNjg4LzU1MzYNCj4gPiAgIC4uLg0KPiA+ICAgIHR0eV9w
b3J0X3R0eV9nZXQrMHg2NC8weGYwIGRyaXZlcnMvdHR5L3R0eV9wb3J0LmM6MzIzDQo+ID4g
ICAgZm5faG9sZCBkcml2ZXJzL3R0eS92dC9rZXlib2FyZC5jOjUxNyBbaW5saW5lXQ0KPiA+
ICAgIGZuX2hvbGQrMHgzNy8weGMwIGRyaXZlcnMvdHR5L3Z0L2tleWJvYXJkLmM6NTEwDQo+
ID4gICAga19zcGVjKzB4ZjAvMHgxNTAgZHJpdmVycy90dHkvdnQva2V5Ym9hcmQuYzo2NTQN
Cj4gPiAgICBrYmRfa2V5Y29kZSBkcml2ZXJzL3R0eS92dC9rZXlib2FyZC5jOjE1ODAgW2lu
bGluZV0NCj4gPiAgICBrYmRfZXZlbnQrMHhlMGMvMHgxYTYwIGRyaXZlcnMvdHR5L3Z0L2tl
eWJvYXJkLmM6MTU5OA0KPiA+ICAgIC4uLg0KPiA+ICAgIHVpbnB1dF93cml0ZSsweGIyNi8w
eGZmMCBkcml2ZXJzL2lucHV0L21pc2MvdWlucHV0LmM6NjgyDQo+ID4NCj4gPiAgIEZyZWVk
IGJ5IHRhc2sgMTI3MDoNCj4gPiAgICBrZnJlZSsweDJiOS8weDU4MCBtbS9zbHViLmM6Njgw
MQ0KPiA+ICAgIHByb2Nlc3Nfb25lX3dvcmsrMHhhYmYvMHgxZTAwIGtlcm5lbC93b3JrcXVl
dWUuYzozMzk2DQo+ID4NCj4gPiAgIExhc3QgcG90ZW50aWFsbHkgcmVsYXRlZCB3b3JrIGNy
ZWF0aW9uOg0KPiA+ICAgIHJlbGVhc2VfdHR5KzB4NGNlLzB4NWMwIGRyaXZlcnMvdHR5L3R0
eV9pby5jOjE1NjYNCj4gPiAgICB0dHlfcmVsZWFzZV9zdHJ1Y3QrMHhiNy8weGUwIGRyaXZl
cnMvdHR5L3R0eV9pby5jOjE2NjUNCj4gPiAgICB0dHlfcmVsZWFzZSsweGUzYi8weDE0ODAg
ZHJpdmVycy90dHkvdHR5X2lvLmM6MTgyNQ0KPiA+DQo+ID4gVXNlIHR0eV9wb3J0X3R0eV9z
ZXQoKSBpbiBjb25faW5zdGFsbCgpIGFuZCBjb25fc2h1dGRvd24oKSwgYXMNCj4gPiB0dHlf
cG9ydF9vcGVuKCkgZG9lcyBmb3Igb3RoZXIgZHJpdmVycy4gdmMtPnBvcnQudHR5IGlzIHRo
ZW4gc2V0IGFuZA0KPiA+IGNsZWFyZWQgdW5kZXIgdmMtPnBvcnQubG9jaywgYW5kIHRoZSBw
b3J0IGhvbGRzIGEgcmVmZXJlbmNlIHRvIHRoZSB0dHkNCj4gPiBmcm9tIGluc3RhbGwgdG8g
c2h1dGRvd24uIEEgcmVhZGVyIHRoYXQgZmluZHMgdGhlIHR0eSBpbiB2Yy0+cG9ydC50dHkN
Cj4gPiB0YWtlcyBpdHMgcmVmZXJlbmNlIHdoaWxlIHRoZSBwb3J0J3MgcmVmZXJlbmNlIHN0
aWxsIGtlZXBzIHRoZSB0dHkNCj4gPiBhbGl2ZS4gVGhlIHJlZmVyZW5jZSBpcyBkcm9wcGVk
IGluIGNvbl9zaHV0ZG93bigpLCB3aGljaCByZWxlYXNlX3R0eSgpDQo+ID4gY2FsbHMgYmVm
b3JlIGl0IGRyb3BzIGl0cyBvd24gcmVmZXJlbmNlLg0KPiA+DQo+ID4gV2VudGFvIEd1YW4g
cHJvcG9zZWQgdGhlIHNhbWUgY2hhbmdlIHRvIGNvbl9pbnN0YWxsKCkgYW5kDQo+ID4gY29u
X3NodXRkb3duKCkgaW4gQXByaWw7IGl0IHJlY2VpdmVkIG5vIHJlcGx5Lg0KPiA+DQo+ID4g
Rml4ZXM6IGUyNWQ0N2E1MjY5MyAoInZ0OiBzdGFiaWxpemUgdHR5IHJlZmVyZW5jZSBpbiBr
YmRfa2V5Y29kZSB3aXRoIHR0eV9wb3J0X3R0eV9nZXQiKQ0KPiA+IFJlcG9ydGVkLWJ5OiBz
eXpib3QrMDk4Y2VmYzA5MTFjNjhkYjVkYWJAc3l6a2FsbGVyLmFwcHNwb3RtYWlsLmNvbQ0K
PiA+IENsb3NlczogaHR0cHM6Ly9zeXprYWxsZXIuYXBwc3BvdC5jb20vYnVnP2V4dGlkPTA5
OGNlZmMwOTExYzY4ZGI1ZGFiDQo+ID4gTGluazogaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcv
YWxsLzIwMjYwNDEwMDY1NTQ2LjIxMDY1OTItMS1ndWFud2VudGFvQHVuaW9udGVjaC5jb20v
DQo+ID4gQ2M6IHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmcNCj4gPiBTaWduZWQtb2ZmLWJ5OiBK
aWF5aSBaaGFuZyA8emhhbmdqaWF5aTEwMTRAZ21haWwuY29tPg0KPiA+IC0tLQ0KPiA+IEJv
dGggcGF0Y2hlcyBhcmUgbmVlZGVkIGZvciB0aGUgc3l6Ym90IHJlcG9ydDsgdGhlIHRlc3Qg
cmVzdWx0cyBhcmUNCj4gPiBiZWxvdyB0aGUgLS0tIGxpbmUgb2YgcGF0Y2ggMS8yLiBXaXRo
IGJvdGggcGF0Y2hlcyBhcHBsaWVkLCBub25lIG9mIHRoZQ0KPiA+IDcgVk1zIHRoYXQgcmFu
IHRoZSByZXByb2R1Y2VyIHJlcG9ydGVkIGFueXRoaW5nLg0KPiA+DQo+ID4gQUkgdG9vbHMg
YXNzaXN0ZWQgd2l0aCB0aGUgYW5hbHlzaXMsIHRoZSBjb2RlIGFuZCB0aGUgY2hhbmdlbG9n
Lg0KPiA+DQo+ID4gIGRyaXZlcnMvdHR5L3Z0L3Z0LmMgfCAgICA0ICsrLS0NCj4gPiAgMSBm
aWxlIGNoYW5nZWQsIDIgaW5zZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMoLSkNCj4gPg0KPiA+
IGRpZmYgLS1naXQgYS9kcml2ZXJzL3R0eS92dC92dC5jIGIvZHJpdmVycy90dHkvdnQvdnQu
Yw0KPiA+IGluZGV4IDZhNmViOGIuLjdjZmI5ZDcgMTAwNjQ0DQo+ID4gLS0tIGEvZHJpdmVy
cy90dHkvdnQvdnQuYw0KPiA+ICsrKyBiL2RyaXZlcnMvdHR5L3Z0L3Z0LmMNCj4gPiBAQCAt
Mzg3NSw3ICszODc1LDcgQEAgc3RhdGljIGludCBjb25faW5zdGFsbChzdHJ1Y3QgdHR5X2Ry
aXZlciAqZHJpdmVyLCBzdHJ1Y3QgdHR5X3N0cnVjdCAqdHR5KQ0KPiA+ICAgcmV0dXJuIHJl
dDsNCj4gPiANCj4gPiAgIHR0eS0+ZHJpdmVyX2RhdGEgPSB2YzsNCj4gPiAtIHZjLT5wb3J0
LnR0eSA9IHR0eTsNCj4gPiArIHR0eV9wb3J0X3R0eV9zZXQoJnZjLT5wb3J0LCB0dHkpOw0K
PiA+ICAgdHR5X3BvcnRfZ2V0KCZ2Yy0+cG9ydCk7DQo+ID4gDQo+ID4gICBpZiAoIXR0eS0+
d2luc2l6ZS53c19yb3cgJiYgIXR0eS0+d2luc2l6ZS53c19jb2wpIHsNCj4gPiBAQCAtMzkw
OCw3ICszOTA4LDcgQEAgc3RhdGljIHZvaWQgY29uX3NodXRkb3duKHN0cnVjdCB0dHlfc3Ry
dWN0ICp0dHkpDQo+ID4gICBCVUdfT04odmMgPT0gTlVMTCk7DQo+ID4gDQo+ID4gICBndWFy
ZChjb25zb2xlX2xvY2spKCk7DQo+ID4gLSB2Yy0+cG9ydC50dHkgPSBOVUxMOw0KPiA+ICsg
dHR5X3BvcnRfdHR5X3NldCgmdmMtPnBvcnQsIE5VTEwpOw0KPiA+ICB9DQo+ID4gDQo+ID4g
IHN0YXRpYyB2b2lkIGNvbl9jbGVhbnVwKHN0cnVjdCB0dHlfc3RydWN0ICp0dHkpDQo+ID4g
LS0NCj4gPiAyLjUzLjANCj4gDQo+IFJldmlld2QtYnk6IFdlbnRhbyBHdWFuIDxndWFud2Vu
dGFvQHVuaW9udGVjaC5jb20+DQo+IA0KPiBCZXN0IFJlZ2FyZHMNCj4gV2VudGFvIEd1YW4N
Cg0KU29ycnksIGxhc3QgbWFpbCBoZXJlIGlzIGEgdHlwbyAoUmV2aWV3ZC0+IFJldmlld2Vk
KS4NClJldmlld2VkLWJ5OiBXZW50YW8gR3VhbiA8Z3VhbndlbnRhb0B1bmlvbnRlY2guY29t
Pg0KDQpCZXN0IFJlZ2FyZHMNCldlbnRhbyBHdWFu

