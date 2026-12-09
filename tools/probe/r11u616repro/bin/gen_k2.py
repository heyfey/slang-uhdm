import os
kinds = {
 'k23_cls_q': 'typedef other rs_t[$];',
 'k24_pstruct_arr': 'typedef struct packed { logic a; } rs_t[2];',
 'k25_pkgtd_arr': 'typedef ptd_t rs_t[2];',
 'k26_logic4_arr': 'typedef logic [3:0] rs_t[2];',
 'k27_int_unsigned': 'typedef int unsigned rs_t;',
 'k28_bit_signed8': 'typedef bit signed [7:0] rs_t;',
 'k29_chandle': 'typedef chandle rs_t;',
 'k30_event': 'typedef event rs_t;',
 'k31_integer': 'typedef integer rs_t;',
 'k32_time': 'typedef time rs_t;',
 'k33_shortreal': 'typedef shortreal rs_t;',
 'k34_enum_named_base': 'typedef enum ptd_t {A, B} rs_t;',
 'k36_td_of_qtd': 'typedef int q_t[$]; typedef q_t rs_t;',
 'k37_longint': 'typedef longint rs_t;',
 'k38_reg2': 'typedef reg [1:0] rs_t;',
 'k39_pkg_enum_td': 'typedef pen_t rs_t;',
 'k40_param_dim': 'typedef logic [W-1:0] rs_t;',
}
for k,td in kinds.items():
    d=os.path.join('K',k); os.makedirs(d,exist_ok=True)
    extra = '  localparam int W = 5;\n' if k=='k40_param_dim' else ''
    src=f"""package p;
typedef logic [7:0] ptd_t;
typedef enum {{PA, PB}} pen_t;
class other;
endclass
class pol;
{extra}  {td}
endclass
class rec;
  pol::rs_t m;
endclass
endpackage
"""
    open(os.path.join(d,'dut.sv'),'w').write(src)
