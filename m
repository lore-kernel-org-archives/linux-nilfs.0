Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.202
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798617287;
	b=lAKsbe1298Vx/E/nvj5RjayTXQxdfK+wxTgfL9Ok8wFIr+BBrW9zHEWtaymdfDepzLZE
	 Z9mIz8Bv86FCzfXyzw69QfNr3DmYFfYKxHKgDGj4XtQBBH4GuUD+C2JFVVafwwv6tVrGG
	 k2RFzLXO9sRyrfSDDOwDSIR0yyYNHbpHggkgWbahDqjXiS8sCdeeSn5blKEHrvf9IKxyb
	 p2SI8gqQlkpgGTDIPr5ZNDtMH6uStylyWlcD+D54aTf1R0nUl45w2r/uHWXVu1B2X4ggP
	 /mKb03gMQE+vRvLqOfv+F5amYwGS+uIO8t5PEQJNV9BFKWH5ZGgyYF48Q0bxeryuTUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798617287;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Sl6VsVEBK3JSrqqPx1Pr0fImvJRe79Pl48kXc6A/B4c=;
	b=dBjn2v3E7NzIEf1jr+qsMxxaYF0PpewijrzY9hC9liKV3w7MguHEzbgcIeX6Uo1EzG24
	 CVz+e+sEDHQfHO2fa5isx0yD7w4qgvYOaOCbOmSGpiWoux++ZQO6TJWoK8PiCQdL/hARL
	 tZ9DWCTny2uM1W9LjoI8Y/93sdQhtysA9ixB2EFUgMxT4iD68NQ5VcS7QpRbj1CyFUHBn
	 nzI5Sh8lMOrrSSoxZN8db5gfBHjF0BQkgjNiqRLRIEJ3LO3AQ4xWf4PooDk05q6lMXF3U
	 jFxBHlC6hdwvoVAXmm7lu40F8/eD76kJEoUMueB02Xl2qjDdupHLS+K+1BlUE8V8mcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=ydX2CLou;
	arc=none smtp.remote-ip=203.205.221.202
Received: from out203-205-221-202.mail.qq.com (out203-205-221-202.mail.qq.com [203.205.221.202])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3A11606A31F;
	Wed, 30 Dec 2026 07:54:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3A11606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=ydX2CLou
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798617275; bh=Sl6VsVEBK3JSrqqPx1Pr0fImvJRe79Pl48kXc6A/B4c=;
	h=From:To:Cc:Subject:Date;
	b=ydX2CLouUiouvCBXvweLvjDW6J5w3G/3Kl5nZLhb5MQBh5SCuo11PshXieYgqygM5
	 YV2E8QRyPQkwGEGN8W8A/T776GDzH+Vy6Q81QGhVyso/Lk6yRYBhwbmRkKtANadCY4
	 mmnzjKCf+/t+9jdjwt91BXvFSK6IbTxUa9E1Rjfo=
Received: from shuai-VMware-Virtual-Platform.. ([39.165.245.102])
	by newxmesmtplogicsvrszb51-0.qq.com (NewEsmtp) with SMTP
	id DA08F68B; Wed, 30 Dec 2026 15:54:32 +0800
X-QQ-mid: xmsmtpt1798617272tsq3b1sgh
Message-ID: <tencent_F48B714E0CB8D3484BB294C8C734FDE16A0A@qq.com>
X-QQ-XMAILINFO: MA7qOYt3voJEAQcdiSKIonIkfKIBVw7MKhyH0g/rZ99zEaBdSD4Zh4Wfh7P50P
	 9WxA9h8Qy5aZb3sekpTTFznMWK2/cEdxZ3L10lsxfKbgv1cEyDvjaC7wwdQwDN4epCkavSfx1CoK
	 r8kDmK54uzySwrAXyphhrsueh2I5gEBIf9hWOfCbaR7SURNbRjuawvRqvWoBE2VKRcS7zhw0cweC
	 0JJRMBn+K+6N6qV9mjeoTtTd/tm3J9oahaOJeyCOtcPKDSIS7HTWy1uy7U3fh+fjmypHdbYFozom
	 X/V4EX/h/ZDB/Dqkq/jgkMynEzYPAPtI37yrGXBjomR5FxEhNIWOvKe+94nqLTpVUlXgSo18LRrx
	 sa5GbUugQGIxLWAZO4HuQO6fTNYGO+tjubVe68PeSS3ZksiYtW6d07IvdYCOiJWo4clkAlUhvCxP
	 AN8rNsUebK5T1kI3GiXsJ+Oc4petpm+VKi0CNFUUPIfDJGzjJviP6MTVqF2OKPBCsKtKbA59C/2A
	 YcpJ/+IoUxN1FbLKSRhKbLFyVaVljTkPRTh3svkoo1/imDxg2DiVmPlXoRtB1WTpu9HC1u6N8gB9
	 BSd0o4g9qwL4rye6BmTds2mldr+jmgdFFzLv/sRaADf1JrocBUnKBaf5VKbgec2zWl3aNH3hOoeg
	 /GQ9HpMKx3m+3Wa6AaEDWrHl17XwW6HabmgS7M5CAYc61E/FdxvUNXkSkioEBW3v2ftALn8Z0wCI
	 UDJPOcqLPhpRTdTjrIfFD6U4tNpsem50WliuFJsD/ihs40t5Fdkv9lU45vUYiApcypvOO9nOCJ3h
	 APB1icAg88ufzLJ/M+VwDJUgQ4k+W3oomOpY3/a7muHFpZYLyR7LDw63DKhavJ+hjXpWSKbwajD8
	 OtytQy2ka/dJUKFTGjwVinN3mxRlz4bkxvEGkjvIpf8a61/gdZAQ+FUcZzNRs/CHZ9/4nT4Ng8WZ
	 A88wv+4vmks9Rzq/rWtwwld9F9CSG0RLs4QhxOkT7tk1uUKMYPjcWaUIgYG4OMbMynUd8I0fIYQ4
	 WHQ76zLDd2n6ZN279PmX5dk6L9kj65nsoQ/9vG8Oe15p/CYCqD
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
From: Shuai Liu <847807867@qq.com>
To: linux-nilfs@vger.kernel.org
Cc: konishi.ryusuke@gmail.com,
	slava@dubeyko.com,
	penberg@cs.helsinki.fi,
	akpm@linux-foundation.org,
	syzbot+fe82ed06173461b15f1f@syzkaller.appspotmail.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] nilfs2: reject relocation descriptors of the DAT in garbage collection ioctl
Date: Wed, 30 Dec 2026 15:54:32 +0800
X-OQ-MSGID: <20261230075432.361434-1-847807867@qq.com>
X-Mailer: git-send-email 2.43.0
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

NILFS_IOCTL_CLEAN_SEGMENTS takes block relocation descriptors
(nilfs_vdesc) and creates GC inodes for the inodes they refer to in
nilfs_ioctl_move_blocks().  The DAT is not supposed to appear in these
descriptors: its blocks are relocated through nilfs_bdesc entries
handled by nilfs_ioctl_mark_blocks_dirty(), and nilfs_cleanerd never
puts the DAT in nilfs_vdesc entries.

However, a descriptor with vd_ino == NILFS_DAT_INO is accepted and
creates a GC inode carrying the DAT inode number.  When the segment
constructor then writes the data blocks of that GC inode, they are
recorded in the segment summary as nilfs_binfo_v entries (16 bytes
each, nilfs_sc_file_ops), but nilfs_segctor_update_payload_blocknr()
dispatches on the inode number in the summary and processes the file
with the DAT inode number using nilfs_sc_dat_ops (8 bytes per block).
The summary is therefore parsed with wrong entry sizes: the file info
entries that follow are read at shifted offsets, and the payload
blocks that follow get assigned through the bmap of another inode.
When such an assignment looks up a key the other b-tree does not
contain, it fails with -ENOENT, which nilfs_btree_assign() escalates
into a WARN_ON(), or which surfaces as a bogus "invalid pointer"
corruption report in nilfs_direct_assign() followed by a read-only
remount.

The filesystem is not corrupted in this scenario, so the right fix is
at the source of the mismatch: reject descriptors with the DAT inode
number in nilfs_ioctl_move_blocks() before a GC inode is created.  The
ioctl then fails with -EINVAL and the filesystem stays read-write.

Verified on QEMU/x86_64 with the syzbot reproducer: the WARNING in
nilfs_btree_assign() and the "invalid pointer" / "broken bmap" reports
no longer appear; the ioctl fails with -EINVAL and the filesystem
remains writable.

Fixes: 7942b919f732 ("nilfs2: ioctl operations")
Reported-by: syzbot+fe82ed06173461b15f1f@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=fe82ed06173461b15f1f
Suggested-by: Viacheslav Dubeyko <slava@dubeyko.com>
Link: https://lore.kernel.org/r/bb26f069631097d144e728773069c3426e69c4ab.camel@dubeyko.com
Signed-off-by: Shuai Liu <847807867@qq.com>
---
 fs/nilfs2/ioctl.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/nilfs2/ioctl.c b/fs/nilfs2/ioctl.c
index 2440d072d31c..361c32f92f12 100644
--- a/fs/nilfs2/ioctl.c
+++ b/fs/nilfs2/ioctl.c
@@ -619,6 +619,10 @@ static int nilfs_ioctl_move_blocks(struct super_block *sb,
 	for (i = 0, vdesc = buf; i < nmembs; ) {
 		ino = vdesc->vd_ino;
 		cno = vdesc->vd_cno;
+		if (unlikely(ino == NILFS_DAT_INO)) {
+			ret = -EINVAL;
+			goto failed;
+		}
 		inode = nilfs_iget_for_gc(sb, ino, cno);
 		if (IS_ERR(inode)) {
 			ret = PTR_ERR(inode);
-- 
2.43.0

