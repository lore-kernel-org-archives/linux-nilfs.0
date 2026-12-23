Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798066299;
	b=ghlZAMM4cahKvFN+hFHlA5v9hcTcDvPqukalszrbBtY9YUHPtwIMUGUj/jkAm2xUUwHF
	 Avj/vSYKqcYOp1J4zQv+Cuk+nXg4P1ublARSe8lw12xfYxcd4iAZXNYElxdtNDAw4JrWp
	 5MWQi55pr7eTiBfmgID4QAbJ8b6PYi98TdXx9+zJCSHPy0WtsN79ovo+0x8xMHMZs1FC/
	 fjq58s+2221VgzJNbfg53B9ngxdJiZuFruV/3DUSBK3qbVisghr2yy27vXr0EOUd978Lh
	 BWK3c+mXg6JSJHRigH9dp6Fd6O27/fg6c20qBKEPJ/K4kSqH1S+C0FZmyNuO9Xxfq7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798066299;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cyS9Ip7f+A2vLu8ySy9W3FI60cHxowqkqSp+U41tMe4=;
	b=SPy9LN1Sdo2oK8zD3jDeR+m1GM0uNNgrFXkU/jeX/7ufirYMnGSrnei3M+jOClWyFRGd
	 l9u1SYskEyOcIN8F7Yq8euHJwM8R3IA/NhMvakyLa146xO4m4HwZaiBxxP8CC3/LBBTay
	 MtdLG3//nDEXpF0LIb+RccSVWjThuFKxUpHfJfmCmCKeuNHyrlV26FhbPZkfXRgXxmoxM
	 Hf4MTOsjdhA2zJqWJurJU4q03aILqwznRJlAm+XgdHLU4p3+zUehFZ9MegKHVb/YEoaaS
	 rfeV6tIruzLKNmyNIKeURkCrI7k5wQtU0zuxzKjoiTPy+9rlh14obuZFnSYV7K15+VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a5vGi+D9;
	arc=none smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73C96606A69F
	for <linux-nilfs@vger.kernel.org>; Wed, 23 Dec 2026 22:51:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73C96606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a5vGi+D9
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-91e7af9a67fso15780346d6.2
        for <linux-nilfs@vger.kernel.org>; Wed, 23 Dec 2026 14:51:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798066297; x=1798671097; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cyS9Ip7f+A2vLu8ySy9W3FI60cHxowqkqSp+U41tMe4=;
        b=a5vGi+D91nORmW6O1wH6mOyNMhgjIMAt4BxMA8VewMWrNw5XuX062OcDHEju3Txjvt
         5DQlRvHNva1r/uZ3u8xTBDO4LSEscktIaoMBYkCp9O8Wkc7s52oqV5l45v4a6+fl/T8k
         BaXCKlHyzN9Flmev7QL6fCEsfA6qxrMRLb5THMPu/8BFcNQgdKg96x6ShFkAEFqx3RWs
         cLKdFyKoLAu3cwgwE27wTIRjiZsw9CArqJsyKC0L3yXSAWlcyBNmXyJW0ahIlqE//Jei
         bDjMSn22hHRGlC2HQNi8gMzVOI5RgNK6R/rWeStaJRoZmC8wHHVt4EDdTPjAUFl1v6xX
         zUIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798066297; x=1798671097;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cyS9Ip7f+A2vLu8ySy9W3FI60cHxowqkqSp+U41tMe4=;
        b=mw7iCs4TGmtb+3z5E2sPpLBVC6qUCHAMdwVnez+CZKphWku72YQWdWjNYfdxdd8i/x
         kgF6RgbZ2JJh5PAqG6wy8v7LFTnG5Gg/2gRGuZDXH2/a9G0u2OhKsexcNlGA0PJOKSWh
         AyMl7R5xAeQG2G1W3YGD9f2RvNRxkLXp4ujTr6EliAmVJCI6OQZW8wwNSsztxIcI8/X5
         NEPOdIBp9nGLFwapjl+UcIc0xrKzRX1zckiTq5dfkjEDhGB1idZhdmzjQ3DKUU3Ul2ns
         kQUex/Vyq+kvO5OdGWJ00hk0EtE0/DaAA7pJZjeuVDUFmEYhxkWzIVYQwYAKqASeTSym
         6oWg==
X-Gm-Message-State: AB4q+uETwFsc3hr0RJxP9iP+ZCVQ4NC/1k2xT/z0NoGFVghL9Snup0Wj
	CnG5Pbh+iRxQTYDvNkojS4upCU5PIhC7d7u8AFn9wVvIEa9UqQCuFepv
X-Gm-Gg: AZFdTZcBqQP/tWcVSGGYM/RhiUgG5IGBTcWtN+dpHw/qekZGJiBqyrMOXS5BNFT83XR
	4oWmbH2qJ3f1rv2mDmh5xb8l4W4M6bSSV3sZelGAH7awg0DWQizx0r//0rgzCScGgM0fC3QEJnb
	pAIC6Qo/Z3GW5+iIhu1Bd+p5Znld8hTt6KOiSYl5alcnrtSwKWhO/F7utLaai8nF+pusd6XcTW0
	Vxfp7BvATQt9dQqhbUjC2b9leI0wTLe8yIh0/Lzvsgoii0vt4o7wi4d00fyz5h7aQDFvJvc0PQA
	L4E8nsgnm4eYSu8jf2cqRv6syyDE24bIGn/y8HGvmOZ0Gkpc/L57XFe8akKvDdWORUDUJ6RgFRd
	dNYpbmw3ehu3GxA0bWmwjalrYTTiT/zWeRxsF9kh1geQjMftyCL2f/sshFg3Np7egAQElC8MzCt
	ccYr822N47BzUyHYAXoyAJe2iNgYIM0SzysF9RGXupY8KpwbdEC04TVCWRZN2MtizlAAeWUU2Yp
	OWgxAMurkFdZT1P34ctZ+z1n6Yvc/5im9pzJFt7LuZVGPEHG8aQSreENJvq5o/IUBunS9k33Y3O
	9RAcZb8bRcn1TL/ILr6yQGxOgsyjjdZCXE+llvieIBCIiR+OYg82SrVdlGoejWSJFKOzG+ek0HP
	Z4Jwwd0mcrhrVQXy/51vp0nB3Bw==
X-Received: by 2002:a05:6214:230b:b0:924:72d7:e0fa with SMTP id 6a1803df08f44-9249fe48149mr136020246d6.31.1798066297378;
        Wed, 23 Dec 2026 14:51:37 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246edc58a6sm119159676d6.5.2026.12.23.14.51.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:51:36 -0800 (PST)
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
Subject: [PATCH v2 05/10] ext2: fix 32-bit directory page offset arithmetic
Date: Thu, 24 Dec 2026 01:51:16 +0300
Message-ID: <20261223225121.304-6-ndokutovich@gmail.com>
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

ext2_last_byte() stores inode->i_size in an unsigned int and subtracts
page_nr << PAGE_SHIFT in 32-bit arithmetic, so the byte count truncates
at the 4 GiB boundary.  ext2_readdir() computes ctx->pos as
(n << PAGE_SHIFT) + offset, which also truncates on 32-bit kernels for
page indices at or above 2^(32 - PAGE_SHIFT).

Use loff_t for the last-byte calculation with a 64-bit page offset.
Use i_size_read() in ext2_last_byte(), ext2_check_folio() and
ext2_readdir(), and i_size_write() in ext2_rmdir(), for the lockless
exportfs reconnect path that does not hold inode_lock.  A loff_t
last_byte can be non-positive if i_size is corrupt or shrinks
concurrently, so clamp it to zero and make ext2_readdir(),
ext2_find_entry() and ext2_empty_dir() skip the page scan when
ext2_last_byte() returns less than the minimum entry size.  Release the
kmap with the original mapped address kaddr in the readdir and
find_entry error paths.  Use ((loff_t)n << PAGE_SHIFT) + offset for the
readdir position.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 fs/ext2/dir.c   | 69 +++++++++++++++++++++++++++++++++----------------
 fs/ext2/namei.c |  2 +-
 2 files changed, 48 insertions(+), 23 deletions(-)

diff --git a/fs/ext2/dir.c b/fs/ext2/dir.c
index c2ab803c84a6..de6d95d8113e 100644
--- a/fs/ext2/dir.c
+++ b/fs/ext2/dir.c
@@ -74,9 +74,11 @@ static inline unsigned ext2_chunk_size(struct inode *inode)
 static unsigned
 ext2_last_byte(struct inode *inode, unsigned long page_nr)
 {
-	unsigned last_byte = inode->i_size;
+	loff_t last_byte = i_size_read(inode);
 
-	last_byte -= page_nr << PAGE_SHIFT;
+	last_byte -= (loff_t)page_nr << PAGE_SHIFT;
+	if (last_byte <= 0)
+		return 0;
 	if (last_byte > PAGE_SIZE)
 		last_byte = PAGE_SIZE;
 	return last_byte;
@@ -107,9 +109,13 @@ static bool ext2_check_folio(struct folio *folio, int quiet, char *kaddr)
 	unsigned limit = folio_size(folio);
 	ext2_dirent *p;
 	char *error;
+	loff_t i_size = i_size_read(dir);
 
-	if (dir->i_size < folio_pos(folio) + limit) {
-		limit = offset_in_folio(folio, dir->i_size);
+	if (i_size < folio_pos(folio) + limit) {
+		if (i_size <= folio_pos(folio))
+			limit = 0;
+		else
+			limit = offset_in_folio(folio, i_size);
 		if (limit & (chunk_size - 1))
 			goto Ebadsize;
 		if (!limit && folio_pos(folio))
@@ -293,7 +299,7 @@ ext2_readdir(struct file *file, struct dir_context *ctx)
 	bool need_revalidate = !inode_eq_iversion(inode, *(u64 *)file->private_data);
 	bool has_filetype;
 
-	if (pos > inode->i_size - EXT2_DIR_REC_LEN(1)) {
+	if (pos > i_size_read(inode) - EXT2_DIR_REC_LEN(1)) {
 		ctx->eof = true;
 		return 0;
 	}
@@ -306,6 +312,7 @@ ext2_readdir(struct file *file, struct dir_context *ctx)
 		struct folio *folio;
 		char *kaddr = ext2_get_folio(inode, n, 0, &folio);
 		char *limit;
+		unsigned int last_byte;
 
 		if (IS_ERR(kaddr)) {
 			ext2_error(sb, __func__,
@@ -317,18 +324,23 @@ ext2_readdir(struct file *file, struct dir_context *ctx)
 		if (unlikely(need_revalidate)) {
 			if (offset) {
 				offset = ext2_validate_entry(kaddr, offset, chunk_mask);
-				ctx->pos = (n<<PAGE_SHIFT) + offset;
+				ctx->pos = ((loff_t)n << PAGE_SHIFT) + offset;
 			}
 			*(u64 *)file->private_data = inode_query_iversion(inode);
 			need_revalidate = false;
 		}
 		de = (ext2_dirent *)(kaddr+offset);
-		limit = kaddr + ext2_last_byte(inode, n) - EXT2_DIR_REC_LEN(1);
+		last_byte = ext2_last_byte(inode, n);
+		if (last_byte < EXT2_DIR_REC_LEN(1)) {
+			folio_release_kmap(folio, kaddr);
+			continue;
+		}
+		limit = kaddr + last_byte - EXT2_DIR_REC_LEN(1);
 		for ( ;(char*)de <= limit; de = ext2_next_entry(de)) {
 			if (de->rec_len == 0) {
 				ext2_error(sb, __func__,
 					"zero-length directory entry");
-				folio_release_kmap(folio, de);
+				folio_release_kmap(folio, kaddr);
 				return -EIO;
 			}
 			if (de->inode) {
@@ -340,7 +352,7 @@ ext2_readdir(struct file *file, struct dir_context *ctx)
 				if (!dir_emit(ctx, de->name, de->name_len,
 						le32_to_cpu(de->inode),
 						d_type)) {
-					folio_release_kmap(folio, de);
+					folio_release_kmap(folio, kaddr);
 					return 0;
 				}
 			}
@@ -389,21 +401,27 @@ struct ext2_dir_entry_2 *ext2_find_entry (struct inode *dir,
 	n = start;
 	do {
 		char *kaddr = ext2_get_folio(dir, n, 0, foliop);
+		char *limit;
+		unsigned int last_byte;
+
 		if (IS_ERR(kaddr))
 			return ERR_CAST(kaddr);
 
 		de = (ext2_dirent *) kaddr;
-		kaddr += ext2_last_byte(dir, n) - reclen;
-		while ((char *) de <= kaddr) {
-			if (de->rec_len == 0) {
-				ext2_error(dir->i_sb, __func__,
-					"zero-length directory entry");
-				folio_release_kmap(*foliop, de);
-				goto out;
+		last_byte = ext2_last_byte(dir, n);
+		if (last_byte >= reclen) {
+			limit = kaddr + last_byte - reclen;
+			while ((char *)de <= limit) {
+				if (de->rec_len == 0) {
+					ext2_error(dir->i_sb, __func__,
+						   "zero-length directory entry");
+					folio_release_kmap(*foliop, kaddr);
+					goto out;
+				}
+				if (ext2_match(namelen, name, de))
+					goto found;
+				de = ext2_next_entry(de);
 			}
-			if (ext2_match(namelen, name, de))
-				goto found;
-			de = ext2_next_entry(de);
 		}
 		folio_release_kmap(*foliop, kaddr);
 
@@ -697,19 +715,26 @@ int ext2_empty_dir(struct inode *inode)
 
 	for (i = 0; i < npages; i++) {
 		ext2_dirent *de;
+		char *limit;
+		unsigned int last_byte;
 
 		kaddr = ext2_get_folio(inode, i, 0, &folio);
 		if (IS_ERR(kaddr))
 			return 0;
 
 		de = (ext2_dirent *)kaddr;
-		kaddr += ext2_last_byte(inode, i) - EXT2_DIR_REC_LEN(1);
+		last_byte = ext2_last_byte(inode, i);
+		if (last_byte < EXT2_DIR_REC_LEN(1)) {
+			folio_release_kmap(folio, kaddr);
+			continue;
+		}
+		limit = kaddr + last_byte - EXT2_DIR_REC_LEN(1);
 
-		while ((char *)de <= kaddr) {
+		while ((char *)de <= limit) {
 			if (de->rec_len == 0) {
 				ext2_error(inode->i_sb, __func__,
 					"zero-length directory entry");
-				printk("kaddr=%p, de=%p\n", kaddr, de);
+				pr_err("limit=%p, de=%p\n", limit, de);
 				goto not_empty;
 			}
 			if (de->inode != 0) {
diff --git a/fs/ext2/namei.c b/fs/ext2/namei.c
index a5b5aff1cfb4..2924171799a3 100644
--- a/fs/ext2/namei.c
+++ b/fs/ext2/namei.c
@@ -308,7 +308,7 @@ static int ext2_rmdir (struct inode * dir, struct dentry *dentry)
 	if (ext2_empty_dir(inode)) {
 		err = ext2_unlink(dir, dentry);
 		if (!err) {
-			inode->i_size = 0;
+			i_size_write(inode, 0);
 			inode_dec_link_count(inode);
 			inode_dec_link_count(dir);
 		}
-- 
2.43.0

