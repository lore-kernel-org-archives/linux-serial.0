Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798634016;
	b=WuygL3QP4qXP87aZXk6vsit+ahK8yfKXUVZqJssDJllRJ/TzR5xP+7vq1ZTK7t8du9ru
	 Z7827OasAyuVxZEcYm1TqkMnhemLoOwmCd/xVFk0558xwVhtyqTZaxslWIb+x37SfH+63
	 1njN2AjM1F4iCTRBPOIPDOOX4HGoKPHicJ9FlvzcAiZC6lRj3H+VqGsxP+69GasOLJcD+
	 QZZJtD+wfMwT4LHKRVq34XgeI6Lp8/MKDzOFguMWVMOznh68cYzdcKCYwRRNGN+XiXL64
	 urnXBU/a7H/YdvsNpepawos++qGExjud9h57AtOebIbc+6Lr21SAONFBExyAUjX9fhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798634016;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=7atWYEMqrqe9foP07S6UbPXrj9h0PajjrR0z34aDsNw=;
	b=mL8JtiLDppy4RAHxKDEKVqiz4s4xzOiFH2qWM3xMk/K+/O1MlI+JEnSZiBCLtiBfosZ6
	 iPPZO2uLRE/jyoyOVRGW1aTqfXhH+CwQI7bwkhjpnJDqG3TI+wAs8pmfUiqNT8xKVpmbD
	 RMhkp4eS03R3XzqnTFRzDZalfFZcrbU4wyOg9kGJs5BaL+jCOmNPw5HS/uk4cgQYu0AE4
	 3SXew+23qjM0wd9Bc56UGAfwjRaSrwGX1aPrs7gsUVI37q8tX75SDfdIvQbyQr/z593Vn
	 guoAjTZ15nS+joGPEM8vpRznDzE8LX1O5ytpgd6dADPf6e6TGbdgvD+BmoXMMuneOLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 793C4606A683
	for <linux-serial@vger.kernel.org>; Wed, 30 Dec 2026 12:33:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 793C4606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-5804260511fso6896483b6e.1
        for <linux-serial@vger.kernel.org>; Wed, 30 Dec 2026 04:33:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798634015; x=1799238815;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7atWYEMqrqe9foP07S6UbPXrj9h0PajjrR0z34aDsNw=;
        b=VAZ7+WVzGDKlAhYDwhgIAbkai8+YYaB8apmBLXi32xswQVgHR7DFSxkuOG7d5YoGkD
         58Cnea4d0/ll7KkzDWD+SPAnbJZG00b3UOWPhknmNDwlz/pxa82lzLp2Fq777yzcik5z
         U/LQTlRigi+Uu5KYvY4Yqcx6nadN/P4+BIdlg8kyrHYVXlDXeu9kA8y9TukxjdZNmxS0
         kjBIFe/Rti1l9Fgq3Rl4XjpRhwNHqFA1+9He7CRVdncPgg7DaAx4T8y/G2FYfL7JZ5yy
         g0BLSOxyNkVfSeo9IBy4xmCI7VrnElTc+uW7jp3lbDOJzPfqET9wzDQUmgtwquIv1rda
         80OQ==
X-Forwarded-Encrypted: i=1; AL+hErEDeui/cINI6WZ6PIaP5MzOq7VWJE3eeuEkNZ9pd9/Q7k9axNuU2aQyT/8EYogcVAPCGZaNevAdN/bQByo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFj9YrE04rbyf77bGt2fTaEMHZD42iT31sM165lF9d7KBnDt2GB
	I0bXhU6GGEffJN6Nlvcs1WscWQNKdSMd2SuLbefj5mswmIcC9lxXOWhBU1bItF+JXCUW0fETkT/
	XTY3r8Iz3RKjGal/L5tUb5iiGQVCEgiLNz1a4B3fqDNKZv+doS4UK8Zkkir4=
X-Mailing-List: linux-serial@vger.kernel.org
List-Id: <linux-serial.vger.kernel.org>
List-Post: <mailto:linux-serial@vger.kernel.org>
List-Help: <mailto:linux-serial+help@vger.kernel.org>
List-Subscribe: <mailto:linux-serial+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-serial+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-serial+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:5395:b0:53c:7298:3591 with SMTP id
 5614622812f47-589a04966fcmr22286600b6e.1.1798634015609; Wed, 30 Dec 2026
 04:33:35 -0800 (PST)
Date: Wed, 30 Dec 2026 04:33:35 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b34fa1f.2bb10d91.2b21c9.0277.GAE@google.com>
Subject: [syzbot] Monthly serial report (Dec 2026)
From: syzbot <syzbot+listec893f07133178a1b3a9@syzkaller.appspotmail.com>
To: gregkh@linuxfoundation.org, linux-kernel@vger.kernel.org, 
	linux-serial@vger.kernel.org, syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

Hello serial maintainers/developers,

This is a 31-day syzbot report for the serial subsystem.
All related reports/information can be found at:
https://syzkaller.appspot.com/upstream/s/serial

During the period, 1 new issues were detected and 3 were fixed.
In total, 5 issues are still open and 56 have already been fixed.
There are also 2 low-priority issues.

Some of the still happening issues:

Ref Crashes Repro Title
<1> 3897    Yes   KMSAN: uninit-value in n_tty_receive_buf_standard
                  https://syzkaller.appspot.com/bug?extid=559c7fe4b8bac56d38c2
<2> 4       Yes   memory leak in gsm_activate_mux
                  https://syzkaller.appspot.com/bug?extid=b5d1f455d385b2c7da3c
<3> 3       No    KMSAN: uninit-value in n_tty_lookahead_flow_ctrl (3)
                  https://syzkaller.appspot.com/bug?extid=a580c604e6bcb6ca4001

---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

To disable reminders for individual bugs, reply with the following command:
#syz set <Ref> no-reminders

To change bug's subsystems, reply with:
#syz set <Ref> subsystems: new-subsystem

You may send multiple commands in a single email message.
