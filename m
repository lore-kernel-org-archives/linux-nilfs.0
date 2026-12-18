Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617410;
	b=qMUh5cs9CdlYTwv9B01duNz5hAT9e+OuAYVdIkb7FwQDfH8OR53CNrMSne2goxXlb6Mv
	 kXGS6rg9L0+d/kFcgPr4iRksFO2L7dJJBtNUyqTfKUB9T8/l99nunyOQ+dQsRXuin/n4P
	 qjFRBiAJELnMBL//matAvQ3BNN7O5f0ElOHXXHREVALW8CcBce9HdW8k8WC/MoQxU+99A
	 WQ29ROLLv5I5u7YAOAX14fmTae7XdgSkMVP4uswwuGjsgpmE7v0wpnnsMxlT4zG7cdtUs
	 8GKKGjU0pPcREcHsbKTp59/lXnzaFxYx1b0e2DV11ItaQ9cZUnfO6qPLOeHFEkBr9qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617410;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gjHliXluKHeu9/fKtjTJ3j6ywKneC0gjfYjkDPIfCxE=;
	b=1b1URSvHjuglnNuHI96tJq2LcKKSNnMvwdo6cT+Ih8fRx67O4o+bGryAsb55gLrAsCCJ
	 d5BGQpLsHk8Y68x5oJ6o6vo558goTWV/EAeEYJPN7cbI+hev0PMIj7vNZJUPi84DhaVP0
	 NtjfILthTmjmsAR3fSp9clce2iYtkQ2shBcqr8E9zfD/clJLtKWqWXfPyKGelA6WXYx9j
	 q+89B5poz7HiKi6XxolYobNIa7lZgsWATqvNzipdbsZnwR3iIAYGY7KJnp3M9pxmO75tR
	 LgdNTydl2o1N/oroKyaXxLALj+cORuUvA8ZPF2Gk5hkDG8dqPc9x9GF5UnXSOb90Xgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H1y3LrQn;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDB8A606A686
	for <linux-nilfs@vger.kernel.org>; Fri, 18 Dec 2026 18:10:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDB8A606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H1y3LrQn
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-930c0f9c1b1so294168785a.1
        for <linux-nilfs@vger.kernel.org>; Fri, 18 Dec 2026 10:10:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797617409; x=1798222209; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gjHliXluKHeu9/fKtjTJ3j6ywKneC0gjfYjkDPIfCxE=;
        b=H1y3LrQnB1CAFATIkiqhohgSRFH7aQTx0W9AO78uRZVQ3NUNRmPd0rYAX+aG3hVe7R
         Ke+9CHiqtT0CF2sq8wrSWWO3MyVokr9w43KQ5ukjWn1BkRBQ+d58/g2pFqzKLppjQV11
         i0G8EVsZ3asyyc35vvVbubHWnaTmOnh9JM0d0DkDf2Hq7xpkZ7WfJgfgFYpmEzc1LEnP
         CThNyczhbey839xS6070YiTGD1oB/gleo4rctI/wzuM8Z77bdmay/w3ARov9GEDq65+7
         ADyCVw7Zklxo1mu5kGibD/sqBqqDV6rSUNU0Y+DqVUo6VFZZ/U/7GoAmIA3Zq8NSMoTq
         eDrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617409; x=1798222209;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gjHliXluKHeu9/fKtjTJ3j6ywKneC0gjfYjkDPIfCxE=;
        b=t5rv8hdKPeXtyEh5wYOOdW0vBIVgcPJjglxlDngMiGwx8xIxIibuP4ewMBkfMXnQKq
         hl6XqkU5EZdvXzkCxEkpc4MGwe0yCWuXI7x2uUzu0vxQgDsk4HcH8WGjq3+ZB1EIm9Nh
         S8rceMfH7PzgKF0FzU6NdDqIYspo852pxyOVdgqpGvXTEIL3b/0VY66Oq4kfnCE1+hW3
         tsDHjklipI1ObS4+x3SjZjbQBVMmYW6GC40Bq5Fb82rtYTZF6k/5fD/L8jUTIB/RGlpi
         k3npAywSzWfwFQETZ1t/8poK2/Fq93wDWyY14U2iHZ505nX3xU8fURKvXRE6GBCiTeJI
         8a5Q==
X-Gm-Message-State: AB4q+uEZB7KDUThgycIl4G+uH14vTLKLJJ9S9uqmeUjkhseHD40+VFpw
	zp3ghho8x4N6JvTPRa3fvDeI46amJq1pOKDA8Tw8yzAq1Gb+E6SA80Fs
X-Gm-Gg: AZFdTZeyPwBAKZiVnGyk2gxXXdREUrjghi5jjP4MsgYOFIxccBZLWRRofRnjWyqmjOw
	QqU4kQbPQp4jqib6tMI8fgaROJPj5+HHth3IqxMzXPnZn4FdGDEQ7qVbYPf1OSKX2hYFfAuRMPd
	DMuZSxEoHn0daXJfbcJxbRCFprQoa3LZAsH1WLek2y+OtEbevAFWbAzR8W8d/lpIiwgqf2fZ61Z
	sd89QMLr6pu8pWSXyaWsir331gXiOD2CnnjB364+0eOmfiu2kRetNQaT4dyjMQDAWrbyszJLnQs
	P7jblKU3EFKPs7g+ovYlhkKm3K1XuBrLQTbnCM+4Jw2Q4pwbC/9DaL/kioSAwP8sNpuRL/350xv
	v1KjCP7nuXV4DYTRIkFxGTYoLUI/jz4WC0bi24T+971FtJ/JPXsKwnzsXqx0bsxjPhOU4qBKvHO
	3VWFQfdbWQMDHiE6ocz7kHHJvI0CXfqNLEWk9Q65s0eqdsDioIe4eeBzcdyr/L4uUf5T5/E9Ho7
	5eLkXvgHQTOt6mPLYVJ3JqbHjVtjc93X5/dXYyzPQQ8yWKMNXUZFsaSeRqj/VShwDjeEzwxhyc3
	3pn+ZB2Uofh1ase9EJZkPlj6R48WZQx3W7KhqTPqU0dy0XXGkFnfXIKgCSMjaFdHCXNsxg7CbAC
	VW8XBPMpojOk3fprLG3JI6ppKIg==
X-Received: by 2002:a05:620a:a90c:b0:94a:8f4c:7d97 with SMTP id af79cd13be357-94f12e8bb3emr847511785a.51.1797617408730;
        Fri, 18 Dec 2026 10:10:08 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357fa986sm76541246d6.18.2026.12.18.10.10.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:10:08 -0800 (PST)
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
Subject: [PATCH 6/6] fs: fix 32-bit truncation of directory page count
Date: Fri, 18 Dec 2026 21:09:46 +0300
Message-ID: <20261218180946.77-7-ndokutovich@gmail.com>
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

dir_pages() computes the number of pages in a directory as:

    return (unsigned long)(inode->i_size + PAGE_SIZE - 1) >>
                           PAGE_SHIFT;

The cast to unsigned long is applied before the shift.  On 32-bit
kernels this truncates inode->i_size + PAGE_SIZE - 1 to 32 bits, so a
directory whose size exceeds 4 GiB - PAGE_SIZE reports a small wrong page
count.  On filesystems supporting large directories this can cause readdir
and lookup loops to terminate prematurely (UFS2 and nilfs2 support 64-bit
directory sizes and s_maxbytes above 4 GiB).  The preceding patches fix
the 32-bit page-index-to-byte arithmetic in ufs_last_byte(),
ufs_readdir(), nilfs_last_byte(), ext2_last_byte(), ext2_readdir() and
qnx6 last_entry()/qnx6_readdir(), and prevent ext2 directory growth past
its 32-bit on-disk size, so that those paths are correct end to end when
dir_pages() starts returning the real page count.  Keep the patches
together for stable backports so that this patch never exposes those
shifts.

At the 32-bit MAX_LFS_FILESIZE limit, the rounded page count still fits
in unsigned long.

Perform the arithmetic and shift in 64 bits before converting the result
to unsigned long.

Fixes: b57c2cb9ea1a ("pagemap.h: move dir_pages() over there")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 include/linux/pagemap.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/include/linux/pagemap.h b/include/linux/pagemap.h
index 73af18a37367..76e826cfcbe4 100644
--- a/include/linux/pagemap.h
+++ b/include/linux/pagemap.h
@@ -1632,8 +1632,8 @@ static inline size_t readahead_batch_length(const struct readahead_control *rac)
 
 static inline unsigned long dir_pages(const struct inode *inode)
 {
-	return (unsigned long)(inode->i_size + PAGE_SIZE - 1) >>
-			       PAGE_SHIFT;
+	return (unsigned long)(((u64)inode->i_size + PAGE_SIZE - 1) >>
+			       PAGE_SHIFT);
 }
 
 /**
-- 
2.43.0

