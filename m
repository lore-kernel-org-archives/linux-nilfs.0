Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798774054;
	b=xgRIE/dQjJ3uHI6Scv2QbkXCnZbxahZC7XWngqCl5oaTZLbXE/M8iTi9L+nGRt/cWsNG
	 gmk4SQ/5pHf1lV4a8OQXXqGXYMySsU7zX7uFb+ENaNhwqlGCzTZp8Ji0SR3NWEZ5VyiAN
	 o/WnQjJtzETJD92D4YJKu8qtw2Ptc8RVJnEFTGiFdLYqqlyQzqVAZgZ7HHtoWcj2OJ2ad
	 FPx9z2g+JKL9kqm+TNJGrUwOT4ZbRXi7StwRYnTpY2blqrzs7DR/73+4zVr82WGRm1Jwt
	 8BgMaH5K7gtrMkcEpFws0L6vejHsoXAUe8l0XUpll5EKjFB5Et6tOkbntiW+Lu3/YSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798774054;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=6JOdF4RERa9JYjlb9q5d0gvlNh8TjbyJfrjIfPwrnt8=;
	b=ODFoj5Ugaj456ZKUsELMEZzzvx7hLXsjJrMlDwrb1haqHCUOUYv0gos5e9jRwSUwySwe
	 +H5ucTeFyMtUZiuoJROD95fOpaDU9tSjXOY3CUhjA8WnoYbjxeBndUehgffQWAPFgfclT
	 JST9ekHvM0/+QLc3RnDl+hYRIKpVJqrej7uPjsADwwYX0b3yqDtMX5jKDq7eDSVSPeF4L
	 OHh2tEe/KcIIHb+zXXUXgnU/vbwzX1EdomA/Tf63isUfRUG9GYihpm/F7JIXEfDFr5H80
	 k1rMUp5eiIiDxptALOjU7bKiLWGEc+NbQXXWIVLpOYLotHvG5CscQOurKoe6VLtGreQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=jVziWabD;
	arc=none smtp.remote-ip=203.205.221.155
Received: from out203-205-221-155.mail.qq.com (out203-205-221-155.mail.qq.com [203.205.221.155])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93FA0606A31F
	for <linux-nilfs@vger.kernel.org>; Fri,  1 Jan 2027 03:27:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93FA0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=jVziWabD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1798774042;
	bh=6JOdF4RERa9JYjlb9q5d0gvlNh8TjbyJfrjIfPwrnt8=;
	h=From:To:Cc:Subject:Date;
	b=jVziWabDoJOhwZGQ4S31KMa7Hp/zQftymnxMOVPncC4dXklOyW6l0RABxQ4dwUprg
	 vUvt3mMyTA4PKdtZeXVsh8yYQFbfl6mf1L3PT4nDWc9v6We0h5wKJEGq3621NFpezR
	 YYjvbMLM8XNZjO8ptBvIVJQ/cwm/8CH5u31uy0Ac=
Received: from localhost.localdomain ([2409:8a00:2541:64a4:c8bc:9cd1:4eaa:3])
	by newxmesmtplogicsvrszb51-0.qq.com (NewEsmtp) with SMTP
	id 6D4850FE; Fri, 01 Jan 2027 11:27:20 +0800
X-QQ-mid: xmsmtpt1798774040telwkhr4l
Message-ID: <tencent_7B5E27ED9E8ABD3D10F5656CB41AC52BB107@qq.com>
X-QQ-XMAILINFO: OYTBn1rNHH7tZy7nnnhX/ETKhsEzTZBT1De22KpMX1RTPMeCni2v4Ujhd92U3M
	 H+QHUk199RNsTi7oyrBWIb0ZCiIn0HRJpyvjYmaP5cZj8vw8T0NpVdrG8FOGS88rKN0tcjEjLmx/
	 stzNNkR/rDbjvYD7YQJruwhf2qYTlOXjhlLftmrtn+kGTzuWXSVKqd3JVq9iPrm1nlM/AhsjFTDu
	 Y88V/JDLErCxVzdYy/3l4Z8CENctaNGieZOM44nSKdu/cgZ87gMSDHyDMlf0hpwW/PWwUBoKoXie
	 3c0mzxo3MEkBewRGjYPb6+H+gobq45nNgdqdlxiosEgl/RVcLYjiohKzhHnG+6gYRshw4SwKoXiJ
	 SCGlVlQiebgOGuyHZP0pAAei2ZOwL7FeXPfFCsW3T2slEq3z7uDK40WyWCWo6wQXnRJEOtxBQ1f0
	 h3YKTDB3WcQfo76LCInNQzFT3ymk6y8OpAdO2vuNnsgf/H7lqlYTbP5SRx/R+Nzq/2Azm+Y9eHvX
	 oTWKD+qAzoIr8hnewBqEKrabL655afpJXWFgRmnFsJpkdRJCK5VYYP1w471gzmV86ld4wg6/sssN
	 gp2EnWHR4f5WOk93yicWczCkxKBMMj/dCrP+qta1g5PjSDTJTYr4QzvwTvQUMDtnX5SfNikwAn1g
	 afxwbrzw46LoZ6uWb/rzCHzmbFwhqm94tL2umATE6TlrGodjmUoGIlKB7+Y34jv5TdMFBpQxsSOF
	 mZ9owdKhfpbr0uob/L3eaV1WH9UfcUKFb66Xmff/EYY5HNbQRqsEzkT6Frr7BaAZ67B0qP9/G1Rj
	 5Bc/vG7WhKEUk3XdcJ/paoxpmgbp8jy3jD1djCUF0EGKI0vSfNkTUkpgwUvkBAsBFGvFROQoVudc
	 da0GWjBlOHkvryZV9EuUXrnL/XtqZ0fkF7rTrxH7irHtaP9TGVdoT/i7jL7lJoD2f9kgd24I8Ngd
	 sI8/406oTsd+babAWz1L3LVO+d2xtQeYVnUbpkmwOzQDG6HysioVk9I8TNiKiH1QT0LyVi3APC09
	 y3rvGvv7O9HnMycnhsmwEYti4aTlFuxgee+A2c6lNl2HZFDsvcUt6F955e7RF//Ych/LyP44fMej
	 OoBGKj4xjUcmDCPn4awaiL0GyMYG1mn7qu/gCT72xfEUVIZKo=
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
From: Wang Jianjian <wangjianjian0@foxmail.com>
To: konishi.ryusuke@gmail.com,
	slava@dubeyko.com
Cc: linux-nilfs@vger.kernel.org,
	Wang Jianjian <wangjianjian0@foxmail.com>,
	Pierre Gronau <pierre.gronau@ndaal.eu>
Subject: [PATCH] nilfs2: fix lost mmap write
Date: Fri,  1 Jan 2027 11:27:39 +0800
X-OQ-MSGID: <20270101032739.220386-1-wangjianjian0@foxmail.com>
X-Mailer: git-send-email 2.47.3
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

Pierre Gronau reported a silent data lost even after msync(2). It
happened as below:

1. mpage_read_folio() try its best to use page read so no buffer heads
   attached and set folio as mappedtodisk if no holes.

2. In the first page fault, for the particular lost page,
   nilfs_page_mkwrite() takes mappedtodisk shortcut and mark folio dirty
   and nilfs_dirty_folio() takes no buffer head path and add file to dirty
   list.

3. msync(2) trigger log writer and nilfs_lookup_dirty_data_buffers()
   creates buffer heads if folio doesn't have but not set buffer heads
   mapped.

4. If write this folio again, nilfs_page_mkwrite() still takes
   mappedtodisk path but at this time, nilfs_dirty_folio() takes the
   buffer head path but they are not mapped so nr_dirty = 0 and file won't
   be added to dirty list, then the write lost.

To fix this, let nilfs_page_mkwrite() checks buffers first, if fully
mapped, then go out, else takes block_page_mkwrite(), this will set
block map properly then nilfs_dirty_folio() works properly.
if has no buffer, takes mappedtodisk path.

Reported-by: Pierre Gronau <pierre.gronau@ndaal.eu>
Link: https://github.com/nilfs-dev/nilfs2/issues/180
Tested-by: Pierre Gronau <pierre.gronau@ndaal.eu>
Signed-off-by: Wang Jianjian <wangjianjian0@foxmail.com>
---
 fs/nilfs2/file.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/fs/nilfs2/file.c b/fs/nilfs2/file.c
index c5d09c48b068..a3df20897d2e 100644
--- a/fs/nilfs2/file.c
+++ b/fs/nilfs2/file.c
@@ -78,11 +78,10 @@ static vm_fault_t nilfs_page_mkwrite(struct vm_fault *vmf)
 	}
 
 	/*
-	 * check to see if the folio is mapped already (no holes)
+	 * check to see if the folio is mapped already (no holes) if
+	 * folio has buffers (since nilfs_dirty_folio() skip such buffers),
+	 * else just check the mappedtodisk
 	 */
-	if (folio_test_mappedtodisk(folio))
-		goto mapped;
-
 	head = folio_buffers(folio);
 	if (head) {
 		int fully_mapped = 1;
@@ -99,7 +98,8 @@ static vm_fault_t nilfs_page_mkwrite(struct vm_fault *vmf)
 			folio_set_mappedtodisk(folio);
 			goto mapped;
 		}
-	}
+	} else if (folio_test_mappedtodisk(folio))
+		goto mapped;
 	folio_unlock(folio);
 
 	/*
-- 
2.47.3

