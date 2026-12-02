Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181354;
	b=GiJhPzlLT0lwO+qG5yFojOg8huCGj+Xp9NwIrilPsKx8EUVjV5AxgtG89blH5hJrv2v/
	 ogjYrGphxcA7vl+jDmCdEk405Omeux6zAR1c/wsTcmIX5LckmgPTSR6D4qDwjyeUimu3l
	 rw82SUKeHE50zaVjoYiINeAXu7DwKUAxCsswTD5vhzpdeKS/VtLv8HU4GvpbeROLlXENH
	 UYTnyXqEYJVJN+N7gYH+ytTbpWtFMQwa3PzXkj8Eyi6wwGsA2BVSCglttkT1JHBoq5rgu
	 zLgiv5GOglvdWksLU/Owbk1WZjJD2ZIPo1/qMXel8QWZoN94fWCtbMngNqLuoD5eYYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181354;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dsMOg04HCvvGHQ8TTJc5OfUZe9JCoJtmcuYMuIaaQJo=;
	b=IXtG6S7nJtM0XI+Oeo2oBICJq0J7pTJxM21aqOBwlPE5vQYrkPdnaPcQkHgoaLV+AsF9
	 B/4CHx+sKC8JFcXCAIioMu+PEIWjkGJK2I0hRAjuCPkMBeyU/jq63NwAs0X/BXaPfQB2a
	 9rCF9ekxnO8+pWQQIeJ4QpvvzPBOJjw+s5DRMaTN36jeMhC/BIm5Jmgw2Nn8Q//s9LKJd
	 ism2oZKwPluzPuTzDIFIROIIQR0daiio8uCh0wgSR5+KknbjVb9Uq8cZ1T+30iS4gciE0
	 R10vG31Tn1OF2LkWk+9aSsTtB8+cHp7prvdN60JFa/3D8N7jw1CN6RqureU8vkvXOUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rRkowtHk;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F34F7606A32D
	for <linux-nilfs@vger.kernel.org>; Wed,  2 Dec 2026 03:15:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F34F7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rRkowtHk
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so63865815e9.2
        for <linux-nilfs@vger.kernel.org>; Tue, 01 Dec 2026 19:15:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181352; x=1796786152; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dsMOg04HCvvGHQ8TTJc5OfUZe9JCoJtmcuYMuIaaQJo=;
        b=rRkowtHkji6yV8+GTv/AFyDKEXrXYr1AqbDuypCMHxfAtwx5bbLuUQdL5f82+TTy8/
         JUgL81PaWEVuOPZc2A+nNXyAh0+C4z6JadTlA/KB0Xsj3Ud1pZeWg12a29mhoe0pc3eG
         ePcdaLI+F1kt9cdHEpOkiVNrp1hnJBmbCYaHsHp+MWAQO5HerPCPhRCW693LFDxSUNtC
         G97Bh+9zFyc867d/zI9vcFViMr8N79QS/lBa6gfWxQYheMOacDzh7tbrscJmMKjVygR2
         eC6yxNaxtqMBDV8CkI6RtUfeQITVFGfEOGhYqTKC5cN0tymdGKHrJW8pGrdzHQZNL7E/
         l0lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181352; x=1796786152;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dsMOg04HCvvGHQ8TTJc5OfUZe9JCoJtmcuYMuIaaQJo=;
        b=aBrxQ02sGeew1OYOo5orxQcNrOqoSckzGgPmuqPjAitzyWgu+iEa4X7H8A2D6jZKMY
         UUj2DQvY76gT4D6NKKWL3fayjCN+FT8M6Mpf3kbaD9eGJcrw4gs1CnlEAehXXp9MZxnC
         NsfLYjX5u073viSTg4lQQ//j1d82FWS7ZIEHSJMhTDvdtWGT+WQra3FiVN5b0jECRW3j
         JNLgLgt4f1Z0kOyZ5cXXKZpK1WXkfAEXeJt3vqHDfkGmnlWqqb6fkphWoy2np9Za65fx
         36LdqbAssUT+ohmgpOdSeaSH19NTmLpwQuv7+ay6fJ3GwP5jnabcZREd65OCJzqTDvCx
         inpw==
X-Forwarded-Encrypted: i=1; AL+hErGxzZpT9gHWEEGSXNRNbClwOSjlescggVsvNInyRILxWrMeFKU6kfryVjSYLSwx9gEVitFxoc/2ahAgQw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/LFUnAzfwK/Y+CA55aHhN8V4DtY9PMfRQVjUdwQWUBqQ1/hUHD
	UTFQOvI/e9Z/Gif3UU9l54GuB6n3Ociuaio/0AvgsjF57ySnsZn7G+Xo
X-Gm-Gg: AZFdTZe94Q4tT8BL9biSi/lcMPGD+0N6COub9K1DrSKEnmbahD1scpu3wGYadRky0d8
	feRIe8/R+pT567n7g8p40mWAtHOqrnnm377ScKjIb/xcoT4+MPbupaoms9ZpfSIot/eUnZL+qQl
	/+ozeS/pBQWO/lqyPLCvgz42w7q3bJZ6iC+2x6oouOBy0ACU6WNAerBm4m14vYASCXwT1S/RE3r
	5D6l8+aUgRyJhEDWUKVtKCQq+KhlFpdNS18/8u3KJAal8JIDo4/M1NS+vB9gvX9ipvPOBpaFvpm
	ojioual70tIVGDrLcjJHvKANkBhamiUTJ/rvMPsjxCYYGvfctcR371kUCel9MF6XtpAEe8gapWY
	8rG/266MkbG9Tmpq7Qq37/xYfbkO1OuKKjzatETpWihmeMl2SHdOOtfiQPUCbWz0PVu6BP8uxj2
	mPdFfNAJ3u93u04ijdBGCoc8aS1ElbSNzpfGvs6P/NSHE5+TjhHA9VIG7umg9RXfObjvUptIYFk
	+GIqnPhfd/R/yd6IUX2LonsGSzoJ31V2JECp7SFyhzOOB0D/i8by42c5F3D9D4TFhr2m4MvHeEv
	n+/hEHX4L7YDF7nndqP38AhboaYr40b5Ts1THg==
X-Received: by 2002:a05:600c:8b83:b0:4a3:59c9:a747 with SMTP id 5b1f17b1804b1-4bb8880642cmr733921005e9.17.1796181352425;
        Tue, 01 Dec 2026 19:15:52 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb4341sm73334766f8f.4.2026.12.01.19.15.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:15:51 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	Ryusuke Konishi <konishi.ryusuke@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	linux-nilfs@vger.kernel.org
Subject: [RFC PATCH v2 06/22] nilfs2: Test PAGE_SIZE at run time in the rec_len conversions
Date: Wed,  2 Dec 2026 03:15:09 +0000
Message-ID: <20261202031533.1665444-7-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202031533.1665444-1-ericcurtin17@gmail.com>
References: <20261202031533.1665444-1-ericcurtin17@gmail.com>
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

From: Eric Curtin <eric.curtin@docker.com>

With arm64 boot-time page size selection PAGE_SIZE is not a compile-time
constant, so it cannot be used in #if.

Replace the #if (PAGE_SIZE >= 65536) blocks in nilfs_rec_len_from_disk()
and nilfs_rec_len_to_disk() with ordinary C conditions. The compiler
still removes the dead code when PAGE_SIZE is constant.

No functional change for compile-time page sizes.

Signed-off-by: Eric Curtin <eric.curtin@docker.com>
---
 fs/nilfs2/dir.c | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/fs/nilfs2/dir.c b/fs/nilfs2/dir.c
index 7686ca9228fc..afc05387f946 100644
--- a/fs/nilfs2/dir.c
+++ b/fs/nilfs2/dir.c
@@ -38,21 +38,19 @@ static inline unsigned int nilfs_rec_len_from_disk(__le16 dlen)
 {
 	unsigned int len = le16_to_cpu(dlen);
 
-#if (PAGE_SIZE >= 65536)
-	if (len == NILFS_MAX_REC_LEN)
+	if (PAGE_SIZE >= 65536 && len == NILFS_MAX_REC_LEN)
 		return 1 << 16;
-#endif
 	return len;
 }
 
 static inline __le16 nilfs_rec_len_to_disk(unsigned int len)
 {
-#if (PAGE_SIZE >= 65536)
-	if (len == (1 << 16))
-		return cpu_to_le16(NILFS_MAX_REC_LEN);
+	if (PAGE_SIZE >= 65536) {
+		if (len == (1 << 16))
+			return cpu_to_le16(NILFS_MAX_REC_LEN);
 
-	BUG_ON(len > (1 << 16));
-#endif
+		BUG_ON(len > (1 << 16));
+	}
 	return cpu_to_le16(len);
 }
 
