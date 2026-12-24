Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798112085;
	b=dtbLQVmWhYw6Ui89Jhlil0adNPYPXV4DvGPMiLzeC3QrsqzQVwhFyazsL04wRe8pDgw3
	 n7Ky3KndCJFWyWNNO272JvreesmtzX/fwRQXzhN8qSve5g3PmHs0wsLXrJaevEnEz6xbl
	 SXgD7EGx8Gds1v1wIiz92HeY4Ik/bWCLy9S6UpXWPlP5wN39UWwa3iAU0+IJVbhAsodI9
	 IuL7rR7lR08m4u8Om4Qg442WA2OlqqcRNqy54HeS5OiA3+QN4zahQSNtNWZGkXUGofDoj
	 P7Hb/9lVfMYOi32Fk+2UUfGq4JNSqrkcUzm81XaFOTk0lIoPBFcetj/f8vwQgTYnJQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798112085;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type;
	bh=M3LNxfiewdD6jdrUfKHcqRlGokoFC3TPlpXK+i9h6jE=;
	b=CX7HMjL320aJBDE4gXvFk8EOFIo5f3vhclEs/AAF7zVMHW1HSCBRca7jP7fPWHU4/9vj
	 MKo+Cq8/+8yznkaVHjCK0XUfPSi/peACaD3w1igkOnlhtzWCDTbQh6Vj+NZPQkev9vXWr
	 ImeLYNrU21OE6dSAWgO/suWZ8j402/SDTWiZc4Mm783N4tEjSbbYaXOq1xIGLhYghfIWw
	 6el2Hf1NcfOyN1y4v+4RNU+p46X39yAqu15YGxuKoDRdSLj0vXDWVv4T3YM8Sa6L1EY3u
	 d2Hjp5Y2RfN0036kumbQRodnrrdGxQSXhst6FfDE71JIwFQ75Xd3hSZ3MgQA4k5b1Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=74.125.231.138
Received: from mail-oo2-f10.google.com (mail-oo2-f10.google.com [74.125.231.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 114C8606A322
	for <linux-nilfs@vger.kernel.org>; Thu, 24 Dec 2026 11:34:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 114C8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oo2-f10.google.com with SMTP id 46e09a7af769-8654beabcaaso1355303a34.1
        for <linux-nilfs@vger.kernel.org>; Thu, 24 Dec 2026 03:34:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798112084; x=1798716884;
        h=content-type:to:from:subject:message-id:date:mime-version
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M3LNxfiewdD6jdrUfKHcqRlGokoFC3TPlpXK+i9h6jE=;
        b=KDEctz+8D3sgi7UwNUJeiKDgk8XuZy0PQiqo14h1WX33Lyk4osEm91M8+En+m+sg60
         3yF9h7YlKFjfoe2P0WLcp8VKAueH36iFeMXVpN7vk5RgoOqJk/g2piTATzNWh/wlbVmm
         u9Qgl0OSeq8BUbmqpSET3R83e66STkrZg2wRpcUZLw79ZeTOA/6OA2F8cfOyGPhTHB4g
         3OQwQFgnARRXN6utB2+MTswib/U4HDpW3HaBqaIADRNe2iWiikvLIG8gdtFNDPUFWOl4
         6frfXl9P3r2RRga+Idc0A2HnHhDeGwuvbXuFYbogmhlV4s6IynKEt+7iTNxtfhIqkSwW
         VSWQ==
X-Forwarded-Encrypted: i=1; AL+hErE7bdTuYHSPE5oo9zS9iVyr/199fUvhya5/oVCheVsLe9S3TaFnqbvP/+CIrUQJfepZKsgDols1/DTmJQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uH8aezPToVQq18TMz6EtTpt08qFpehkuFNmiMHs60UCqKR/RA6o
	BfcHjsPJuEAVFNVK8xfQz6RrZe7a+F8tFXDflwKZJGHx6FHwKzhDxbHhR/y6FFZfCsJUS+Cian+
	QtP7p0fubWZTzt+h6h9nHVxpBuAZQCJVzLvtf2FYyd691XQjaboRwlWfQdlc=
X-Mailing-List: linux-nilfs@vger.kernel.org
List-Id: <linux-nilfs.vger.kernel.org>
List-Post: <mailto:linux-nilfs@vger.kernel.org>
List-Help: <mailto:linux-nilfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nilfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nilfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nilfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:5395:b0:588:840a:e3c8 with SMTP id
 5614622812f47-5899a49810dmr7730555b6e.4.1798112084065; Thu, 24 Dec 2026
 03:34:44 -0800 (PST)
Date: Thu, 24 Dec 2026 03:34:44 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2d0354.814921c8.554b7.0003.GAE@google.com>
Subject: [syzbot] [nilfs?] WARNING in nilfs_btree_assign (4)
From: syzbot <syzbot+fe82ed06173461b15f1f@syzkaller.appspotmail.com>
To: akpm@linux-foundation.org, konishi.ryusuke@gmail.com, 
	konishi.ryusuke@lab.ntt.co.jp, linux-kernel@vger.kernel.org, 
	linux-nilfs@vger.kernel.org, sato.koji@lab.ntt.co.jp, slava@dubeyko.com, 
	syzkaller-bugs@googlegroups.com, torvalds@linux-foundation.org
Content-Type: text/plain; charset="UTF-8"

Hello,

syzbot found the following issue on:

HEAD commit:    204d9a62039b Merge tag 'liveupdate-v7.5-rc1' of git://git...
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=158c4f73580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=b16324d7008ca785
dashboard link: https://syzkaller.appspot.com/bug?extid=fe82ed06173461b15f1f
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8
syz repro:      https://syzkaller.appspot.com/x/repro.syz?x=167897b5580000
C reproducer:   https://syzkaller.appspot.com/x/repro.c?x=10004583580000

Downloadable assets:
disk image (non-bootable): https://storage.googleapis.com/syzbot-assets/98fce4d0b21b/non_bootable_disk-204d9a62.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/0b3d27d36c59/vmlinux-204d9a62.xz
kernel image: https://storage.googleapis.com/syzbot-assets/d36839cd6cdf/bzImage-204d9a62.xz
mounted in repro: https://storage.googleapis.com/syzbot-assets/9f67cb72e3ae/mount_0.gz

The issue was bisected by AI to:

commit 17c76b0104e4a6513983777e1a17e0297a12b0c4
Author: Koji Sato <sato.koji@lab.ntt.co.jp>
Date:   Tue Apr 7 02:01:24 2009 +0000

    nilfs2: B-tree based block mapping

reasoning:      https://syzkaller.appspot.com/ai_job?id=ad26714c-77f6-4013-9050-1f3b29161e0e

AI-generated root cause summary:
On a corrupted NILFS2 filesystem, a non-root B-tree node P (level >= 1) can pass
nilfs_btree_node_broken() (which only checks local header fields and intra-node
key ordering) while its first key P->key[0] does not match the key stored for P
in its parent node. In nilfs_segctor_scan_file(),
nilfs_lookup_dirty_node_buffers() runs before collect_data/collect_node invoke
nilfs_btree_propagate(), so when propagating a dirty child marks a previously
clean ancestor node P dirty, P bypasses nilfs_btree_propagate() (which converts
-ENOENT to -EINVAL) and is collected directly into sb_payload_buffers by
nilfs_bmap_lookup_dirty_buffers(). Subsequently, nilfs_btree_assign() looks up P
using P->key[0] at level + 1, causing nilfs_btree_do_lookup() to return -ENOENT
and triggering WARN_ON(ret == -ENOENT) at fs/nilfs2/btree.c:2340 instead of
reporting B-tree corruption (-EINVAL).

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=fe82ed06173461b15f1f

IMPORTANT: if you fix the issue, please add the following tag to the commit:
Reported-by: syzbot+fe82ed06173461b15f1f@syzkaller.appspotmail.com

The bisection result may be wrong.
If you agree with it, please also add:
Fixes: 17c76b0104e4 ("nilfs2: B-tree based block mapping")

NILFS (loop0): nilfs_sufile_do_free: segment 9 is already clean
------------[ cut here ]------------
ret == -ENOENT
WARNING: fs/nilfs2/btree.c:2362 at nilfs_btree_assign+0xa97/0xcf0 fs/nilfs2/btree.c:2362, CPU#0: syz.0.20/5837
Modules linked in:
CPU: 0 UID: 0 PID: 5837 Comm: syz.0.20 Not tainted syzkaller #0 PREEMPT(full) 
Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 1.16.3-debian-1.16.3-2 04/01/2014
RIP: 0010:nilfs_btree_assign+0xa97/0xcf0 fs/nilfs2/btree.c:2362
Code: 8d 65 d8 5b 41 5c 41 5d 41 5e 41 5f 5d e9 01 69 32 08 cc e8 8b 47 c6 fd 49 bf 00 00 00 00 00 fc ff df eb 9f e8 7a 47 c6 fd 90 <0f> 0b 90 41 be fe ff ff ff 49 bf 00 00 00 00 00 fc ff df eb 84 e8
RSP: 0018:ffffc9000d497080 EFLAGS: 00010293
RAX: ffff88803f76cb80 RBX: ffff8880591fd230 RCX: 0000000000000000
RDX: ffff88803f76cb80 RSI: 00000000fffffffe RDI: 00000000fffffffe
RBP: ffffc9000d4971b8 R08: ffff88804518fd27 R09: 1ffff11008a31fa4
R10: dffffc0000000000 R11: ffffed1008a31fa5 R12: 1ffff92001a92e20
R13: ffffc9000d497560 R14: 00000000fffffffe R15: 0000000000000001
FS:  00007fbe147dd6c0(0000) GS:ffff88808a733000(0000) knlGS:0000000000000000
CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
CR2: 000055c233996138 CR3: 000000004380f000 CR4: 0000000000352ef0
Call Trace:
 <TASK>
 nilfs_bmap_assign+0x8c/0x160 fs/nilfs2/bmap.c:381
 nilfs_segctor_update_payload_blocknr fs/nilfs2/segment.c:1675 [inline]
 nilfs_segctor_assign fs/nilfs2/segment.c:1709 [inline]
 nilfs_segctor_do_construct+0x4396/0x80e0 fs/nilfs2/segment.c:2210
 nilfs_segctor_construct+0x170/0x690 fs/nilfs2/segment.c:2539
 nilfs_clean_segments+0x6ab/0x1010 fs/nilfs2/segment.c:2651
 nilfs_ioctl_clean_segments fs/nilfs2/ioctl.c:904 [inline]
 nilfs_ioctl+0x2655/0x27b0 fs/nilfs2/ioctl.c:1338
 vfs_ioctl fs/ioctl.c:52 [inline]
 __do_sys_ioctl fs/ioctl.c:604 [inline]
 __se_sys_ioctl+0xfc/0x170 fs/ioctl.c:590
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x171/0x540 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f
RIP: 0033:0x7fbe151a9c99
Code: ff c3 66 2e 0f 1f 84 00 00 00 00 00 0f 1f 44 00 00 48 89 f8 48 89 f7 48 89 d6 48 89 ca 4d 89 c2 4d 89 c8 4c 8b 4c 24 08 0f 05 <48> 3d 01 f0 ff ff 73 01 c3 48 c7 c1 e8 ff ff ff f7 d8 64 89 01 48
RSP: 002b:00007fbe147dd028 EFLAGS: 00000246 ORIG_RAX: 0000000000000010
RAX: ffffffffffffffda RBX: 00007fbe15436098 RCX: 00007fbe151a9c99
RDX: 0000200000001a00 RSI: 0000000040786e88 RDI: 0000000000000005
RBP: 00007fbe1523d203 R08: 0000000000000000 R09: 0000000000000000
R10: 0000000000000000 R11: 0000000000000246 R12: 0000000000000000
R13: 00007fbe15436130 R14: 00007fbe15436098 R15: 00007ffdb69fa188
 </TASK>


---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

syzbot will keep track of this issue. See:
https://goo.gl/tpsmEJ#status for how to communicate with syzbot.
For information about bisection process see: https://goo.gl/tpsmEJ#ai-bisection

If the report is already addressed, let syzbot know by replying with:
#syz fix: exact-commit-title

If you want to overwrite report's subsystems, reply with:
#syz set subsystems: new-subsystem
(See the list of subsystem names on the web dashboard)

If the report is a duplicate of another one, reply with:
#syz dup: exact-subject-of-another-report

If you want to undo deduplication, reply with:
#syz undup
