Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798101479;
	b=ox4Gr01XPeJ/jOrbk/Cvo/kWKKpVvA6SN21Ju9x/ZPu77Xj5ple/FQ8uRqDrSx8s0b6E
	 A52lj7PEowGbnbb8DCaXZVjFvcsX5+p/1plIM8xB02VogiScvNLKoVhjnwwlJb+kmdfDX
	 siAc8SDmV7+Cc7yxMMkAwKfwqIs61OHCujWwL38SNY1HL8qURGuzj91jM8B4ENf9oU+RM
	 C6sUgnYGfDvyBmVwFMnwUB1Fy2kFremDi8qi4YZipoBM9aVv4189jz9qinLUshsVdd+r1
	 VFv47bg+WPIGGPoVXasN+bq7Jo6Peg+NpBXf/mAxgTYXuc1noxpFkyLWKcuNGxn5lDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798101479;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4TV7jJyJVXwduXckhxGhuREq7kv2jH9N26hPBEdn1NE=;
	b=XAdYLtjdQPLxWaTI86DyEL9xdbliZGuOCQJMt94U4sugLGoIPUQ9BiL6levpNvXrSHq9
	 Log9okQ+gUYw2+fkKzjMyCmwoeEfiuJZlWPUY9siNaEv97vqDeqKB/pNJtfZ4ukgzlkS8
	 xTV0/U3DBqCIuZHY/FRe8Gpq/7rv/Ho1HWCyiBipWRawUjBN2om/sAiGvRuYaUHd/Eew1
	 i3GslyKtG//jdg9jkNx6SrprtFO0DnLB0p8MkcLkUyl2JXdbP0pf3akw1KRtW1D0oj9dC
	 nHWVpxP254xM7y61XiuQyNT+CHDTpGHPAQ5sYIajAj2lHofJBo3FunAWqb8IEMZLOow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nl4rQj04;
	arc=none smtp.remote-ip=74.125.227.131
Received: from mail-pj2-f3.google.com (mail-pj2-f3.google.com [74.125.227.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCC77606A322
	for <linux-serial@vger.kernel.org>; Thu, 24 Dec 2026 08:37:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCC77606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nl4rQj04
Received: by mail-pj2-f3.google.com with SMTP id 98e67ed59e1d1-3b8b7405d17so973195a91.0
        for <linux-serial@vger.kernel.org>; Thu, 24 Dec 2026 00:37:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798101478; x=1798706278; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4TV7jJyJVXwduXckhxGhuREq7kv2jH9N26hPBEdn1NE=;
        b=nl4rQj04Io5zqkO8Cg87EXawr14p42jFdtmWcRZBYX1kv3bSvJNYe53HKOeaMyfL/M
         vme/ZFhEuCT5hE70QPU6dqIj03+cp2KJtNWNH1etJozStta09V625Gz8hvAu9VV2q2WM
         IA7Ei7XBAuC2HKeAtaSMVNyKmuS4fYylUxplxCXl/f53ZeBahnEde0iR816hKVdsrmcx
         lv+Un+xvT5Ppy5s2lZSZ9/jfyaA94V8waO4gI552Or7KFS9dqSDYNsQICHQkjejSE0IB
         gHFfNhyn3ADNwTaKGUb0QQ9iPpVnQpu1ueEFHFfi/Tfb29VaCsYchgdEy8/4Lh1/XpKS
         uTLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798101478; x=1798706278;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4TV7jJyJVXwduXckhxGhuREq7kv2jH9N26hPBEdn1NE=;
        b=cYvqFbrI8g6K42u6/j4oe4Yz2Wzd456umrDpp1farXoYZgHK4iY4OyG329Xv4B2EwI
         zda+xCMM5elGRFrpY3fIpyslKywMZdwWo212C+HKrHrXlIwbsUqtoCegNPNyxgcBurFm
         AXBEkboX6fXKJA1uDMpWK1ulnj/LviqfqLobT1fVADtPCf2kobLD/iwJqZ5t5MHYQUWe
         PVEZawvizziep1DS2hS96oqlVjwRr9OtoOyXL4FYSQ/vpDnPc58IY/I0zbvTcOZ7ehbD
         f3I3T+HShC3yLCXLM4GwNiJcl3mE3xNJEa4Fee9Y6VxtWx8u0hHLcYfkV+B/i++a11kn
         IhBQ==
X-Forwarded-Encrypted: i=1; AL+hErFL9mqopKBYQImbblJDgNBe8pxio0TUZdA1uZaKxYUhvX7A7AJ850qYUCfyDorzoKgXGEthTGqQTuAnKPM=@vger.kernel.org
X-Gm-Message-State: AB4q+uE2h7CNmNe7dkTWiBjUVJMHjfZTCOFMxWBESYU2HjQXKdateg4N
	Wu2YdeD3o4oFrPZChRQRm6QLLoVUvif7licWRQiPiujKkQ1v9tYd95KE
X-Gm-Gg: AZFdTZfNP2wGqjCM8Qftz6rhthhDHD/hqu3ldETxC2u1B/Rqbis1JZLFqqPL2bhEJRk
	nH7r1jakJnFOIYsga4ZXAZBmCtxWyGHMLxWWESsSsQalrEoTe1YM/2v5HfkPmZyNrRQdtZ7NjNX
	ZdMPrq79osQ8FS5kr06neZYl2YU8kINoFA9rd+2rLbV5eGhAA7kVI9BwuxnK/SoQu029oNgIjdr
	exfxc224gslLcvavJ9sL/aa+R5rgIgOTNtrX/EVHa5E5w17xzTVeKJfkDf6CelZQdjUHMtxj6gy
	fhjZTicQzxvFORjZR4LoWpbtPo31CNMXzRxCce2hzTrC8xZCAjTNUIb/+W3TLCiL3jlxTRSaw7a
	CIvTQsF6YGWGcO1m/05ciV/bD+bAdignlNaopxpSiMKfWiLdv9UiRKgSbrj0NL4p56T506mkZI4
	2UqBzG49icgFWkD04E6EgmzO+T7qOn3NIPchcMu8nJRxdKKN2ju6GOk7xS3EQBqO4E/nBzzt7nz
	2ta6MVXnV1+7DM5ytAU4Gxpbuwa37X+NL0bbScWAISJd5XPOrLbe6YAGVtQLGhqbmVRm5oqzuMm
	kjl9DhSm84PPrGyFdM++8vzy4AvHzNFdQ7kV4V+T7XPXtcmI+UyxYT7ycLkLsK3T7CH0F21eK8z
	MGM5nXvWKqYeU8nyL04ZqPdFlofSV5jSraa5qV2vI+tHjKik3idxZJRZg1ZVYc/Xtccvq4wVDwN
	ZOcLDwl9rnrQIFOwAS04087uIcmWT7rGKZ5Z+gDRXO
X-Received: by 2002:a17:90b:3c02:b0:3b9:736f:d6ed with SMTP id 98e67ed59e1d1-3bbbaed25acmr5672402a91.2.1798101478011;
        Thu, 24 Dec 2026 00:37:58 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba0b0f367sm17623786a91.4.2026.12.24.00.37.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 00:37:57 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Jeff Layton <jlayton@kernel.org>,
	Chuck Lever <cel@kernel.org>
Cc: Alexander Mikhalitsyn <alex@amutable.com>,
	Jan Kara <jack@suse.cz>,
	Alexander Aring <alex.aring@gmail.com>,
	Amir Goldstein <amir73il@gmail.com>,
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>,
	Jason Wang <jasowangio@gmail.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	linux-fsdevel@vger.kernel.org,
	linux-serial@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Hungyu Lin <dennylin0707@gmail.com>
Subject: [PATCH v3] fcntl: store the thread group's pid as the file owner
Date: Thu, 24 Dec 2026 08:37:26 +0000
Message-ID: <20261224083726.13969-1-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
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

F_SETOWN accepts the ID of any thread and stores it as PIDTYPE_TGID,
and F_NOTIFY and F_SETLEASE store task_pid(current) as PIDTYPE_TGID.
Signals then go to the whole process, but the owner is still that
thread:

  thread 2 (not the leader)          thread 1 (the leader)
  fcntl(fd, F_SETLEASE, F_RDLCK)
                                     fcntl(fd, F_GETOWN)
                                       returns 0
  pthread_exit()
                                     another process opens the file
                                     for writing: the lease is broken,
                                     no SIGIO

Since commit cc4a3f885e8f ("fcntl: make F_GETOWN(EX) return 0 on dead
owner task"), f_getown() and f_getown_ex() report the owner only if
pid_task(pid, pid_type) finds a task. For PIDTYPE_TGID this finds a
task only when the pid is a thread group ID. So F_GETOWN, F_GETOWN_EX
and SIOCGPGRP return 0 for such an owner, which says that no signal
will be sent. But send_sigio() and send_sigurg() look a PIDTYPE_TGID
owner up with PIDTYPE_PID and keep sending signals to the process.
Once that thread exits, send_sigio() finds no task, and the process
gets no more signals from the file although the lease or the dnotify
watch is still in place.

Store the thread group's pid instead. f_setown() replaces the pid of a
thread with the pid of its thread group, and so does f_setown_ex() for
F_OWNER_PID. F_NOTIFY, F_SETLEASE, tty and tun use task_tgid(current).
Commit 019191342fec ("signal: Use PIDTYPE_TGID to clearly store where
file signals will be sent") already noted that task_tgid would be
appropriate here.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Fixes: cc4a3f885e8f ("fcntl: make F_GETOWN(EX) return 0 on dead owner task")
Cc: stable@vger.kernel.org
Suggested-by: Alexander Mikhalitsyn <alex@amutable.com>
Reviewed-by: Pavel Tikhomirov <ptikhomirov@virtuozzo.com>
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
Changes in v3:
- F_SETOWN_EX(F_OWNER_PID) with the ID of a thread now uses the pid of
  its thread group, as F_SETOWN does, instead of failing with -EINVAL
  (Pavel)
- Link to v2: https://lore.kernel.org/r/20261218103344.46366-1-dennylin0707@gmail.com

Changes in v2:
- Store the thread group's pid when the owner is set, instead of changing
  the lookup in F_GETOWN(EX) (Alexander)
- F_SETOWN_EX(F_OWNER_PID) with the ID of a thread that is not a thread
  group leader now fails with -EINVAL
- Link to v1: https://lore.kernel.org/r/20261209112917.29044-1-dennylin0707@gmail.com

 drivers/net/tun.c           |  2 +-
 drivers/tty/tty_io.c        |  2 +-
 fs/fcntl.c                  | 24 ++++++++++++++++++++++--
 fs/locks.c                  |  2 +-
 fs/notify/dnotify/dnotify.c |  2 +-
 5 files changed, 26 insertions(+), 6 deletions(-)

diff --git a/drivers/net/tun.c b/drivers/net/tun.c
index b381e5c194f9..94709e42b400 100644
--- a/drivers/net/tun.c
+++ b/drivers/net/tun.c
@@ -3625,7 +3625,7 @@ static int tun_chr_fasync(int fd, struct file *file, int on)
 		goto out;
 
 	if (on) {
-		__f_setown(file, task_pid(current), PIDTYPE_TGID, 0);
+		__f_setown(file, task_tgid(current), PIDTYPE_TGID, 0);
 		tfile->flags |= TUN_FASYNC;
 	} else
 		tfile->flags &= ~TUN_FASYNC;
diff --git a/drivers/tty/tty_io.c b/drivers/tty/tty_io.c
index 71db0a15b298..3db4f5d8b19e 100644
--- a/drivers/tty/tty_io.c
+++ b/drivers/tty/tty_io.c
@@ -2224,7 +2224,7 @@ static int __tty_fasync(int fd, struct file *filp, int on)
 			pid = tty->ctrl.pgrp;
 			type = PIDTYPE_PGID;
 		} else {
-			pid = task_pid(current);
+			pid = task_tgid(current);
 			type = PIDTYPE_TGID;
 		}
 		get_pid(pid);
diff --git a/fs/fcntl.c b/fs/fcntl.c
index d83c3f929bc6..4ee4656a141b 100644
--- a/fs/fcntl.c
+++ b/fs/fcntl.c
@@ -150,6 +150,21 @@ void __f_setown(struct file *filp, struct pid *pid, enum pid_type type,
 }
 EXPORT_SYMBOL(__f_setown);
 
+/*
+ * F_SETOWN and SIOCSPGRP name a process, but have always accepted the ID of
+ * any of its threads. Use the thread group's pid instead, so that the owner
+ * stays valid for as long as the process lives, and F_GETOWN reports the
+ * process ID.
+ *
+ * Must be called under rcu_read_lock().
+ */
+static struct pid *f_owner_tgid(struct pid *pid)
+{
+	struct task_struct *task = pid_task(pid, PIDTYPE_PID);
+
+	return task ? task_tgid(task) : pid;
+}
+
 int f_setown(struct file *filp, int who, int force)
 {
 	enum pid_type type;
@@ -177,6 +192,8 @@ int f_setown(struct file *filp, int who, int force)
 		pid = find_vpid(who);
 		if (!pid)
 			ret = -ESRCH;
+		else if (type == PIDTYPE_TGID)
+			pid = f_owner_tgid(pid);
 	}
 
 	if (!ret)
@@ -250,8 +267,11 @@ static int f_setown_ex(struct file *filp, unsigned long arg)
 	pid = find_vpid(owner.pid);
 	if (owner.pid && !pid)
 		ret = -ESRCH;
-	else
-		 __f_setown(filp, pid, type, 1);
+	else if (pid && type == PIDTYPE_TGID)
+		pid = f_owner_tgid(pid);
+
+	if (!ret)
+		__f_setown(filp, pid, type, 1);
 	rcu_read_unlock();
 
 	return ret;
diff --git a/fs/locks.c b/fs/locks.c
index 9968ad600756..b00e4d81a5b6 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -592,7 +592,7 @@ lease_setup(struct file_lease *fl, void **priv)
 	if (!fasync_insert_entry(fa->fa_fd, filp, &fl->fl_fasync, fa))
 		*priv = NULL;
 
-	__f_setown(filp, task_pid(current), PIDTYPE_TGID, 0);
+	__f_setown(filp, task_tgid(current), PIDTYPE_TGID, 0);
 }
 
 /**
diff --git a/fs/notify/dnotify/dnotify.c b/fs/notify/dnotify/dnotify.c
index 9fb73bafd41d..862960cd0cec 100644
--- a/fs/notify/dnotify/dnotify.c
+++ b/fs/notify/dnotify/dnotify.c
@@ -366,7 +366,7 @@ int fcntl_dirnotify(int fd, struct file *filp, unsigned int arg)
 		goto out;
 	}
 
-	__f_setown(filp, task_pid(current), PIDTYPE_TGID, 0);
+	__f_setown(filp, task_tgid(current), PIDTYPE_TGID, 0);
 
 	error = attach_dn(dn, dn_mark, id, fd, filp, mask);
 	/* !error means that we attached the dn to the dn_mark, so don't free it */
-- 
2.43.0

