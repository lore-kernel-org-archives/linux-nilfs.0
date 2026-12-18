Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617397;
	b=TFK4aAeKhzaVOD8ZSLqZiJWGUC/TmdMgWIzSLNc5szauNBS75M15xi9YdxzM4nhUTCYb
	 RHJSvQc51MRm53o8k4qNtXfD4Ml3pmRje/Q278ifK8rYlwajGVQXTO0ixWILPh4/1gXU9
	 3pAJ9LfHUyb93fRaMXWDjio9efUm9FMksdWumSvyySzJiOyjLodmLUQOrqb5xHm147ySo
	 HcoCBJCdsoU+v9TRqiC7tS1FTj+n8QtG1ZYf6jhUo4q/Z82KnsoE+6d1v11hzIlmx2Qe1
	 a7+vG3pSWOL25yyiJclm5wMt3HX1aXLZYxT+M03nDYunEIFvdaotdLO7cq4B4nhA/CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617397;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zGKD5Zi+yUZht7HpTKrNqO+llOdKgx17BH35PqGWraY=;
	b=euwXmrW3mpv8JTY7UHuj30izSTonKoeynxKBd+PRghwiSFKiBuUtS16O63ZsxKOAN/TI
	 URJqlX53q4/N6hNefCsrso7EKjT3YLO8qQM1oVTZrUqO01OANhOkSf5jMrgNKdaNWfpMm
	 04oWS3vCUk/w2i1x6AQ32Zl/YW1jd4IcamV7wkF9aUOYvwpPhsF/GYoik+GdX1qu9O1s1
	 lnuqs3H5W9jJyI6Z5IAY0qv/jELqEHLq4N9y8evVnAhkUYmsmyXWzrqNlakgMtK+nn4Zk
	 XdzHEgaJv3RQ6SYZ06rBjzxooKNXuhDyi/5MFhrpMTx5EtlG/u00Bhy+24MlpDV1e/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aqs52JUX;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BFD0606A337
	for <linux-nilfs@vger.kernel.org>; Fri, 18 Dec 2026 18:09:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BFD0606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aqs52JUX
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-94b0361b7cfso215271785a.3
        for <linux-nilfs@vger.kernel.org>; Fri, 18 Dec 2026 10:09:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797617396; x=1798222196; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zGKD5Zi+yUZht7HpTKrNqO+llOdKgx17BH35PqGWraY=;
        b=aqs52JUX8anhyHo9c1GZuvSBZtr0kC8xFopESrQDBPA5HjMVWamz1SJbqUymimbqZx
         FlkU2hLiFhN0rGGYoQtNfE6g+72m4WP5VURTe5iW1p938D9bpJrjqgo2VASmJSWyI1Qh
         +EQDJIumc/Jev/TRl41Lkb7kuLfJKPEoASrumRF1tJeDzLb9SiO/LEP0FPLvW8Fnah3i
         swzM8xGbmAlxLWEm0JCfI4kgISzclBzKtQpX+UoB0G8kYCUActlC/jJdxY2gBtOHLj5e
         BKsGZxACl7rVqmBH+qPK+1vFRUZXa58CzgidhBfBEluibjrm3bCfA/rcAiqbFulYXIvH
         FXlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617396; x=1798222196;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zGKD5Zi+yUZht7HpTKrNqO+llOdKgx17BH35PqGWraY=;
        b=x0c694BpSxCEM/gJZagphlkTM+tLYjj7CptU0bhs1OGj1VL9nwRYhXY9VB//miEo9R
         Vgp3mNSOSA5p97Vq/JwJ7a3JkXDw01vWzFSAZ9PmEmnR4+yLTbe2HmVywt6v9USTSqV6
         WeRceCBPRrpLc5K6CTGdG3531FjZNcsIpa0bxSxe3pEV9Eb8qDA8zX/koiW8U5lBCqfg
         Pk1T3zhGMvtqJevMc4lteEGq2XW4ipFTPCXZKY+zU29lijajSnBBwJ4L4gQuRsTxMesm
         AeWsbrMQtjcjJQPraoWK2ZAv2KUizv5bbWV0uVt9YFsZNK+0VJJkNhC+W0rX7tH729C7
         UC3w==
X-Gm-Message-State: AB4q+uHVzDeS/HFNS3YrctanDrebdu7sVjtrOlF3+OCZytUighv2Qpbg
	Ai08O5oK4q9ahUQZ/N8uRy3LVuhu0DsFZM376RleDQcZUaZlwwFISHhV
X-Gm-Gg: AZFdTZd3HmO0Ttioq5lv4n811ukVROGwvlh68NmRRSitMPPCOAcz5Fpqv69VF6cB0DM
	u0/1BF2+AzhXpcipp62+rkHpKSDS2RqSI4h6vgoeOqKGTD1FdFZKuM/Mg9YpL7mbWqU5L5Ivrbl
	Mz2VDJZVqEJJRXjDqymJTEjKhYSrcZ3iH/zuOBVSBaGjrWtqM9xUGX99ZSJ/jDtH+8GMng2lwz+
	YM0qt672Mn1u4mLoyMw6TLV0gJoZE1PKVYC9knr26hypB3EU0vz97K46+NBJbQBT9g6iOeVPCpV
	aHS1UGhbIsZpTBA8mMYWcZXmOsCK0G9RjI+y0xNu/KsMRGNcpTwyk4/9Wfl00T4dSlG+znKbMvp
	v1mIyjXvQaeHZLphcZD1UdmVNyzD8R01F83R+BXBhYkktNtRTvbTFQUV2gT/YZ88kOf96Aw7WtK
	7sQ5qwZxcoF1Uwjiz0j5g6UVdQIHLIvs+QUk3qk622qkAJa2L9aab/rkSWIrzh88DO9HcQoqlLY
	q4JtF1/h3yEjwgHGZKvzOxUkGjhj1/UktBkHER6Tr/yBozLK7G7e5ZkB4SbuIqee1lrtqTvmwj5
	esS7FFkCAFUURTTspgE1nC1xQOLhi0VR1tJwPHPTgFtt7Bsid+HJkI5GNFt+QwlQBpYUmJFk2Fu
	sK4BtikXFfU4Jp9SeeLCx/xSg8A==
X-Received: by 2002:a05:620a:4447:b0:950:fc70:1b76 with SMTP id af79cd13be357-950fc701d01mr312818885a.49.1797617395845;
        Fri, 18 Dec 2026 10:09:55 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94e49f3b6b3sm553261685a.6.2026.12.18.10.09.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:09:55 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Jan Kara <jack@suse.cz>,
	Ryusuke Konishi <konishi.ryusuke@gmail.com>,
	Christian Brauner <brauner@kernel.org>,
	Al Viro <viro@zeniv.linux.org.uk>,
	Matthew Wilcox <willy@infradead.org>
Cc: linux-nilfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/6] nilfs2: fix 32-bit truncation of directory page offset
Date: Fri, 18 Dec 2026 21:09:42 +0300
Message-ID: <20261218180946.77-3-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218180946.77-1-ndokutovich@gmail.com>
References: <20261218180946.77-1-ndokutovich@gmail.com>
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

nilfs_last_byte() computes the valid byte count in a directory page as:

    u64 last_byte = inode->i_size;

    last_byte -= page_nr << PAGE_SHIFT;

On 32-bit kernels the shift is evaluated in 32-bit unsigned long and
truncates modulo 4 GiB before subtracting from 64-bit last_byte.  This
becomes reachable for directories of 4 GiB or larger when dir_pages() is
fixed; fix the helper first so bisection never exposes the truncation.

Cast page_nr to u64 before shifting.

nilfs_check_folio() also formats (folio->index << PAGE_SHIFT) + offs in
its error messages, which wraps for pages at or above 4 GiB on 32-bit
kernels.  Print folio_pos(folio) + offs instead.

Fixes: 985ebec4ab0a ("nilfs2: fix potential out-of-bounds memory access in nilfs_find_entry()")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 fs/nilfs2/dir.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/fs/nilfs2/dir.c b/fs/nilfs2/dir.c
index 7686ca9228fc..ccbea092be23 100644
--- a/fs/nilfs2/dir.c
+++ b/fs/nilfs2/dir.c
@@ -73,7 +73,7 @@ static unsigned int nilfs_last_byte(struct inode *inode, unsigned long page_nr)
 {
 	u64 last_byte = inode->i_size;
 
-	last_byte -= page_nr << PAGE_SHIFT;
+	last_byte -= (u64)page_nr << PAGE_SHIFT;
 	if (last_byte > PAGE_SIZE)
 		last_byte = PAGE_SIZE;
 	return last_byte;
@@ -169,15 +169,15 @@ static bool nilfs_check_folio(struct folio *folio, char *kaddr)
 	error = "disallowed inode number";
 bad_entry:
 	nilfs_error(sb,
-		    "bad entry in directory #%llu: %s - offset=%lu, inode=%llu, rec_len=%zd, name_len=%d",
-		    dir->i_ino, error, (folio->index << PAGE_SHIFT) + offs,
+		    "bad entry in directory #%llu: %s - offset=%llu, inode=%llu, rec_len=%zd, name_len=%d",
+		    dir->i_ino, error, folio_pos(folio) + offs,
 		    le64_to_cpu(p->inode), rec_len, p->name_len);
 	goto fail;
 Eend:
 	p = (struct nilfs_dir_entry *)(kaddr + offs);
 	nilfs_error(sb,
-		    "entry in directory #%llu spans the page boundary offset=%lu, inode=%llu",
-		    dir->i_ino, (folio->index << PAGE_SHIFT) + offs,
+		    "entry in directory #%llu spans the page boundary offset=%llu, inode=%llu",
+		    dir->i_ino, folio_pos(folio) + offs,
 		    le64_to_cpu(p->inode));
 fail:
 	return false;
-- 
2.43.0

