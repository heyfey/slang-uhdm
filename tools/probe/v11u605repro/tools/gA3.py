import os, sys
sys.argv=[sys.argv[0], sys.argv[1]]
exec(open(os.path.join(os.path.dirname(os.path.abspath(__file__)), 'gA.py')).read().split('# 1. two wrappers')[0])
E = {'cint': "int'(cs)", 'cat': '{cs}', 'rep': '{2{cs}}', 'catrep': '{2{cs, cs}}', 'cat2': '{cs, c}',
     'bare': 'cs', 'castcat': "int'({cs})", 'strm': '{>>{cs}}', 'catsel': '{cs}[0]'}
F = {'casec': 'case ({E}) 1: x = 1; default: x = 0; endcase', 'casei': 'case (c) {E}: x = 1; default: x = 0; endcase',
     'asrt': 'assert ({E} == 1) x = 1;', 'doc': 'do x = 1; while ({E} == 1);', 'elif': 'if (c == 1) x = 0; else if ({E} == 1) x = 1;',
     'arg': 'if (g({E}) == 1) x = 1;', 'asg': 'x = {E};', 'ifp': 'if ({E} == 1) x = 1;', 'whc': 'while ({E} == 1) x = 1;'}
for en, et in E.items():
    for fn_, ft in F.items():
        for wn in ['top', 'else', 'while']:
            emit(f'q_{en}_{fn_}_{wn}', mk('pfn', W[wn].replace('{S}', ft.replace('{E}', et))))
for ctx in ['tfloc', 'oob', 'ptk']:
    for en in ['cint', 'cat', 'bare']:
        for fn_ in ['ifp', 'whc']:
            emit(f'qc_{ctx}_{en}_{fn_}', mk(ctx, W['else'].replace('{S}', F[fn_].replace('{E}', E[en])), task=(ctx=='ptk')))
for wn, wt in {'rc': 'randcase 1: begin {S} end endcase', 'rcnb': 'randcase 1: {S} endcase', 'rcw': 'randcase 1: x = 0; 2: begin {S} end endcase',
               'rcwhile': 'while (c == 1) begin randcase 1: begin {S} end endcase end', 'rcinrc': 'randcase 1: begin randcase 1: {S} endcase end endcase',
               'ifinrc': 'randcase 1: begin if (c == 1) begin {S} end end endcase', 'blk2': 'begin begin {S} end end'}.items():
    for pn in ['ifp', 'whilec', 'repc', 'doc', 'casec', 'asrt', 'asg', 'elif3']:
        emit(f'r_{wn}_{pn}', mk('pfn', wt.replace('{S}', P[pn])))
