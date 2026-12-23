import os, sys
sys.argv=[sys.argv[0], sys.argv[1]]
exec(open(os.path.join(os.path.dirname(os.path.abspath(__file__)), 'gA.py')).read().split('# 1. two wrappers')[0])
SH2 = {
 'cint': "int'(cs) == 1", 'csgn': "signed'(cs) == 1", 'cw': "32'(cs) == 1", 'ctd': "s32'(cs) == 1",
 'sgn': '$signed(cs) == 1', 'usgn': '$unsigned(cs) == 1', 'cdeep': "int'(cs + 1) == 1",
 'cplus': "int'(cs) + 0 == 1", 'cother': "(int'(c) == 1) && (cs == 1)", 'cnest': "int'(int'(cs)) == 1",
 'ccond': "int'(c == 1 ? cs : 0) == 1",
 'cat': '{cs} == 1', 'rep': '{2{cs}} == 1', 'idx': 'a[cs] == 1', 'bsel': 'cs[0] == 1', 'psel': 'cs[3:0] == 1',
 'neg': '-cs == 1', 'pow': 'cs ** 2 == 1', 'clog': '$clog2(cs) == 1', 'cnt': '$countones(cs) == 1',
 'strm': '{>>{cs}} == 1', 'insr': 'cs inside {[c:2]}', 'bits': '$bits(cs) == 32', 'size': '$size(a, cs) == 1',
 'call2': 'g(g(cs)) == 1',
}
ENC2 = {'top': '{S}', 'else': W['else'], 'for': W['for']}
FORMS = {'if': 'if ({E}) x = 1;', 'wh': 'while ({E}) x = 1;', 'rep': 'repeat ({E}) x = 1;', 'asg': 'x = {E};'}
for sn, st in SH2.items():
    for wn, wt in ENC2.items():
        for fn_, ft in FORMS.items():
            if fn_ == 'asg' and wn != 'top': continue
            t = mk('pfn', wt.replace('{S}', ft.replace('{E}', st)))
            t = t.replace('typedef struct', 'typedef int s32;\n  typedef struct')
            emit(f'x_{sn}_{wn}_{fn_}', t)
EV = {'ev': '@(cs) x = 1;', 'pos': '@(posedge cs) x = 1;', 'or': '@(cs or c) x = 1;', 'iff': '@(c iff cs) x = 1;',
      'evx': '@(cs + 1) x = 1;', 'evif': '@(c) if (cs == 1) x = 1;', 'dly': '#(cs) x = 1;', 'dlyx': '#(cs + 1) x = 1;',
      'waitc': 'wait (cs) x = 1;', 'wfo': 'wait fork;', 'evcast': "@(int'(cs)) x = 1;"}
for en, et in EV.items():
    for wn, wt in {'top': '{S}', 'else': W['else'], 'for': W['for'], 'while': W['while'], 'fork': WT['fork'], 'rcase': WT['rcase']}.items():
        emit(f'y_{en}_{wn}', mk('ptk', wt.replace('{S}', et), task=True))
RC = {'ifp': P['ifp'], 'whilec': P['whilec'], 'repc': P['repc'], 'doc': P['doc'], 'asg': P['asg']}
for pn, pt in RC.items():
    for wn, wt in {'rc': 'randcase 1: begin {S} end endcase', 'rc2': 'randcase 1: x = 0; 2: {S} endcase',
                   'rcw': 'randcase c: begin {S} end endcase', 'blk': 'begin begin {S} end end',
                   'rcin': 'if (c == 1) begin randcase 1: begin {S} end endcase end'}.items():
        emit(f'z_{wn}_{pn}', mk('ptk', wt.replace('{S}', pt), task=True))
        emit(f'zf_{wn}_{pn}', mk('pfn', wt.replace('{S}', pt)))
