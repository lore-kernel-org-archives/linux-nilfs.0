Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.243.244.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797681932;
	b=GZIyeuzMFlCZAWnqMvgRSbY+UJs/Pt0bbBwodbN9a6zmqqSktkOXYnzpauyGEVqH1JT5
	 xgTSTVvScKLbIASQ4dRKyXwuVnh1y62uNtt3NntdGacF8VRRxN0ivLZumCjckQe2kbltW
	 jUe53Msgx68cp1a1me0mTal2sZrJvTaIDJljZj78piw21xEtC6pSsjqDcttftsmfYtGrL
	 7eoSkG2nRsD0yTAljgQnNDVi5zAAJkL9we/L/MU/o89lTILBMJhPbIOlhhWISYytyVOkx
	 JyIFUZr4Rse8QyecwEPmCfNyq7L6yPgR/i2cBTp/bUb7byRossiHDaPBeokVYNmaSrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797681932;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-QQ-SENDSIZE:
	 Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=+mBZN97arZaoyYbmXE+FDcKtQ1Rh1SedjyyNe0WFu98=;
	b=rBBvs75bMEJeo5pLcBahRJpb6lERQ0aw9fOF4aarZSXtE7gDUyJJVJ14fNAKhsEVSxpa
	 PpxD4T39ib4f92wNNXYT7cSyYWVxN5FBdYWdIXurlIuM+pToYsikiPfHAJHa/k+1t2MJt
	 nEbeZj5HlIaHTa1gFLMRhbRk8IlxMfKUhgRErLqS2vjUIFc6FJmc8nh2rnoqgtVSs0X/3
	 k3eBWs51Vk5q3E0QeTmkk8s2COxObW35i13qyzhlZnOumz3tIqRC5LD5CMCDbQ9yw9cl0
	 RRjKL2fm4UVCBYaxjF5OcotFWCp+jaBVdbgq+eYDDhVRiO/Uodpk2SLvNTqoZYMMQTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=m.fudan.edu.cn;
	spf=pass smtp.mailfrom=m.fudan.edu.cn;
	dkim=pass header.d=m.fudan.edu.cn header.i=@m.fudan.edu.cn header.a=rsa-sha256 header.s=sorc2401 header.b=nKhf4WhG;
	arc=none smtp.remote-ip=54.243.244.52
Received: from smtpbguseast3.qq.com (smtpbguseast3.qq.com [54.243.244.52])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41ED460A382C;
	Sat, 19 Dec 2026 12:05:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41ED460A382C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=m.fudan.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=m.fudan.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=m.fudan.edu.cn header.i=@m.fudan.edu.cn header.a=rsa-sha256 header.s=sorc2401 header.b=nKhf4WhG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=m.fudan.edu.cn;
	s=sorc2401; t=1797681907;
	bh=+mBZN97arZaoyYbmXE+FDcKtQ1Rh1SedjyyNe0WFu98=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=nKhf4WhGhgVLs+1uoipErP+b00C6iXMVooaPRBiiwbEiUSeGmKOpSGlNl0suC67Cx
	 qAoGqECaCR/jUqxThpbf6sax5VxeI16D6wndj+mR4Zv01cjgNAnml48RljEhwfCvgL
	 hMdHTTq0fwQnmSODAtzbAnQdp9IHSakQOdexxyss=
X-QQ-mid: zesmtpsz9t1797681905t7ab22484
X-QQ-Originating-IP: kEKLHUH97GZVnARZaim34uqNAW0JFyaOiJil+E32wAU=
Received: from ubuntu2404-4090.lan ( [202.120.234.94])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Sat, 19 Dec 2026 20:04:45 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 16221249004632386822
From: Kun Hu <huk23@m.fudan.edu.cn>
To: Ryusuke Konishi <konishi.ryusuke@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>
Cc: linux-nilfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] nilfs2: fix use-after-free of nilfs_root on non-root inodes
Date: Sat, 19 Dec 2026 20:04:43 +0800
Message-ID: <9CED57E9BA8BEFB1+20261219120443.3858401-1-huk23@m.fudan.edu.cn>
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
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpsz:m.fudan.edu.cn:qybglogicsvrgz:qybglogicsvrgz5b-0
X-QQ-XMAILINFO: OPNf3VFDvgw7O/s62GC74ox1Jb3HSyUz8BuMP/2OAh3UMfRDzYcxd5y6
	i6xOKKB12VNm5k0h2E50Wi5Ls70SmD3CMPZfH9PlVcBRAAvm/9BJgoNj8XymwltNbGkMLf5
	7s6WzgMQcwG0FoGLfGlmrKr/zxrid5gHtJYkJeWflXmp4C7TcOSWLMJNlIaJDLg8q6zGhAq
	0NAB1ta4bFPpI3NMr4AkfezuhsfzSIfWU2ESgjcAbBm6VTaes6hKPC75IVCQkZCXLq/HroX
	tkDvQ9pcfkUdaxvGVNCkANJ7762SX0KqeYMKXHsKfOWf3rSrtc/ZhEWO979hrjqvEsZf6CU
	FJEQtfndhq74cuXZISFY6pqRqSd7wp8gWHUUXt8h2sC+1Y5Aen2A9u595rg2FjW2y7fc7yP
	FLh9I3j2olFjz6OGJS6laerCfkhpj9+n/oTq4vhB7Yv3/skTjARcRAjFRPrxwLR6Dh8V+ND
	ddKEwMEOjhe9fFGxst7mC7tTdiM6vwCEfHl6x64jE7yfoUQu9IZBUPgBXfU+jfd4wE4TFOP
	zMoPz+wMKbUqku+MWLXZWNAjxRoJCATsrnHk1uVOBYjL9A2Hsgzm5YeI5MdyWFFpSjdfDRG
	+khACS8plwswNS0MtD3arGbz8/b6PksvSDSiQNgWVKB4WzulQC9fZhl8NpnoGsTXuvrQ5Y6
	hwaRc6ujeUdsrfVQWAi61fiPstQvm8pn5nlj5mfk3qenbsqW2uRgs/4wTDDPxniM13UIpZo
	Ljyd++RdCV0H7zHV361Oh8Mb7J39DUyQeAsxnDhV0zftqY9I6785BrzjrWUImucxJH0Yyi3
	ehjKO7aMKjBGbPI2tu95U6VSZzq+OC047r+/Ph3E98s/LbaXCRSZ7yEeI5w+BRbSCGuQ22D
	Bt2F1bhM7a3U2iNpDjNrZJtaad1gq3/sKHGc5uI6yzRnFXkJnNdyle30Gq6mpUn9xV70m3D
	fsKpPZtfy0IDQw7BlR1GBrTCU/NWhHQE1g8Ptwd8KE/tfsrqMhwZZqUsaGCLtx88mIFVu6c
	RCGibBGESR/aB2RHJrFkge0tI5YQUAgIK2H2CFhS0o1GF9ATKM
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
X-QQ-RECHKSPAM: 0

Currently, only the root inode (NILFS_ROOT_INO) acquires a reference on
struct nilfs_root in nilfs_iget_set() and drops it in nilfs_clear_inode().
Non-root inodes store the pointer in NILFS_I(inode)->i_root without
holding a reference, assuming that their dentry ancestry keeps
NILFS_ROOT_INO pinned.

This assumption breaks when a non-root snapshot inode is obtained via file
handle lookup (open_by_handle_at() -> nilfs_get_dentry() ->
d_obtain_alias()), which creates a disconnected dentry not anchored to the
snapshot's root dentry, or when memory pressure evicts NILFS_ROOT_INO
before other cached inodes of the same snapshot.  Once NILFS_ROOT_INO is
evicted, nilfs_put_root() frees struct nilfs_root while live non-root
inodes still carry a dangling i_root pointer.  Subsequent operations that
dereference i_root, such as nilfs_permission(), trigger a
slab-use-after-free.

Fix this by having every inode with a non-NULL i_root hold a reference on
struct nilfs_root, except NILFS_IFILE_INO (and its associated btree node
cache inode) to avoid a reference cycle with nilfs_put_root() calling
iput(root->ifile):

- Initialize ii->i_root to NULL in nilfs_alloc_inode() so slab reuse
  cannot leave a stale pointer.
- Acquire a nilfs_root reference in nilfs_new_inode() and for all
  non-ifile inodes with a non-NULL root in nilfs_iget_set().
- Release the reference via a helper nilfs_put_inode_root() in
  nilfs_evict_inode() after nilfs_transaction_abort() /
  nilfs_transaction_commit(), rather than inside nilfs_clear_inode().
  This ensures nilfs_put_root() -> nilfs_sysfs_delete_snapshot_group() is
  never invoked while holding ns_segctor_sem (which nilfs2 sysfs show
  callbacks take for reading), while keeping ii->i_root intact until
  eviction finishes so concurrent find_inode() waiters still match the
  I_FREEING inode.

Note that during nilfs_clear_inode() -> nilfs_detach_btree_node_cache(),
the parent inode still holds its own nilfs_root reference, so dropping the
associated btnc inode cannot drop the root refcount to zero inside the
transaction.

Fixes: 4d8d9293dce5 ("nilfs2: set pointer to root object in inodes")
Cc: stable@vger.kernel.org
Signed-off-by: Kun Hu <huk23@m.fudan.edu.cn>
---

Tested on next-20261218 with KASAN, lockdep, and kmemleak enabled using
the reported open_by_handle_at() reproducer and snapshot mount/umount
lifecycle tests (verifying snapshot sysfs cleanup and zero nilfs leaks).

 fs/nilfs2/inode.c | 13 +++++++++++--
 fs/nilfs2/super.c |  1 +
 2 files changed, 12 insertions(+), 2 deletions(-)

diff --git a/fs/nilfs2/inode.c b/fs/nilfs2/inode.c
index 1e336af4a471..67855a7a1388 100644
--- a/fs/nilfs2/inode.c
+++ b/fs/nilfs2/inode.c
@@ -305,6 +305,7 @@ struct inode *nilfs_new_inode(struct inode *dir, umode_t mode)
 	ii->i_state = BIT(NILFS_I_NEW);
 	ii->i_type = NILFS_I_TYPE_NORMAL;
 	ii->i_root = root;
+	nilfs_get_root(root);
 
 	err = nilfs_ifile_create_inode(root->ifile, &ino, &bh);
 	if (unlikely(err))
@@ -506,7 +507,7 @@ static int nilfs_iget_set(struct inode *inode, void *opaque)
 	NILFS_I(inode)->i_cno = args->cno;
 	NILFS_I(inode)->i_root = args->root;
 	NILFS_I(inode)->i_type = args->type;
-	if (args->root && args->ino == NILFS_ROOT_INO)
+	if (args->root && args->ino != NILFS_IFILE_INO)
 		nilfs_get_root(args->root);
 	return 0;
 }
@@ -824,8 +825,13 @@ static void nilfs_clear_inode(struct inode *inode)
 
 	if (!(ii->i_type & NILFS_I_TYPE_BTNC))
 		nilfs_detach_btree_node_cache(inode);
+}
+
+static void nilfs_put_inode_root(struct inode *inode)
+{
+	struct nilfs_inode_info *ii = NILFS_I(inode);
 
-	if (ii->i_root && inode->i_ino == NILFS_ROOT_INO)
+	if (ii->i_root && inode->i_ino != NILFS_IFILE_INO)
 		nilfs_put_root(ii->i_root);
 }
 
@@ -841,6 +847,7 @@ void nilfs_evict_inode(struct inode *inode)
 		truncate_inode_pages_final(&inode->i_data);
 		clear_inode(inode);
 		nilfs_clear_inode(inode);
+		nilfs_put_inode_root(inode);
 		return;
 	}
 	nilfs_transaction_begin(sb, &ti, 0); /* never fails */
@@ -861,6 +868,7 @@ void nilfs_evict_inode(struct inode *inode)
 		clear_inode(inode);
 		nilfs_clear_inode(inode);
 		nilfs_transaction_abort(sb);
+		nilfs_put_inode_root(inode);
 		return;
 	}
 
@@ -876,6 +884,7 @@ void nilfs_evict_inode(struct inode *inode)
 	nilfs_clear_inode(inode);
 
 	nilfs_transaction_commit(sb);
+	nilfs_put_inode_root(inode);
 }
 
 int nilfs_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
diff --git a/fs/nilfs2/super.c b/fs/nilfs2/super.c
index add1bb8a1664..99ed53546ebc 100644
--- a/fs/nilfs2/super.c
+++ b/fs/nilfs2/super.c
@@ -165,6 +165,7 @@ struct inode *nilfs_alloc_inode(struct super_block *sb)
 	ii->i_cno = 0;
 	ii->i_assoc_inode = NULL;
 	ii->i_bmap = &ii->i_bmap_data;
+	ii->i_root = NULL;
 	return &ii->vfs_inode;
 }
 
-- 
2.43.0

