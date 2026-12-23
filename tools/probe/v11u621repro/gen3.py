import os
def cell(grid,name,text):
    d=f'atk/{grid}/{name}'; os.makedirs(d,exist_ok=True)
    open(f'{d}/dut.sv','w').write(text.strip()+'\n')
def fn(ret,body):
    return f"module top();\n  function {ret} f(input integer x);\n    {body}\n  endfunction\n  localparam P = f(3);\nendmodule"
O={'o01_mul_big':('integer','f = x * 1000000000;'),
'o02_loc_big':('integer','integer t; t = x * 1000000000; f = t;'),
'o03_loop_big':('integer','integer a [0:1]; for (int i = 0; i < 2; i++) a[i] = x * 1000000000; f = a[0];'),
'o04_intuns_sub':('int unsigned','return x - 5;'),
'o05_byte_mul':('byte','f = x * 100;'),
'o06_locbyte_mul':('integer','byte t; t = x * 100; f = t;'),
'o07_loclong_big':('integer','longint t; t = x * 1000000000; f = t;'),
'o08_short_loc':('shortint','integer t; t = x * 20000; f = t;'),
'o09_loop_bit8':('integer','bit [7:0] a [0:1]; for (int i = 0; i < 2; i++) a[i] = x * -3; f = a[0];'),
'o10_loop_neg_intuns':('int unsigned','integer a [0:1]; for (int i = 0; i < 2; i++) a[i] = x * -3; f = a[0];'),
'o11_intuns_locneg':('int unsigned','integer t; t = x * -3; f = t;'),
'o12_intuns_assign_neg':('int unsigned','f = -(x | 1);'),
'o13_longint_neg':('longint','return -(x | 1);'),
'o14_loop_big_int':('integer','integer s; s = 2 * 1; for (int i = 0; i < 31; i++) s = s * 2; f = s;'),
}
for k,(r,b) in O.items(): cell('O',k,fn(r,b))
