Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798495134;
	b=GZRetPfZrJWD9vSDX113mbnIjxrQMRSrdN4jSkGtyztKqlXbAnzNVjv4AIehtlsTDnF/
	 GoggbwsDVSXywR7av84KxA75ckM5rBBAnqv85A3mfVkkVMAlV4S1JvSS/IakRByHWxOmL
	 3xYKWpoMHs9QxrYRycCEimdcn3iROnnHQ1EpdGl5uHs8phaeCG3bQh+83zEH6WGpe7OQ/
	 eizz4t8LbPIBRktBLVkBN3pm25VFDXIFwK+7lnwNl+VAfwrs5X03gGMF4B+pIEvDqDPJL
	 c9tmXl2BwtFrhYvi5jsvQ2vLMv59jKBuRR7ZAvrvTxHHuYbKn1klLAGXwISPHRRBObw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798495134;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=6NQi9LOPxbXAde5IpSDfg2rNFjT6WV7KP+/4nVXIelk=;
	b=uL/flJbOqmIWPdL54KH1zbbSQes8xS/gdfU16L7kRgAANMoZqVd1jO5BZTGKiWoeVTS5
	 A/2DQ3BW6o7aq8emEo5XrRbe+Ff75ONPay4139iARYZ19RiPaIyIX+iTO+8WIAOXWxt4O
	 +h5eB1y3yE5vc44AlJg8Gct0rb7lkvbu5qZo63qOCfiIEBCXhtaLR2pCxmtcOVd9KzBLg
	 /Qau6JYjpWU4tMxsOstMymBmIrl7cvfhSupYLSXMU3vKpCiN9rntWsO7kz+TtM4oyuQcX
	 YbwGvY2zRcsb9AtDBbqMT0Svw8k+KaVTOqZdMN8Skpm2QV2HzAj/l0Y4BjhUist2FMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qgrcmEpQ;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78456606A31F
	for <linux-nilfs@vger.kernel.org>; Mon, 28 Dec 2026 21:58:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78456606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qgrcmEpQ
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-86649c36fa0so5242728a34.0
        for <linux-nilfs@vger.kernel.org>; Mon, 28 Dec 2026 13:58:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798495133; x=1799099933; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6NQi9LOPxbXAde5IpSDfg2rNFjT6WV7KP+/4nVXIelk=;
        b=qgrcmEpQiYfnJrcznVuNrC4JYmsukLGrmBhAurYfSsjQZx2Mcsi0Mpe6efyMERWKTC
         +ZsYu4WjYsVuKN+WWnrG0udYMLOs+0fBN4DXtlF1D+Wlyl6xOOyA+VLv0WTd1hPL4vYQ
         8iMFYlwcYYj0djJBOhtKtFCWEtnw/48DPWmlRjkSNI2g8F+3YOZH3i3EyC2vXehZO6Dk
         QgrY/F2HaTELI5z1IKruijhH82y43UVl/foXVGJW/XiKC3GLyy+S26x51EkEtl1AWJTv
         sj9zrqupJiYx7cSxA3cUD5pxjwadMScyTxTEygNjR2wz4CqXOIp2AqX5waaozxUJ8GMG
         91dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798495133; x=1799099933;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6NQi9LOPxbXAde5IpSDfg2rNFjT6WV7KP+/4nVXIelk=;
        b=z/LKmz8wJ02jfiCKMphxEXSng02Mc4F9uPsfdtyN2T4vfOGBEPIPFLp5BZrGd5lnD4
         PILdK2ALYyVAxPmOaMXX+Ymcwo7GLAFWKFw8Nrs9jUTWUPhoJr0dDa78ee/GYhkcWyUm
         bnrBRhVojbNAkZpZ1g0hnt9Czffw1pkKBQVc749AiOkKRywVwNdUIui/nj8Rrsny626l
         lFdJQ/Wsil4n4WDONIrDPRZHon6CIDx/tNLZUlt3iEBQZVPY4MjBIMY7tU4inHQfBqI4
         6INtaoiZnRmGXhCY1onXQ8U5uUID28bOvBAyi3aDO8HaoTTyQcLEG4uVJ+FOi6VWX2fT
         z4wQ==
X-Gm-Message-State: AB4q+uF33NHIaw+PVqWHJQdiw86zntX5Covb/RDPNIArMR94DRiP7G+p
	dGBqQIR5cNLc+sVFRAOlKi3b0Y7pjRQPESNDDsONkIyhicZA+liPf9cU
X-Gm-Gg: AZFdTZeMWmAlLoGSz3TaWcQTdgB0PQRoaSfibvdR1hhIk7oOCAxIT8KjdDTAvGah1IL
	rxcXgpgzYAVtA45hzEWXaXdYxVobLUDMouVF6H1INQm4LCQlRxmGLhuESNoAA5W/iYUVLxo5u5m
	u7WBeCZBbltzXZafiYY+0LjI58u5SNW0u97+Ud9SU9ayIKZ7uwTPw/1whGNPNL4ZL36I1+QAFTl
	iJn5SBfy2rD7psLrhW7MNKJUNe5YWVW8N5sz7eL+LC1YYkBEi/2hVQcsLJ77L09geVvi7RciYsx
	AjngZGchDvy0lvUKZp7LKeQN5/S25nZuR+d43FFIg4V44BLWpiqeZqGQKroxSRGk1vMooHQ6sWZ
	Yxgup+j1tIpgthaLl1qXil4zvEGE4O1NzJeYGFudCPu0Lk03oBIUjYA9mGtM8w6RG221B3KdowW
	yidePHaTtRy7pkYlR0y/LoUaUR95enVtsURWQpJtmNVsmvEBlUz82fGlaXkqz4jHvJPtWD5/vBf
	gbOX0KTtvat+TsQFnK4gcXmPz50UZu380bMLdE7WkJ9SAqluynKdAO1gqCGFanCYRXWsDfbM8ZL
	pmgwUZKOdLg00ZJl8DssiDXrPv1Kf/S6gFSGPlKEU9Iqc77dqPdkLRqNSGp1QdcPtNln/WfPB2e
	oOS0lo9gwEsHkJO4KM7ScouLzUMAmBanpTLZZ09EhZwA/mVG+gAeS6wKeGIbCw2EIS+IZoA==
X-Received: by 2002:a05:6830:6414:b0:866:5912:bee with SMTP id 46e09a7af769-8667b3f1e9fmr14857604a34.19.1798495133457;
        Mon, 28 Dec 2026 13:58:53 -0800 (PST)
Received: from localhost.localdomain ([2605:59c0:aa3a:da08:c107:e8cc:b58e:1bdb])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665512736dsm26291259a34.22.2026.12.28.13.58.51
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 28 Dec 2026 13:58:53 -0800 (PST)
From: Cole Zill <coleazill@gmail.com>
To: Ryusuke Konishi <konishi.ryusuke@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>
Cc: linux-nilfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+dab3cb93879bd14d4b65@syzkaller.appspotmail.com,
	Cole Zill <coleazill@gmail.com>
Subject: [PATCH v2] nilfs2: fix link count warning in nilfs_rename()
Date: Mon, 28 Dec 2026 15:58:46 -0600
Message-ID: <20261228215846.69192-1-coleazill@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: linux-nilfs@vger.kernel.org
List-Id: <linux-nilfs.vger.kernel.org>
List-Post: <mailto:linux-nilfs@vger.kernel.org>
List-Help: <mailto:linux-nilfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nilfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nilfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nilfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

When nilfs_rename() overwrites an existing target inode, it calls
drop_nlink(new_inode) without checking new_inode->i_nlink. On a volume
mounted synchronously (MS_SYNCHRONOUS | MS_DIRSYNC), if an earlier
nilfs_rename() fails in nilfs_transaction_commit() (for example when a
fatal signal causes nilfs_segctor_sync() to return -EINTR),
new_inode->i_nlink has already been dropped to 0 in memory while
vfs_rename() skips d_move(), so the target dentry still points to the
same inode. A subsequent rename over that target then enters
nilfs_rename() with new_inode->i_nlink == 0, triggering
WARN_ON(inode->i_nlink == 0) in drop_nlink() and underflowing i_nlink.

A corrupted filesystem image where the target inode already has an
inconsistent link count (0 for a non-directory, or less than 2 for an
empty directory) can hit the same warning and underflow.

Follow the same pattern as nilfs_rmdir() for directory targets by
warning with nilfs_warn() when new_inode->i_nlink != 2 and using
clear_nlink(new_inode). For non-directory targets, warn with
nilfs_warn() and skip drop_nlink() when new_inode->i_nlink is 0.
Note that this is hardening to avoid the warning and link-count
underflow; fully resolving the in-memory inode and dentry cache
inconsistency after a failed synchronous rename is a larger change.

Reported-by: syzbot+dab3cb93879bd14d4b65@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=dab3cb93879bd14d4b65
Fixes: d25006523d0b ("nilfs2: pathname operations")
Signed-off-by: Cole Zill <coleazill@gmail.com>
---
Changes in v2:
- Also check new_inode->i_nlink == 0 for non-directory targets and warn
  instead of calling drop_nlink(), as suggested by Viacheslav Dubeyko.
- Rework the commit message to describe the failed synchronous rename
  race as the primary trigger and note that this change is hardening.

Link: https://lore.kernel.org/linux-nilfs/20261226210502.37797-1-coleazill@gmail.com/ [v1]
 fs/nilfs2/namei.c | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/fs/nilfs2/namei.c b/fs/nilfs2/namei.c
index 4a65f37533..278e89235e 100644
--- a/fs/nilfs2/namei.c
+++ b/fs/nilfs2/namei.c
@@ -419,9 +419,20 @@ static int nilfs_rename(const struct mnt_idmap *idmap,
 			goto out_dir;
 		nilfs_mark_inode_dirty(new_dir);
 		inode_set_ctime_current(new_inode);
-		if (old_is_dir)
+		if (old_is_dir) {
+			if (unlikely(new_inode->i_nlink != 2))
+				nilfs_warn(new_dir->i_sb,
+					   "inconsistent empty directory link count %u (ino=%llu)",
+					   new_inode->i_nlink,
+					   (unsigned long long)new_inode->i_ino);
+			clear_nlink(new_inode);
+		} else if (unlikely(!new_inode->i_nlink)) {
+			nilfs_warn(new_dir->i_sb,
+				   "renaming over nonexistent file (ino=%llu)",
+				   (unsigned long long)new_inode->i_ino);
+		} else {
 			drop_nlink(new_inode);
-		drop_nlink(new_inode);
+		}
 		nilfs_mark_inode_dirty(new_inode);
 	} else {
 		err = nilfs_add_link(new_dentry, old_inode);
-- 
2.54.0 (Apple Git-157)

