#!/usr/bin/env python3
# promote_cases.py <repo root>: move the equal cells of pass 890 (both views
# STRICT_EQUAL on the patched binary) from tools/probe/r11u890repro/cases to
# tests/probe/r11u890repro/cases and write each one's LAW file.
import os, shutil, sys
root = sys.argv[1]
U = ['a_arr2_subport', 'a_vec_subport', 'a_wvec_subport', 'b_gen', 'b_nonansi',
     'b_onedecl', 'b_suboutport', 'b_topandsub', 'b_twoinst', 'b_twolevel',
     'b_twoports', 'b_unused_sub', 'c_pkgwild_subport', 'b_uninst']
E = ['e01_iface_logic_paren_v', 'e06_iface_logic_two_v', 'e07_iface_logic_used_v',
     'e08_iface_uninst_v', 'e01_iface_logic_paren_sv', 'e02_iface_logic_noparen_v',
     'e04_iface_logic_vec_v']
DU = ['udp_plit', 'udp_preal', 'udp_two', 'udp_mtm', 'udp_lit', 'udp_nodly',
      'sub_udp_plit', 'sub_udp_preal', 'gen_udp_preal']
DN = ['ca_ivar', 'ca_net', 'ca_pivar', 'ca_pnet', 'ca_prvar', 'ca_ptvar', 'ca_rvar',
      'ca_tvar', 'gate_ivar', 'gate_net', 'gate_pivar', 'gate_pnet', 'gate_prvar',
      'gate_ptvar', 'gate_rvar', 'gate_tvar', 'gate_tworeal', 'gate_twovar',
      'sub_ca_ivar', 'sub_ca_pivar', 'sub_ca_prvar', 'sub_udp_tworeal', 'two_ca_ivar',
      'udp_ivar', 'udp_net', 'udp_pivar', 'udp_pnet', 'udp_prvar', 'udp_ptvar',
      'udp_rvar', 'udp_tvar', 'udp_tworeal', 'udp_twovar', 'gate_lit', 'ca_lit',
      'gate_nodly']
plan = [('U', c, 'unitVecSubPortClone890') for c in U] + \
       [('E', c, 'vlogIfaceLogicNet890') for c in E] + \
       [('D', c, 'udpParamListDelay890') for c in DU] + \
       [('D', c, 'delayNameRef890') for c in DN]
n = 0
for g, c, law in plan:
    src = os.path.join(root, 'tools/probe/r11u890repro/cases', g, c)
    dst = os.path.join(root, 'tests/probe/r11u890repro/cases', g, c)
    if os.path.isdir(src) and not os.path.exists(dst):
        os.makedirs(os.path.dirname(dst), exist_ok=True)
        shutil.move(src, dst)
    with open(os.path.join(dst, 'LAW'), 'w') as f:
        f.write(law + '\n')
    n += 1
print(n, 'cases')
