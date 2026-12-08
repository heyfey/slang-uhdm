import os,sys
root='atk'
def cell(grid,name,text):
    d=f'{root}/{grid}/{name}'; os.makedirs(d,exist_ok=True)
    open(f'{d}/dut.sv','w').write(text.strip()+'\n')
def fn(ret,body,decl='',arg='3',pre='',post='',auto=''):
    return f"""module top();
{pre}  function {auto}{ret} f(input integer x);
{decl}    {body}
  endfunction
  localparam P = f({arg});
{post}endmodule"""
# B: body forms, integer return
B={
'b01_ifelse_ret_lit_sub':'if (x > 1) return 1; else return x - 1;',
'b02_ifret_sub_then_lit':'if (x > 1) return x - 1; return 1;',
'b03_loop_ret_lit_last_mul':'for (int i = 0; i < 8; i++) if (i == x) return 1; return x * 2;',
'b04_assign_then_return_lit':'f = x * 2; if (x > 1) return 1;',
'b05_ifelse_assign_lit_sub':'if (x > 1) f = 1; else f = x - 1;',
'b06_case_assign':'case (x) 3: f = x * 2; default: f = 7; endcase',
'b07_case_ret_or_sub':'case (x) 3: return x | 1; default: return x - 1; endcase',
'b08_case_ret_sub_or':'case (x) 3: return x - 1; default: return x | 1; endcase',
'b09_ternary_mul_sub':'f = (x > 1) ? x * 2 : x - 1;',
'b10_ret_ternary':'return (x > 1) ? x * 2 : x - 1;',
'b11_ret_ternary_lits':'return (x > 1) ? 5 : 6;',
'b12_ret_cmp_mul':'return (x == 3) * 5;',
'b13_ret_cmp_add':'return (x == 3) + 5;',
'b14_ret_neg_local':'integer t; t = x | 4; return -t;',
'b15_ret_pow':'return x ** 2;',
'b16_ret_ashr':'return x >>> 1;',
'b17_ret_ashl':'return x <<< 1;',
'b18_ret_not_plus1':'return ~x + 1;',
'b19_ret_lognot':'return !x;',
'b20_ret_redand':'return &x;',
'b21_ret_unplus':'return +x;',
'b22_ret_neg_formal':'return -x;',
'b23_ret_land':'return x && 0;',
'b24_ret_lor_lit':'return 0 || 1;',
'b25_assign_lor':'f = x || 0;',
'b26_ret_eqeq':'return x == 3;',
'b27_ret_neq':'return x != 3;',
'b28_ret_lt':'return x < 3;',
'b29_ret_le':'return x <= 3;',
'b30_ret_caseeq':'return x === 3;',
'b31_ret_lognot2':'return !(x - 3);',
'b32_ret_concat':'return {x[3:0], x[3:0]};',
'b33_ret_repl':'return {2{x[3:0]}};',
'b34_ret_impl':'return x -> 0;',
'b35_ret_equiv':'return x <-> 1;',
'b36_ret_inside':'return x inside {3, 4};',
}
for k,v in B.items(): cell('B',k,fn('integer',v))
# L: local flows
L={
'l01_while_inc':'integer i; i = 0; while (i < x) i = i + 1; f = i;',
'l02_while_mul':'integer i; i = 0; while (i < x) i = i + 2 * 1; f = i;',
'l03_do_formal':'integer r; r = x; do r = r - 1; while (r > 1); f = r;',
'l04_repeat_mixed':'integer r; r = 1; repeat (x) r = r * 2; f = r;',
'l05_repeat_int':'integer r; r = 2 * 1; repeat (x) r = r * 2; f = r;',
'l06_call_local':'integer t; t = g(x); f = t;',
'l07_call_mul':'f = g(x) * 2;',
'l08_call_add':'f = g(x) + 1;',
'l09_recursion':'if (x <= 1) f = 1; else f = x * f(x - 1);',
'l10_clog2_local':'integer t; t = $clog2(x); f = t;',
'l11_clog2_mul':'f = $clog2(x) * 1;',
'l12_signed_add':'f = $signed(x) + 1;',
'l13_cast_int':'integer t; t = int\'(x * 2); f = t;',
'l14_cast_sized':'integer t; t = 8\'(x * 2); f = t;',
'l15_cast_unsigned':'integer t; t = unsigned\'(x * 2); f = t;',
'l16_partsel':'integer t; t = x * 7; f = t[3:0];',
'l17_bitsel':'integer t; t = x * 7; f = t[0];',
'l18_arr_logic4':'logic [3:0] t [0:1]; t[0] = x * 3; f = t[0];',
'l19_concat_local':'integer t; t = {x[3:0]}; f = t;',
'l20_repl_local':'integer t; t = {2{x[1:0]}}; f = t;',
'l21_cmp_mul':'f = (x == 3) * 5;',
'l22_cmp_add':'f = (x == 3) + 5;',
'l23_cmp_local':'integer t; t = x > 1; f = t;',
'l24_land_local':'integer t; t = x && 1; f = t;',
'l25_early_ret_loop':'for (int i = 0; i < 8; i++) if (i == x) return i * 2; return 0;',
'l26_f_then_local':'integer t; t = x - 1; f = t; f = f + 1;',
'l27_f_lit_then_add':'f = 1; f = f + 1;',
'l28_f_mul_then_add':'f = x * 2; f = f + 1;',
'l29_init_static':'integer t = 5; f = t * 1;',
'l30_init_lit_read':'integer t = 5; f = t;',
'l31_for_sum':'integer t; t = 0; for (int i = 0; i < x; i++) t = t + i; f = t;',
'l32_neg_local':'integer t; t = x | 1; f = -t;',
'l33_real_mul':'integer t; t = x * 2.0; f = t;',
'l34_real_lit':'integer t; t = 2.5; f = t + 0;',
'l35_local_or_then_add_int':'integer t; t = x | 1; f = t + (x - x);',
'l36_void_helper':'h(); f = x * 3;',
'l37_local_neg_lit':'integer t; t = -1; f = t;',
'l38_shadow_ret':'integer t; t = x * 2; f = t; return f;',
'l39_ret_local_lit':'integer t; t = 7; return t;',
'l40_ret_local_mul':'integer t; t = x * 7; return t;',
}
extra='''  function integer g(input integer y); g = y * 2; endfunction
  function void h(); endfunction
'''
for k,v in L.items(): cell('L',k,fn('integer',v,pre=extra))
# T: local types
for tn,ty in [('integer','integer'),('int','int'),('intuns','int unsigned'),('longint','longint'),('byte','byte'),('shortint','shortint'),('logic8','logic [7:0]'),('logic8s','logic signed [7:0]'),('bit8','bit [7:0]'),('logic32','logic [31:0]'),('reg','reg [31:0]'),('bit','bit'),('logic1','logic')]:
    cell('T',f'{tn}_mul',fn('integer',f'{ty} t; t = x * 3; f = t;'))
    cell('T',f'{tn}_or',fn('integer',f'{ty} t; t = x | 3; f = t;'))
    cell('T',f'{tn}_lit',fn('integer',f'{ty} t; t = 5; f = t;'))
    cell('T',f'{tn}_negmul',fn('integer',f'{ty} t; t = x * -3; f = t;'))
# K: literal forms (direct and via local)
K={'k01_us':'5_0','k02_d':"'d5",'k03_h':"'h5",'k04_b1':"1'b1",'k05_wide':'5000000000','k06_wide64':"64'd5000000000",'k07_x':"'x",'k08_real':'2.0','k09_str':'"a"','k10_neg':'-1','k11_negd':"-'d1",'k12_negsized':"-8'd1",'k13_lit':'5','k14_sd':"'sd5",'k15_z':"4'bz01"}
for k,v in K.items():
    cell('K',k+'_dir',fn('integer',f'f = {v};'))
    cell('K',k+'_ret',fn('integer',f'return {v};'))
    cell('K',k+'_add',fn('integer',f'f = {v} + 1;'))
    cell('K',k+'_loc',fn('integer',f'integer t; t = {v}; f = t;'))
# R: return types, two bodies (a local read of x*3 and return x || 0)
RT=[('int','int'),('integer','integer'),('intuns','int unsigned'),('longint','longint'),('shortint','shortint'),('byte','byte'),('bit','bit'),('logic','logic'),('logic32','logic [31:0]'),('logic32s','logic signed [31:0]'),('bit8','bit [7:0]'),('impl',''),('implr','[7:0]'),('td','int_t'),('enum','e_t'),('time','time'),('real','real'),('integeruns','integer unsigned')]
for tn,ty in RT:
    pre="  typedef int int_t;\n  typedef enum int {A=0,B=21,C=22} e_t;\n"
    for bn,b in [('locmul','integer t; t = x * 7; f = e_cast(t);'),('retneg','return -(x | 1);'),('retlor','return x || 0;'),('retadd','integer t; t = x - 2; return t + 20;'),('retor','return x | 16;')]:
        if tn!='enum': b=b.replace('e_cast(t)','t')
        else: b=b.replace('e_cast(t)','e_t\'(t)').replace('return -(x | 1);','return e_t\'(-(x|1));').replace('return x || 0;','return e_t\'(x||0);').replace('return t + 20;','return e_t\'(t + 20);').replace('return x | 16;','return e_t\'(x|16);')
        cell('R',f'{tn}_{bn}',fn(ty,b,pre=pre))
