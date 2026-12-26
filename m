Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798319107;
	b=C5zXpVw6AMqhh1UxmIyrBttsI/7Mv+wUYAQmVDKB92BrAAjmI7ZKPy8xFYe3aeorbNfW
	 9TRTCJS5Ls0oBghDfojdMJVco+Qz58772lKp6BgD3fJ/Cdnuw3jhmmbdJC+kdopY01Br0
	 hpWrQtUay9XTSG+R2wMnWi5GihgjEewT99Ev6eUwB28ZpEZtym2sLeYdKdIC3qkF/VM8r
	 OzishhMl/pP57yVxQqOgcI5dA4qN75QU5cUyS3x/PmfiICpWe5xxspVMTxaFEelRaUXeg
	 CP0YvPeVv1hdT7B8c4PwC9ep4CLOaX6lJxTor83Xe3QCAI02FmM3nwQrsSgAJLZtpXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798319107;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=b0lPHcH6zlbhjgH7DQG4IUnuLHJA+/OeIwsL6jzZwjA=;
	b=lmCwB8FU7tinDEOI4cotYry7X6+lN9hWPZ+Go38hzmso3cyLDMo1I+E9wLmPuqcSrr39
	 vpo3WqhRTjljzzLmQSPvUGZfrU3Jqr3Ex/J7VTRaEueOhlSBLcte/phDEXOWzfpH1vOqX
	 asPF5rsMKn8+3mea7KUDnLO1mInty+HmyEs2U77iIO6/fyj0vE/9nBApEYLIY//0H7NHr
	 n8bkTom+0uOoqb+cU7n3tzv9MnV+h/72hbvdlYDZcS3v6Ote1KGaiA/6Tk/YL18PvML+K
	 B/7vyphE2ie19wCgdweDaX878Y3gA6FBg9CcnVKv4hz1298q2p9ogoou3znH0vyq94Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k06Mpq7H;
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F2B9606A31A
	for <linux-nilfs@vger.kernel.org>; Sat, 26 Dec 2026 21:05:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F2B9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k06Mpq7H
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-8665653f0b6so2986993a34.1
        for <linux-nilfs@vger.kernel.org>; Sat, 26 Dec 2026 13:05:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798319106; x=1798923906; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=b0lPHcH6zlbhjgH7DQG4IUnuLHJA+/OeIwsL6jzZwjA=;
        b=k06Mpq7HsPgxPTU7hVfrrKPWm4ujXdiJWq650oXiEYcw1t24VDAdQTXYgwdyGeDvM4
         Jkogn6W00lAWe93oZtQLPddRrT7DbILOgt3N5JnEPps75EwJ5uDxt7eaZwHpFb6uZQUe
         gtTxuQ8XjFQAnQffbvM9opajdMldxzV1Vd18uhJS1uHkAupQLbSjZqCFUzEXKdfcPHuV
         Iy/0ywYPBppseH720Pk0i4v2+riHr7Fy+HEMmvxYGMzMNEHQzavRXlM+b7mXI+P0ojGf
         O1QZ4UrjhuSofu+9ZMkcJ8Aw+1ujjMKAj5a1xI83vA3McIRrp9qlgzd7crQQp6cJus4l
         V4Bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798319106; x=1798923906;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b0lPHcH6zlbhjgH7DQG4IUnuLHJA+/OeIwsL6jzZwjA=;
        b=GCQS7gy5Vi8xYigKXJP6xcwkWzL89VOgDTL4nRsJDXhYzZiohtkfwR+ktEigaElSvc
         siAVMrRJzNxqyoncAknHNy2tKk3R3D0gkWtHvOJuD1b0bMnDb/rzqbeWwb98cV7pl+e6
         UlBLgsCF503WZfqI3asmFOr8WQRnG+ipYokRCLrrLKd0w+/vNfuPWgh9fa85jqv4WeK/
         A7wPomhjBiP3yt24AKfolmDRmt1OSd7pDWW4k3h3IsVjaiMB1icWRDwVFDvs/L3ooXMu
         TAHWUSDERUKKCnO/ElCHdEaewMY1zVQWoPoZPd8Ye+A3YEcGCO+6WNiSuAks7qDtmKF/
         4HiQ==
X-Gm-Message-State: AB4q+uEZoBcMRdEDSsXL+CsVKmdnRtD4CKEnynI3Sit0Zp6D0pahEfNm
	0etr12wvOUq7soWmkMDGZP+YdTPn0h1Zl6Tg/LwAF7mtix5S8MTaet44
X-Gm-Gg: AZFdTZdXzpz2s34Wxkr6iIRH2SEOSiHqKDBAUjmxOIE8EdCnFdCkIyQJosnabcyDw6U
	nxikUse/kwTq2z1Nh7EPaMDAF0SFkzN5Vz4MdyONTzSa/7aboWEdA+9DFZSps6rYzriGC9JmdZj
	VlxSkg2VXl8+/8imQkgPfDDsUn7uUxO+9OxfLFQZ4oFC09iGmiBYYPquRu+vM1NPna6USHJtvbP
	qeaGp6jEKI3SPK701W9H4rDCdY7sdR1rm27lQSw4LHFrcfr3vYm5VxdclYH93izcK72P8E0Wncq
	4rwgRljhFUvgMJsB/z90QXmomw80Yk1G76eO7IKFdDysHWjhdZeekmEo8N6WwMN2mLsh/Yri4OX
	EzCaHLVKD0T2+ptt08nUcC8gerPFD/spNH2lU6VTqEtmoE7iPkRsP3D3tatJdztikuC88RmktgN
	Osk7Z+8Bvx8uMVHLC7H2kIgZZRr5rApBA8wGgteFroNlXsKDN3sp9FP3G2G2hmF8nA08l0WHELQ
	sk73Bu80kzlpEQeZl6Xz9ANT+nXuxETqecsCQeO21Me/jznk6KP3c6WCG2W/Q0AIu6z2YBlhmjI
	yq5N1m76Zx6dLl2Dx9fajsMaE849C54WkND9rHfomAlBb8GNqHqmdA1JFkEbuuVLYl6c08igCa/
	RW7S6fq0+m7I3Y47WdZMSE7ROfvNvwlcKfdmB9+iyrf2zG3+lZmM=
X-Received: by 2002:a05:6808:c236:b0:581:4c78:2927 with SMTP id 5614622812f47-5899cabccb5mr11681843b6e.36.1798319106122;
        Sat, 26 Dec 2026 13:05:06 -0800 (PST)
Received: from 192.168.1.16 ([2806:230:403e:cd92:7c58:aa46:edba:e])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58565cad355sm15927019b6e.5.2026.12.26.13.05.05
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 13:05:05 -0800 (PST)
From: Cole Zill <coleazill@gmail.com>
To: Ryusuke Konishi <konishi.ryusuke@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>
Cc: linux-nilfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Cole Zill <coleazill@gmail.com>,
	syzbot+dab3cb93879bd14d4b65@syzkaller.appspotmail.com
Subject: [PATCH] nilfs2: fix link count warning in nilfs_rename()
Date: Sat, 26 Dec 2026 15:05:02 -0600
Message-ID: <20261226210502.37797-1-coleazill@gmail.com>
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

When nilfs_rename() overwrites an existing empty directory, it calls
drop_nlink(new_inode) twice without checking new_inode->i_nlink. On a
corrupted filesystem image where an empty directory inode has a link
count less than 2, the second drop_nlink() triggers
WARN_ON(inode->i_nlink == 0) and underflows i_nlink.

Follow the same pattern as nilfs_rmdir(): warn with nilfs_warn() when
new_inode->i_nlink != 2 and use clear_nlink(new_inode) instead of
calling drop_nlink(new_inode) twice, keeping a single drop_nlink()
for non-directory targets.

Reported-by: syzbot+dab3cb93879bd14d4b65@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=dab3cb93879bd14d4b65
Fixes: d25006523d0b ("nilfs2: pathname operations")
Signed-off-by: Cole Zill <coleazill@gmail.com>
---
 fs/nilfs2/namei.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/fs/nilfs2/namei.c b/fs/nilfs2/namei.c
index 4a65f37533..2aa850e60c 100644
--- a/fs/nilfs2/namei.c
+++ b/fs/nilfs2/namei.c
@@ -419,9 +419,16 @@ static int nilfs_rename(const struct mnt_idmap *idmap,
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
+		} else {
 			drop_nlink(new_inode);
-		drop_nlink(new_inode);
+		}
 		nilfs_mark_inode_dirty(new_inode);
 	} else {
 		err = nilfs_add_link(new_dentry, old_inode);
-- 
2.54.0 (Apple Git-157)

