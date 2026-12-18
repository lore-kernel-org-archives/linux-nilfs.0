Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589009;
	b=0FGSzlCTeZ7DEztTZgGLbz575evmt6WNPvZyUNCaFTsjZwFcgBxOkJNbNwV/FRhLWKPE
	 L/7JiII9M8RIXEmOMmvUVuIQLYXNW6Z/1SqEEH4NOH9MNSiq9lCDWRMWdnyakq0Oah0/T
	 UsBN03RjXprTmtO1pR0TmSixP2RFg5Sr4/QxC1bSfAxjL3Ex/Q9rG8K6eovp+RrnXI2ZN
	 ZeLLFTjFnpwY8iUUAZVOLx94waylYik1k+7Z/ICBm3EzhcZKLZnF61TZUH7f5Ncvjdm/R
	 nVwjUC8f4JY2at/THzskd7PSZxw0JMQtdcWLhkHZHgWgTl4DAORteB8sULwh7x7XPCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589009;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PSdvValAcH3ZgQQe7uQWSBCGVUA72dk4zn/bf/sXspI=;
	b=mad8KvQ133A6n3pZAYLCXyHMZzYmVe1bBweeUB/mDP2wjRaCP5TaGsqSCLsPVhewnhUv
	 ue1tP3XNRGuXO6pKd33ovq+jEcEC2AMmX9Q9nW4NO8Wqcm+otF9q7oUgBv7nHbyaE9uIi
	 doAkjZPEdEVwP7eY/EOrwSuKTgz4OOOI+m4OdklY3N9iP1aSv9qhD+AxXnMfaxDaHnVGu
	 BzSl0Qb7qJve/4Vhrz07a65iQ94Ncqkg8xI0WuA9d9auXUwq0QTmHv3g6hxpsxrT28QO6
	 vvLR5cYErvJIcXfM/orJ3sTqCL+pOhl7+XdalXgcw2J68Y2+OsFFwemQub+XJq38Emg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="CDQ25/xR";
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4304606A32E
	for <linux-nilfs@vger.kernel.org>; Fri, 18 Dec 2026 10:16:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4304606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CDQ25/xR
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f0b8a221acso1556445ad.2
        for <linux-nilfs@vger.kernel.org>; Fri, 18 Dec 2026 02:16:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797589008; x=1798193808; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PSdvValAcH3ZgQQe7uQWSBCGVUA72dk4zn/bf/sXspI=;
        b=CDQ25/xR6tZo2ad8qyd8VFnkx3rRiuvCL4vbAF/Jm9zEU1M6Ii0aAE3C79aVZdUXj9
         9qL/KjnntRe7+Ktm0ktQn7lhtKgU9x2CqyLJ7PoBSQUJat6wAIPE5myqFAdy9ba/+zcl
         smJ6zAUPTAQzz+hwB9lbjfykhv8RSQ8K0GUOLnBmzpoaE2LYN0nT8buFBp3HTRgk02Xb
         TPzBubcFmDV4smZxJiqhIlerefy72XYtFIQsG8JZaXQeUxN/5nKLvN3zBcQlfBR2D5j5
         XwalzCNT/rhToTYVqzBP3TUvpDjv3N2Q1jKzgUCQMmI9oFsQGpnw2reJXiN4rZi4WOZ0
         wCkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589008; x=1798193808;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PSdvValAcH3ZgQQe7uQWSBCGVUA72dk4zn/bf/sXspI=;
        b=0GTNu0jseBAkqbvemTkiNr14pBXd23f8eyRyreuvYneo8TuDbGWx/0xq3jjmZAYzTh
         uVthMbIQF/tMmXqKChBbtC+cAbGbg3P87wrNPDcquu1ZE+h+HIWmYNbJcjoHh+rPlO4m
         JeTP/4IVf4a6897FfzycEHUKEs6DfGs1ZLF5rTcraW9A5OkBnK5ZrkfLvuw9kHK4AxsG
         gJT1nz5YFFJDIr5yNFGLO4mPVbDJ97ilkHHUQhw7kLw5l19WtH3nmm3+kvYof3tqnDG3
         7rbbwGGo23LFizhx+bd1FORI6ks/Mj++mU0FLudx82q8ykjzc8i+thexCE9fFt7C189W
         AheQ==
X-Forwarded-Encrypted: i=1; AL+hErGQVzj8ikfKTEcfCiBW/7nE+bwIO9HRKr2Nfq8JF5jaGrFaoEBbXSEFV0nx8t/nkkCX8Ll/yeugWbugAw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGgI5tnkKOfAkQd+571g2AzADcC9+izd0IOfGLt00pSs2AaBiuB
	FUPchPvlvgnKLxdahhpiRQCs/l2MxmpOi0ePLRiyxRs2VnaAo27c3U7I
X-Gm-Gg: AZFdTZdczLDDZrgJLWE+3cObk+SXBXzxKPdlsSQACxSgEJFhNJzlcef0zJUGTICTGzK
	l/0QaMgyFdwDBELnCqldqTVcVUlAJogR2acVBB0PQDPJMRDKmOqV0OdnGZ9jSy2UKw4UA5m92EB
	OD4mpMZ0c1VKDF7lE7cFUA6MB1HPNCpC5y2QYU/bQfzSPnELJPayhIu+gK52RT8+7EpuZ4sloXC
	VqUF5WW8ObTT+4jbfrTHXmXSwgIqvZbNzIsYIaOiVlpb8un/CJCAwZ2YIW4tOKCPXr8+FIdwb+0
	mGsGiQJYEflSEN3uW/iqzct1iM4A9Uf5sbbfrv8GCFXXz3mfrVXIDUxxN45pABCFqwyW26nUdpC
	lt588KEiWqteG3aGy1UPUW+r7Ck11aNkZ08gitlTLkD0R4PKdEG519SLCD757h3WcLh8jefolYT
	OANhPOR7jejzswl+POoVycmq3NO5mecDrY2W9AfPt+n0+cWe16JSxwm4XvOTiD5njCdARuzgmQ9
	zeRfOi6XXgte/eRZEqbbBdtlSEru8vCiI84PSGdby02TUotEu5oJT6vWMzOjhqGMlmURHMpnZwg
	1HAiIVSjmMaSM/EgOhL69lx7c8Jz3r2AIf46E43VbjzOvpqlp5rBcQTjnl4p0tkVtquqACrg8JF
	0VnQtQ+oITct/nWOSd/i89wlpZv/dDHtXXjUod+E=
X-Received: by 2002:a17:90b:2d8e:b0:3ab:a188:b898 with SMTP id 98e67ed59e1d1-3b96f5b7220mr6649371a91.2.1797589008261;
        Fri, 18 Dec 2026 02:16:48 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96e788d9asm8247342a91.16.2026.12.18.02.16.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:16:47 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Jan Kara <jack@suse.cz>
Cc: Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	David Sterba <dsterba@suse.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Sungjong Seo <sj1557.seo@samsung.com>,
	Yuezhang Mo <yuezhang.mo@sony.com>,
	OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>,
	Dave Kleikamp <shaggy@kernel.org>,
	Ryusuke Konishi <konishi.ryusuke@gmail.com>,
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	linux-fsdevel@vger.kernel.org,
	exfat@lists.linux.dev,
	linux-ext4@vger.kernel.org,
	jfs-discussion@lists.sourceforge.net,
	linux-nilfs@vger.kernel.org,
	ntfs3@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 09/11] nilfs2: report the direct I/O alignment
Date: Fri, 18 Dec 2026 18:12:00 +0800
Message-ID: <20261218101202.241119-10-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218101202.241119-1-zwwe1f@gmail.com>
References: <20261218101202.241119-1-zwwe1f@gmail.com>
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

nilfs2 does direct reads with iomap to the block device it is mounted
on, and turns direct writes into buffered writes.  Add a ->getattr for
regular files that reports the alignment of the reads with
generic_fill_statx_dioalign(): the DMA alignment of the device for
memory, and its logical block size for file offsets.

Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/nilfs2/file.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/fs/nilfs2/file.c b/fs/nilfs2/file.c
index d1bf52b00349..9baad1b8654f 100644
--- a/fs/nilfs2/file.c
+++ b/fs/nilfs2/file.c
@@ -190,8 +190,20 @@ const struct file_operations nilfs_file_operations = {
 	.setlease	= generic_setlease,
 };
 
+static int nilfs_getattr(const struct mnt_idmap *idmap,
+			 const struct path *path, struct kstat *stat,
+			 u32 request_mask, unsigned int query_flags)
+{
+	struct inode *inode = d_inode(path->dentry);
+
+	generic_fillattr(idmap, request_mask, inode, stat);
+	generic_fill_statx_dioalign(inode, stat, request_mask);
+	return 0;
+}
+
 const struct inode_operations nilfs_file_inode_operations = {
 	.setattr	= nilfs_setattr,
+	.getattr	= nilfs_getattr,
 	.permission     = nilfs_permission,
 	.fiemap		= nilfs_fiemap,
 	.fileattr_get	= nilfs_fileattr_get,
-- 
2.53.0

