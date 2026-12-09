import os,sys
kinds = {
 'k01_int': 'typedef int rs_t;',
 'k02_logic4': 'typedef logic [3:0] rs_t;',
 'k03_bit': 'typedef bit rs_t;',
 'k04_enum_nobase': 'typedef enum {A, B} rs_t;',
 'k05_enum_bit2': 'typedef enum bit [1:0] {A, B} rs_t;',
 'k06_enum_int': 'typedef enum int {A, B} rs_t;',
 'k07_pstruct': 'typedef struct packed { logic a; } rs_t;',
 'k08_ustruct': 'typedef struct { int a; } rs_t;',
 'k09_punion': 'typedef union packed { logic [1:0] a; bit [1:0] b; } rs_t;',
 'k10_clshandle': 'typedef other rs_t;',
 'k11_td_of_td': 'typedef int base_t; typedef base_t rs_t;',
 'k12_string': 'typedef string rs_t;',
 'k13_queue': 'typedef int rs_t[$];',
 'k14_dyn': 'typedef int rs_t[];',
 'k15_assoc': 'typedef int rs_t[string];',
 'k16_fixed': 'typedef int rs_t[4];',
 'k17_packedarr': 'typedef logic [1:0][3:0] rs_t;',
 'k18_real': 'typedef real rs_t;',
 'k19_pkgtd': 'typedef ptd_t rs_t;',
 'k20_typeparam': 'typedef T rs_t;',
 'k21_enum_logic': 'typedef enum logic [2:0] {A=1, B=3} rs_t;',
 'k22_byte': 'typedef byte rs_t;',
}
owner = sys.argv[1] if len(sys.argv)>1 else 'pol'
user = sys.argv[2] if len(sys.argv)>2 else 'rec'
outdir = sys.argv[3]
for k,td in kinds.items():
    d = os.path.join(outdir,k); os.makedirs(d,exist_ok=True)
    hdr = f'class {owner};' if k!='k20_typeparam' else f'class {owner} #(type T = int);'
    src = f"""package p;
typedef logic [7:0] ptd_t;
class other;
endclass
{hdr}
  {td}
endclass
class {user};
  {owner}::rs_t m;
endclass
endpackage
"""
    open(os.path.join(d,'dut.sv'),'w').write(src)
