Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617394;
	b=19jD62Te7mkiZ2XtFcWqoBpB4bFsuUB8yqUhUx8z55e5xrYw+ty5oZ506H/zrdkFLwEy
	 tTAQate70QQW7g5vW7kQxvJ+q6lbg94dlnk2DKjQYqi3ZyRxQ/tKaLxwLXQW1Ko4x+U5z
	 T9ZYIVWuyOXUS0KzLMgZok6GSxDa0F9y3UJ7BrJJWPMJr1mZt/lGFipjLx/pic905SYHX
	 GpPiP8ZvRgacsexdGNo5dTO4R7zDHW/Q3sLnzqXVQoHKK63kR7YUuAaCOy2rm8K8yn+Fa
	 Zm3JM6Cq1cSKoqPY9+vvUZXW9OsJj8pusX2N8f8/ecVv4t/4BsqcZ+kB5Usy7vDaciA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3DwwycyzKOz0dMn94CQCI+tjNF3zceuYpN5KgfSh774=;
	b=OWpGtuZh6eZdWnETrjeLTLeDAwGjAefR5GZcPAImmLbHywW/AmXd3mqHrwjwJT9nr6+7
	 Fveacg31Vj3yBn7dHrarSh8SCa6nQcwwVFsK4nspwOC/eQ0x+AlFpjhS7SHNSh8bMzRWo
	 deIn+prQjaBAyoQilmhvAsogPSZHp1O/OkTVwPd8nbZIdp5iJP4oDDy90BFA8ABXPdZAf
	 gpks/ABlAT9DWKjsDyF5G5TDYqZSMJRzprQNlc2s6q1tpAmDvGvQ2980SMkmn98QPzTZC
	 nsmYuKXnmSo0USbCfkSt+za1XHXABMK16iUE6uoBuIuJCTXpyzD8sq5/CSzu1AWiRfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sWD5dOAJ;
	arc=none smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2A3C606A338
	for <linux-nilfs@vger.kernel.org>; Fri, 18 Dec 2026 18:09:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2A3C606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sWD5dOAJ
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-9243d1d479dso18248176d6.2
        for <linux-nilfs@vger.kernel.org>; Fri, 18 Dec 2026 10:09:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797617393; x=1798222193; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3DwwycyzKOz0dMn94CQCI+tjNF3zceuYpN5KgfSh774=;
        b=sWD5dOAJznaCaUtWcKu6XqfCukMmVX39VhDcVgJl31paUD3z0fvsy5Skj9NjzBKsIp
         XuonvwVTxrty5A+VL3mill3NoOIQyeWG7f9xK5XwJfq1LIXqB+UC7JFMhv7nVYP4quv5
         C2wDDt5g/wsNnCgFRQbc/BzKZP/jfU/R4oaS3qnUex8Wx2qdpYeIYyPqzAnjEaVAm3nV
         nYFubhfHK/nHKnHYkoT/cjHq+lLJReiBpSC2Fl7OczUDdGY1tORfiapjrTB1jiu8fD+L
         K2EcvycCtv0Cr6YSzTyAqbndHCEQ1xZSG/2iUqYdetdW68EH49rE5jAFiSQsLlmG+SJ7
         /SFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617393; x=1798222193;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3DwwycyzKOz0dMn94CQCI+tjNF3zceuYpN5KgfSh774=;
        b=Ri3TXNzqnmcTyhV4tIqHohRIkwZMjOcPluFc5HPapo43+L1XkgJXc9RUM/2oZ1ObQM
         TfRTR6eRzpXL+mYakisgphFJbMgLMTfdUTF97cZLm02GEDZvk3l229QkVFrueoFCP+On
         Qvikd2PkMHc+lD8j8IOnGugicpFh/wlJppnigKgrXJAH/ePwyl50pxar0QZgnjuvp+Xn
         lMvuMfkfmyjqhe8L4Ce0afSQX+PWQycHQwauQW5qrgTLOAvH0hIrTq57mBkAhzDwz2Iz
         SuJV+VrktRRNOhHdIqb9XrlBWPGkuWqCnw5+BnKFxgvByVtbfnW/9BVQGYegM1aRQX52
         UXeA==
X-Gm-Message-State: AB4q+uGjUqUvXsExE9N1/9zx9gLnJioK9pGl4rFJFN3z3HTIEZw2Ho0g
	G5WzvL17zYQoyeuWVRSnV2kNWnQaeza2D6Xkq1696jRVY8JjJmPYBZ9D
X-Gm-Gg: AZFdTZdRH+uEvIpYGmLJbzdTAK2xy1PXb8EAMsRO4TavoER3yoUrBJ7BDxwmFNxNDjl
	LYZ5uz4Ux9rUeVWuRTjp5loupSGb74LfIxwHnt19fPSQ1G6uwJtFJNeCrC0ed8Gnw5UDeoI52Ee
	kIaEjDaO5V+xqY9npFKsX0trGI711S3LsrjHNkG1eM28UJg30i3BPo93d8C9BRHgOfagX4L9MoE
	F2ghexoeUVWqsvyVN+q9KxvQpFYJ7wF3VoOlmh3rGa+7LeiBN3BgtAkHgNqXBSpNyAuaKtAnIk9
	dQWytYvvbur6pHGCd40MSmuRGZ8T0eHcawb+vuen2c7Z0po4a8+eCQkxzaliSIkWOSJ8erFEBuu
	lu7st1xSxpztlF3B2PpZpXU6ZMycM97vNO1l79dCUpNdNJI1ko4QcGkP42uvcwNNTKnjopbXDhy
	4873y3aJkS7KvthOyiHNM6JH0EfQWJBRkt1PbBkKkS5Ah50B/C9sKpQW81bVVX4/WfiHX87xcgV
	G53IV8u2HDubqJNCfn6N7tvigmnPTK5NHgsWXNn+j8PE2cfDa/UGjGEQ8Q5TDfXsonbGaieVMLk
	nxiDhxeH5bLwfW1Sk0Qd+fksX2Ijqanz9l7o9HSOLXvewtQd8TDmbpXThKwd3uxmfxk8KBg3n5h
	FpD6qL/LrsygJ2s5TvJHTta6KC7S1ab8uTzlrrFHztLkwrLs=
X-Received: by 2002:a05:6214:20e3:b0:921:7b03:3fa2 with SMTP id 6a1803df08f44-924534d1f99mr121424136d6.55.1797617392667;
        Fri, 18 Dec 2026 10:09:52 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924358475bfsm74482576d6.40.2026.12.18.10.09.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:09:52 -0800 (PST)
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
Subject: [PATCH 1/6] ufs: fix 32-bit truncation of directory page offsets
Date: Fri, 18 Dec 2026 21:09:41 +0300
Message-ID: <20261218180946.77-2-ndokutovich@gmail.com>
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

ufs_last_byte() computes the valid byte count in a directory page as:

    u64 last_byte = inode->i_size;

    last_byte -= page_nr << PAGE_SHIFT;

On 32-bit kernels the shift is evaluated in 32-bit unsigned long and
truncates modulo 4 GiB before subtracting from 64-bit last_byte.  Also
ufs_readdir() computes the directory position as
ctx->pos = (n << PAGE_SHIFT) + offset, which truncates when the page index
reaches 2^(32 - PAGE_SHIFT).  These become reachable for directories of
4 GiB or larger when dir_pages() is fixed; fix them first so bisection
never exposes the shift overflow.

Use folio_pos(folio) + offset for ctx->pos and cast page_nr to u64 before
shifting.

Fixes: 1eff23433e73 ("ufs: use u64 for directory size in ufs_last_byte")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 fs/ufs/dir.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/ufs/dir.c b/fs/ufs/dir.c
index e96174b738b4..def96126af2d 100644
--- a/fs/ufs/dir.c
+++ b/fs/ufs/dir.c
@@ -215,7 +215,7 @@ ufs_last_byte(struct inode *inode, unsigned long page_nr)
 {
 	u64 last_byte = inode->i_size;
 
-	last_byte -= page_nr << PAGE_SHIFT;
+	last_byte -= (u64)page_nr << PAGE_SHIFT;
 	if (last_byte > PAGE_SIZE)
 		last_byte = PAGE_SIZE;
 	return last_byte;
@@ -442,7 +442,7 @@ ufs_readdir(struct file *file, struct dir_context *ctx)
 		if (unlikely(need_revalidate)) {
 			if (offset) {
 				offset = ufs_validate_entry(sb, kaddr, offset, chunk_mask);
-				ctx->pos = (n<<PAGE_SHIFT) + offset;
+				ctx->pos = folio_pos(folio) + offset;
 			}
 			*(u64 *)file->private_data = inode_query_iversion(inode);
 			need_revalidate = false;
-- 
2.43.0

