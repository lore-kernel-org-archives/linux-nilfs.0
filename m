Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798066306;
	b=kllePwveZ3JGVRaM87L322B+lsnn70kZjyKr9Hl3AStrqGV5qnM24OP8xdlRE2/QipO2
	 Dal8avcQIG1tmA8jyJlTgQyuUvSbODhDwbvp3iHq5N5U8mrN7MTHFXuKznr4Bnoa4kSm/
	 IJ9aA2KFZKVW36xrrMTHCYz8HUvmrXF8FTxLSx6VS7tXi5wjNmfs3tWpPJ94VjR8S9AH0
	 Ccp4RwNP0s2jbztIew+s+hbEBNB/RB4sTVEXVSXXrBml7kicF0OEgCJMX0dCyse1MmFcn
	 czfhe/K62J88sGvt4tAvzPuz+qdm3I47dcDb4WcSqGqkovMTfDra04UzHUzcTTz14/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798066306;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7hRgkJfd6t1Sl+K82X8QTTSqiYDyoqL6gnfQg7Bb6D4=;
	b=Y+VJezrZcPMXSYPCr90UhV9bR8awnBLLCSZCKf8kWuVrfEFa4H2vHsV5b3eA3GqrYQ9N
	 EqQo4WT1BesspIpLrUzdKZfkwBgdjnCLsyuNw1WpagFDtbKrRXdrS3uhokwjHQOdeyfXg
	 PEeyWoUPix62XNUsLSw1EX7nS1kK7OYzUpxeeXL5faNBS10op2s0POVca2QEkwX3sPIce
	 Qi3YxZPLfztaJOcj3lrzDCQsIQIphdQ2TNiIfaZJw5E4vlcBWggPhIWKXh32eL6WK+Vt4
	 kr+maLF5X7oE6Et4ERyAN+W++plqObQWxKHoGUyFNLJfvLnaMUV0NMqA3/wOZEMp4xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x+3cIR5t;
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43DF0606A683
	for <linux-nilfs@vger.kernel.org>; Wed, 23 Dec 2026 22:51:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43DF0606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x+3cIR5t
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-560a49573dfso6735101cf.1
        for <linux-nilfs@vger.kernel.org>; Wed, 23 Dec 2026 14:51:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798066305; x=1798671105; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7hRgkJfd6t1Sl+K82X8QTTSqiYDyoqL6gnfQg7Bb6D4=;
        b=x+3cIR5tfvG4lWbDJje1NYIEz8RKQ6zBgrfRXdQNUmCSLrTtEWzASGfkarEEurWtV2
         6v+VrtI2yWUrtaH10xsXwOxSrG1h5V1stqADAreU2s5WJAZS3f1K0OP6HZCmCg9L88VQ
         YjrpmN5ewgcaZSz9yrOry55DaVdFmmRunzk/ASHsC/d/rJ41y4TEdUFMI1MoWp3YQdDW
         G1K8ckoFpUfDBQdOkQghdJ5RpAJppNrwJ1zQoVvOSICBMAFR6/50DcVnO260YBDpjjaW
         UpixAuxcz7XfZXNukR+Zi1s495gtM5k1TeHrI5+xG2Hvpzf49awuk5qZ94Rzu+uhy/WY
         1iBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798066305; x=1798671105;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7hRgkJfd6t1Sl+K82X8QTTSqiYDyoqL6gnfQg7Bb6D4=;
        b=CruvKiGAsRTLAuGc4n0I4i8yvOQCwxLEIZuVBfwSpVgLVy982LHGLdoUv1dz8gV8S/
         37pU0eJKrqxD7oyOOxgUgM+tle447p5m+lp/uaWofXuRy/kuJQdvtSiRmeQ95jpzHEIW
         yRIZz2+bPmL+N7slDp4Fj/IMr+r02jIVhFFEqKy/dFITEiOM38sXOfmisD8NMYV79Sjl
         qc3PYMB3AY1h3uLLVVN8BWG8F4JfcqcHlsZdpaKHLJRUADtJrFNCsNSFOX16FIpNTV38
         I+oKOLk9Au2OrYFUgE1GwVIwrz5rV3mU+zRI9oSebBX2sQDTGMi4A9Kq43Q1bvY5Xc8D
         PL6g==
X-Gm-Message-State: AB4q+uENlk9VtId/mljnJZP10cHAXmQxzUUbxszBdZGXKMilSwonm06a
	cLe0o1382KV5YEgYcoXH+8UIO8EfZpjilX3VgLKIzH2WAZU8HEuagFkw
X-Gm-Gg: AZFdTZe0/l461NVhjEwX6bxAtki++8PjDUxD3bBHpoKZe3vVUl9CT1JQVnZmADp03i7
	OrRS2y6fwra1nLP0zaTCI79ok3G0EYhMRtH5/1cgiwvZU0OGFI8CqoJ4DfzxlFNEGuEntHnVdif
	EbccWL9lLGL1sNoQapO815t0+LpECHLTq7VmXVZQ2D/3voCZYA+qYu6CLsmqyX3NH6fi2JEumit
	60EG1caG9P6rI4d+G5xmvYSKuJ5KARn46BasUkfgd8JV6lN5gEZBihLM8JT9Ng/tgGyvuzdtfPC
	NcuAmzGsLZgSkbaTh1sQgN1De1mY9F7Dbdr1jdDTXJ0wyoF5WF8I+t7FUJOgvwZIf9cNbUVBhNp
	jocQcog4FTBQNb7MoFS3KF+MZZgwNVEVVwMX3IVS75h4Gz9i948E9e0WYxWxFpRoHO5ecl+gPqC
	6bC1HDHxrYr6G/p8YhGvK1g3LkVMHYr+alA1pMudS0SlJ55UIW9LM7gLMMw0EcmLoiZVqfXb9GF
	NaW1eB54haPU9klOze31O2hKFggLxAdFXZq4TyfNVWMeBJ1KyGqN5Lm7zW9E42jxk7/GH2JUadM
	qmbB+54LaFpTRHffOBMhvgTuXxvBASUCsE5J0ixL0XJ4g/y7LyHXMWrsyzOI7WWkU/Ys1RD7nwj
	E5sFk9ZlcrihUQ8zSv24exFk6+AU=
X-Received: by 2002:a05:622a:1649:b0:560:29f8:d8aa with SMTP id d75a77b69052e-5608f3d439dmr119967481cf.7.1798066305171;
        Wed, 23 Dec 2026 14:51:45 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606e99ffffsm121565341cf.13.2026.12.23.14.51.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:51:44 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: jack@suse.cz,
	konishi.ryusuke@gmail.com,
	brauner@kernel.org,
	viro@zeniv.linux.org.uk,
	willy@infradead.org
Cc: linux-nilfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 08/10] minix: fix 32-bit directory page offset arithmetic
Date: Thu, 24 Dec 2026 01:51:19 +0300
Message-ID: <20261223225121.304-9-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223225121.304-1-ndokutovich@gmail.com>
References: <20261223225121.304-1-ndokutovich@gmail.com>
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

minix_readdir() stores ctx->pos in unsigned long, so on 32-bit kernels
positions above 4 GiB are truncated; aligning a position near ULONG_MAX
up to the directory chunk size can also wrap to zero and restart the
directory.  Use loff_t for pos and derive the page index and offset from
the full 64-bit position.  Reject directory inodes whose i_size is not a
multiple of s_dirsize in the V1 and V2/V3 iget paths, and skip pages
with fewer than s_dirsize bytes remaining in minix_readdir(),
minix_find_entry() and minix_empty_dir(), and release the kmap with the
original mapped kaddr on the dir_emit stop path.

Check the 32-bit on-disk size with IS_ALIGNED() so 32-bit builds do
not emit a 64-bit division helper for the variable record size.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 fs/minix/dir.c   | 32 +++++++++++++++++++++++++-------
 fs/minix/inode.c | 12 ++++++++++++
 2 files changed, 37 insertions(+), 7 deletions(-)

diff --git a/fs/minix/dir.c b/fs/minix/dir.c
index 2ca16f849d5a..ba0dd17ea8e7 100644
--- a/fs/minix/dir.c
+++ b/fs/minix/dir.c
@@ -87,7 +87,7 @@ static int minix_readdir(struct file *file, struct dir_context *ctx)
 	struct minix_sb_info *sbi = minix_sb(sb);
 	unsigned chunk_size = sbi->s_dirsize;
 	unsigned long npages = dir_pages(inode);
-	unsigned long pos = ctx->pos;
+	loff_t pos = ctx->pos;
 	unsigned offset;
 	unsigned long n;
 
@@ -95,18 +95,24 @@ static int minix_readdir(struct file *file, struct dir_context *ctx)
 	if (pos >= inode->i_size)
 		return 0;
 
-	offset = pos & ~PAGE_MASK;
-	n = pos >> PAGE_SHIFT;
+	offset = (unsigned int)(pos & ~PAGE_MASK);
+	n = (unsigned long)(pos >> PAGE_SHIFT);
 
 	for ( ; n < npages; n++, offset = 0) {
 		char *p, *kaddr, *limit;
 		struct folio *folio;
+		unsigned int last_byte;
 
 		kaddr = dir_get_folio(inode, n, &folio);
 		if (IS_ERR(kaddr))
 			continue;
+		last_byte = minix_last_byte(inode, n);
+		if (last_byte < chunk_size) {
+			folio_release_kmap(folio, kaddr);
+			continue;
+		}
 		p = kaddr+offset;
-		limit = kaddr + minix_last_byte(inode, n) - chunk_size;
+		limit = kaddr + last_byte - chunk_size;
 		for ( ; p <= limit; p = minix_next_entry(p, sbi)) {
 			const char *name;
 			__u32 inumber;
@@ -123,7 +129,7 @@ static int minix_readdir(struct file *file, struct dir_context *ctx)
 				unsigned l = strnlen(name, sbi->s_namelen);
 				if (!dir_emit(ctx, name, l,
 					      inumber, DT_UNKNOWN)) {
-					folio_release_kmap(folio, p);
+					folio_release_kmap(folio, kaddr);
 					return 0;
 				}
 			}
@@ -167,12 +173,18 @@ minix_dirent *minix_find_entry(struct dentry *dentry, struct folio **foliop)
 
 	for (n = 0; n < npages; n++) {
 		char *kaddr, *limit;
+		unsigned int last_byte;
 
 		kaddr = dir_get_folio(dir, n, foliop);
 		if (IS_ERR(kaddr))
 			continue;
 
-		limit = kaddr + minix_last_byte(dir, n) - sbi->s_dirsize;
+		last_byte = minix_last_byte(dir, n);
+		if (last_byte < sbi->s_dirsize) {
+			folio_release_kmap(*foliop, kaddr);
+			continue;
+		}
+		limit = kaddr + last_byte - sbi->s_dirsize;
 		for (p = kaddr; p <= limit; p = minix_next_entry(p, sbi)) {
 			if (sbi->s_version == MINIX_V3) {
 				minix3_dirent *de3 = (minix3_dirent *)p;
@@ -364,12 +376,18 @@ int minix_empty_dir(struct inode * inode)
 
 	for (i = 0; i < npages; i++) {
 		char *p, *limit;
+		unsigned int last_byte;
 
 		kaddr = dir_get_folio(inode, i, &folio);
 		if (IS_ERR(kaddr))
 			continue;
 
-		limit = kaddr + minix_last_byte(inode, i) - sbi->s_dirsize;
+		last_byte = minix_last_byte(inode, i);
+		if (last_byte < sbi->s_dirsize) {
+			folio_release_kmap(folio, kaddr);
+			continue;
+		}
+		limit = kaddr + last_byte - sbi->s_dirsize;
 		for (p = kaddr; p <= limit; p = minix_next_entry(p, sbi)) {
 			if (sbi->s_version == MINIX_V3) {
 				minix3_dirent *de3 = (minix3_dirent *)p;
diff --git a/fs/minix/inode.c b/fs/minix/inode.c
index 9fb938ec5868..c939102abb22 100644
--- a/fs/minix/inode.c
+++ b/fs/minix/inode.c
@@ -559,6 +559,12 @@ static struct inode *V1_minix_iget(struct inode *inode)
 	i_gid_write(inode, raw_inode->i_gid);
 	set_nlink(inode, raw_inode->i_nlinks);
 	inode->i_size = raw_inode->i_size;
+	if (S_ISDIR(inode->i_mode) &&
+	    !IS_ALIGNED((u32)inode->i_size, minix_sb(inode->i_sb)->s_dirsize)) {
+		brelse(bh);
+		iget_failed(inode);
+		return ERR_PTR(-EIO);
+	}
 	inode_set_mtime_to_ts(inode,
 			      inode_set_atime_to_ts(inode, inode_set_ctime(inode, raw_inode->i_time, 0)));
 	inode->i_blocks = 0;
@@ -597,6 +603,12 @@ static struct inode *V2_minix_iget(struct inode *inode)
 	i_gid_write(inode, raw_inode->i_gid);
 	set_nlink(inode, raw_inode->i_nlinks);
 	inode->i_size = raw_inode->i_size;
+	if (S_ISDIR(inode->i_mode) &&
+	    !IS_ALIGNED((u32)inode->i_size, minix_sb(inode->i_sb)->s_dirsize)) {
+		brelse(bh);
+		iget_failed(inode);
+		return ERR_PTR(-EIO);
+	}
 	inode_set_mtime(inode, raw_inode->i_mtime, 0);
 	inode_set_atime(inode, raw_inode->i_atime, 0);
 	inode_set_ctime(inode, raw_inode->i_ctime, 0);
-- 
2.43.0

