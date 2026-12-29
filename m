Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.58.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798509438;
	b=y/fkcI5GgOGGo2LgM0nDKzTkAHOqqccUuJGZ+2UNPTI9ci4GpPsF6Q0GIIgsFcWk/f6W
	 5iKBhaOiIyTZ7H7pqC1VZW13WJ1VKSbho63y6hHn0hi27i+OjxBhKDUaq2AtillgduYO1
	 6x3jxv9Ia8ENgqI2olITSHwLaSxPP67gYqZVc4vwsTW9KxXuk34sOL4hANTE9d4Y0h8ui
	 ykHkqQGktAf8RL6r2cGhMm7KS/eDNlOHVuFEJGhG3aYtlgz15oQQNz4AkG5wkYHTXcIon
	 qKtFJNz7emIuVBUqrCz/rNPeRuicj5xng6JnRLzCBik8HzmpqsTBkSbofBXdTyd+wYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798509438;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-USESPAMBG:From:To:Cc:Subject:Date:
	 X-OQ-MSGID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=v12FgafYnBpVvvmm+uar2aIdvyiYm0iI43RN3OJS8ys=;
	b=hpVt+1PBHDHIjm4uh9/6F5pWOtRzHl3/MjdJFlxIW1+2w2vcyoT/x2b/62zCNlVFd8RZ
	 lIp/A0ESsNa2ax+cZnrWqb5dbic4p5xNX12eIaHGLTocLuJPBURq1g4n9svX5hnZPuKpF
	 TUX+MpLU4/r8Z+BncAWMwCQnmy0p6lOjw2OPf3P3tWTgeOyIC7q8rIA/Ld80AchOHTx1T
	 pXyHT18CecwjUoDX0nXkaREok1Bf4A5W7fAbRopMyHyjxIsBBJO6OgXYpwKj/V7mCHHWi
	 E7CyO5p9uLNh7H8/yH2WjBXjqDayKs2XETJPnDtDo5dcC6t52tEB4hdKiOuK7lNWytA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=NVE1A3ZF;
	arc=none smtp.remote-ip=162.62.58.69
Received: from out162-62-58-69.mail.qq.com (out162-62-58-69.mail.qq.com [162.62.58.69])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9762860A260E;
	Tue, 29 Dec 2026 01:57:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9762860A260E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=NVE1A3ZF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798509430; bh=v12FgafYnBpVvvmm+uar2aIdvyiYm0iI43RN3OJS8ys=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NVE1A3ZFQ/NFhdDIa8lcgn3ipwx6AhX55XS03qj+W8q5OmuBq/cmE8OFaYTp2ywx1
	 lwpOnCo9iyIC0pfayN5K4JP1XHZ2XIK9+m0BtR0duh6sZQB/MF+BQapfdbQ2wINDWt
	 Uk38YwnUgXZTXHG5QvZjEtxwmJuWii0TZB6fdB0o=
Received: from shuai-VMware-Virtual-Platform.. ([39.165.245.102])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id E482A276; Tue, 29 Dec 2026 09:57:08 +0800
X-QQ-mid: xmsmtpt1798509428ta54h6n0c
Message-ID: <tencent_DB3E8B887C7B93356EB458CDC49AFB833406@qq.com>
X-QQ-XMAILINFO: NWEwCzsFJJ7KZnjhxz7GJuCwI0x/5djbj5mu96Pit8xbCKYIrOVLjxFilUwQGA
	 EMjmLHiVT+Yq0aGN4/ZrCYxqZNjfTQFB+vSJFlVQpS4iYadpVyKPptWmlKAkLeXRIf2xD6W/LktJ
	 tMNgqAfbJNl0rtyGpfHcuqDBwNXLzREhRSDdgup/GY9cHv38CPaIF/3NNBAlPClhSOPG8mG6pj38
	 93/08e5AsWo+oG4kcSjdkItow98Hlw6tnl5fFT3NLX8LDcGHUzrF2RqvAnkowQe9U/Q0Nxg6/fGb
	 scT9spvIXPjvEDvuW5mIJAsflS66JmqycKE4g77sAVn1yXaM3+xuHQYPryiOd/ihUO39wzpy7CWm
	 Ar87nGfh15yyg0zRlnCIcbcHFzRThGU/DCJGXgZ00EaJVRbba3qkxfPOLX4JCPH5mWjY9lZHMVh5
	 zIZTv0DMSdjU9e8Z469FyMQEMCWKEKjJk4qksrptc/OrnFpPTc++Y966IfaBY17snc9fXOcOX8nW
	 p2zonkUOPw68alOQkJQL9XfNSLt07ce2LdRqac/Bi4nTGGYrjGCYBrVReULcvMm3qfc35WZIuOCF
	 4qzyKIC2aSsNo9CmugkpneNoDZuOAI3vBCmGYwmtP4oLcQ5e62fHFoUllUNpjWZ8c3UsMtdfMAcG
	 +TFqILq0m2BGxyD3t4btcY2HmZGzRUz9odIfSNm3bPF26B3qCu+G7CcWmV8nFyGOqiUS5G+nVa5u
	 +ZqtL6Ewudmo+Uc5nYlbpWUdtGgWsxnD/dGoENSe52ogWZgQcRVAOVJ1QtkmsGnxXurGMB7y0fTk
	 k8e0g7HzlNY3WsgItIcL9dNBuPCGv/SYYJ7R+tYv40geNO8nTucuwuagtSEFZN908UknOv4L9DSv
	 6VxEMlXAw4Xmh7LpKtXt0hQZRmUfNSi6pAoszeqGbk23rFSjINOEsPA0/X3vyuEC9amc1TfBtBVz
	 RlvbNCVIAO7krGAMYn7DUjVHRIzG7McUjhSx7KzgoGL8gXWux8GWLbEb000nKRniv/ovlQerO7Ju
	 atXkEAkuuALK/q0RpVGav7p5I4JEayA1Sj770i++1CGvnK99If
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
X-QQ-USESPAMBG: true
From: Shuai Liu <847807867@qq.com>
To: linux-nilfs@vger.kernel.org
Cc: konishi.ryusuke@gmail.com,
	slava@dubeyko.com,
	penberg@cs.helsinki.fi,
	akpm@linux-foundation.org,
	syzbot+fe82ed06173461b15f1f@syzkaller.appspotmail.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH] nilfs2: do not WARN when a block to be written is missing in the b-tree
Date: Tue, 29 Dec 2026 09:57:07 +0800
X-OQ-MSGID: <20261229015707.1543745-1-847807867@qq.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <6b2d0354.814921c8.554b7.0003.GAE@google.com>
References: <6b2d0354.814921c8.554b7.0003.GAE@google.com>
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

nilfs_btree_assign() looks up the parent index entry for each dirty
buffer that the segment constructor is about to write, using the key
read from the buffer itself (key 0 of the node header, or the data
block key).  On a filesystem whose b-tree is inconsistent -- e.g. after
garbage collection was fed malformed virtual block descriptors through
the NILFS_IOCTL_CLEAN_SEGMENTS ioctl -- this lookup can fail with
-ENOENT because the block to be written is no longer referenced by any
parent index entry.

In that case the code only raised WARN_ON(ret == -ENOENT) and went on,
returning the raw -ENOENT to the segment constructor.  This both
triggers a warning (and a panic under panic_on_warn) on recoverable
metadata corruption and skips the "broken bmap" error reporting that
other broken-bmap paths perform, so the filesystem is not switched to
read-only.

Handle the -ENOENT lookup miss the same way nilfs_btree_propagate()
already does: report the inconsistency with nilfs_crit() and return
-EINVAL, which nilfs_bmap_assign() converts into a "broken bmap" error
and -EIO, aborting the segment construction cleanly.

  WARNING: fs/nilfs2/btree.c:2362 at nilfs_btree_assign+0x2a5/0x370, CPU#0: repro/9279
  ...
   nilfs_bmap_assign+0x3d/0x90
   nilfs_segctor_do_construct+0x8c1/0x2510
   nilfs_clean_segments+0x1fb/0x3f0
   nilfs_ioctl_clean_segments.constprop.0+0x53e/0x700

Verified on QEMU/x86_64 with the syzbot reproducer: the warning no
longer fires and the construction fails with "NILFS error ... broken
bmap (inode number=15)" followed by a read-only remount, matching the
handling of the nilfs_direct_assign() path.

Fixes: 1f5abe7e7dbc ("nilfs2: replace BUG_ON and BUG calls triggerable from ioctl")
Reported-by: syzbot+fe82ed06173461b15f1f@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=fe82ed06173461b15f1f
Signed-off-by: Shuai Liu <847807867@qq.com>
---
 fs/nilfs2/btree.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/fs/nilfs2/btree.c b/fs/nilfs2/btree.c
index 552ae7199592..1f0620ef4613 100644
--- a/fs/nilfs2/btree.c
+++ b/fs/nilfs2/btree.c
@@ -2359,7 +2359,13 @@ static int nilfs_btree_assign(struct nilfs_bmap *btree,
 
 	ret = nilfs_btree_do_lookup(btree, path, key, NULL, level + 1, 0);
 	if (ret < 0) {
-		WARN_ON(ret == -ENOENT);
+		if (unlikely(ret == -ENOENT)) {
+			nilfs_crit(btree->b_inode->i_sb,
+				   "writing node/leaf block does not appear in b-tree (ino=%llu) at key=%llu, level=%d",
+				   btree->b_inode->i_ino,
+				   (unsigned long long)key, level);
+			ret = -EINVAL;
+		}
 		goto out;
 	}
 
-- 
2.43.0

