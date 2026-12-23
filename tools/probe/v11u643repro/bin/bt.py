import os,sys
root=sys.argv[1]
PKG='''package p;
  typedef enum logic [2:0] {EA, EB} e3_t;
  typedef enum {FA, FB} e32_t;
  typedef struct packed { logic [4:0] a; logic b; } s6_t;
endpackage
'''
def leaf(default='logic', body=None, use='  localparam int unsigned B = $bits(entry_t);\n  assign y = B;\n', st='  typedef struct packed { tag_t tag; logic v; } entry_t;\n', hdr=None):
    h = hdr if hdr is not None else f'parameter type tag_t = {default}'
    return f'''module leaf #({h}) (output logic [31:0] y);
{st}{use}endmodule
'''
def top(ov='logic [43:0]', extra=''):
    o = f'#(.tag_t({ov})) ' if ov is not None else ''
    return f'''module dut (output logic [31:0] y{extra});
  leaf {o}u (.y(y));
endmodule
'''
cells={}
for k,d in [('c01_def_bit4','bit [3:0]'),('c02_def_logic_signed4','logic signed [3:0]'),('c03_def_int','int'),('c04_def_integer','integer'),
            ('c05_def_byte','byte'),('c06_def_shortint','shortint'),('c07_def_longint','longint'),('c08_def_time','time'),
            ('c09_def_enum3','p::e3_t'),('c10_def_enum_nobase','p::e32_t'),('c11_def_pkgstruct_arr','p::s6_t [1:0]'),('c12_def_pkgstruct','p::s6_t'),
            ('c12b_def_bit','bit')]:
    cells[k]=PKG+leaf(default=d)+top()
# overrides with an enum / struct / int
for k,o in [('c09b_ov_enum3','p::e3_t'),('c12c_ov_pkgstruct','p::s6_t'),('c12d_ov_int','int'),('c12e_ov_narrower','logic')]:
    cells[k]=PKG+leaf(default='logic [7:0]')+top(ov=o)
cells['c13_def_module_struct_bodyparam']='''module leaf (y);
  output logic [31:0] y;
  typedef struct packed { logic [4:0] a; } ms_t;
  parameter type tag_t = ms_t;
  typedef struct packed { tag_t tag; logic v; } entry_t;
  localparam int unsigned B = $bits(entry_t);
  assign y = B;
endmodule
'''+top()
cells['c14_def_names_other_tp_overridden']=leaf(hdr='parameter type id_t = logic [1:0], parameter type tag_t = id_t')+'''module dut (output logic [31:0] y);
  leaf #(.id_t(logic [9:0])) u (.y(y));
endmodule
'''
cells['c14b_def_names_other_tp_both_ov']=leaf(hdr='parameter type id_t = logic [1:0], parameter type tag_t = id_t')+'''module dut (output logic [31:0] y);
  leaf #(.id_t(logic [9:0]), .tag_t(logic [4:0])) u (.y(y));
endmodule
'''
cells['c15_no_default']=leaf(hdr='parameter type tag_t')+top()
cells['c16_typedef_of_typedef']=leaf(st='  typedef tag_t t2_t;\n  typedef struct packed { t2_t tag; logic v; } entry_t;\n')+top()
cells['c18_three_deep']=leaf(st='  typedef struct packed { tag_t t; } in_t;\n  typedef struct packed { in_t i; logic [1:0] k; } mid_t;\n  typedef struct packed { mid_t m; logic v; } entry_t;\n')+top()
cells['c19_tp_vec_member_2d']=leaf(st='  typedef struct packed { tag_t [2:0] tag; logic v; } entry_t;\n')+top()
# where $bits stands
cells['s01_body_parameter']=leaf(use='  parameter int unsigned B = $bits(entry_t);\n  assign y = B;\n')+top()
cells['s02_port_range_nonansi']='''module leaf (y);
  parameter type tag_t = logic;
  typedef struct packed { tag_t tag; logic v; } entry_t;
  output logic [$bits(entry_t)-1:0] y;
  assign y = '1;
endmodule
module dut (output logic [44:0] y);
  leaf #(.tag_t(logic [43:0])) u (.y(y));
endmodule
'''
cells['s03_var_range']=leaf(use='  logic [$bits(entry_t)-1:0] q;\n  assign q = \'1;\n  assign y = q[0];\n')+top()
cells['s04_always_comb']=leaf(use='  always_comb y = $bits(entry_t);\n')+top()
cells['s05_function_body']=leaf(use='  function automatic int f();\n    return $bits(entry_t);\n  endfunction\n  assign y = f();\n')+top()
cells['s06_generate_cond']=leaf(use='  if ($bits(entry_t) > 8) begin : g\n    assign y = 1;\n  end else begin : h\n    assign y = 0;\n  end\n')+top()
cells['s07_inst_override']='''module sub #(parameter int N = 1) (output logic [31:0] y);
  assign y = N;
endmodule
'''+leaf(use='  sub #(.N($bits(entry_t))) s (.y(y));\n')+top()
cells['s08_initial']=leaf(use='  logic [31:0] z;\n  initial z = $bits(entry_t);\n  assign y = z;\n')+top()
cells['s09_var_cont_assign']=leaf(use='  entry_t e;\n  assign e = \'0;\n  assign y = $bits(e);\n')+top()
cells['s10_member_bits']=leaf(use='  entry_t e;\n  assign e = \'0;\n  localparam int unsigned B = $bits(e.tag);\n  assign y = B;\n')+top()
cells['s10b_member_bits_ca']=leaf(use='  entry_t e;\n  assign e = \'0;\n  assign y = $bits(e.tag);\n')+top()
cells['s11_override_equals_default']=leaf()+top(ov='logic')
cells['s12_two_insts']=leaf()+'''module dut (output logic [31:0] y, output logic [31:0] y2);
  leaf #(.tag_t(logic [43:0])) u (.y(y));
  leaf #(.tag_t(logic [2:0])) u2 (.y(y2));
endmodule
'''
cells['s13_parent_passes_tp']=leaf()+'''module mid #(parameter type T = logic [3:0]) (output logic [31:0] y);
  leaf #(.tag_t(T)) u (.y(y));
endmodule
module dut (output logic [31:0] y);
  mid #(.T(logic [9:0])) m (.y(y));
endmodule
'''
cells['s14_bits_in_expr']=leaf(use='  localparam int unsigned B = $bits(entry_t) * 2 + 1;\n  assign y = B;\n')+top()
cells['s15_bits_in_ca_expr']=leaf(use='  assign y = $bits(entry_t) + 1;\n')+top()
cells['s16_typed_logic_param']=leaf(use='  localparam logic [7:0] B = $bits(entry_t);\n  assign y = B;\n')+top()
cells['s17_genblk_typedef']=leaf(st='',use='  if (1) begin : g\n    typedef struct packed { tag_t tag; logic v; } entry_t;\n    localparam int unsigned B = $bits(entry_t);\n    assign y = B;\n  end\n')+top()
cells['s18_func_local_typedef']=leaf(st='',use='  function automatic int f();\n    typedef struct packed { tag_t tag; logic v; } e2_t;\n    return $bits(e2_t);\n  endfunction\n  assign y = f();\n')+top()
cells['s19_package_struct_ov_bits']=PKG+leaf(st='  typedef struct packed { tag_t tag; logic v; } entry_t;\n')+top(ov='p::s6_t')
cells['s20_bits_of_port_var']='''module leaf #(parameter type tag_t = logic) (output logic [31:0] y);
  typedef struct packed { tag_t tag; logic v; } entry_t;
  entry_t e;
  assign e = '0;
  localparam int unsigned B = $bits(e);
  assign y = B + e.v;
endmodule
'''+top()
cells['s21_unpacked_struct_ctl']=leaf(st='  typedef struct { tag_t tag; logic v; } entry_t;\n')+top()
cells['s22_struct_signed']=leaf(st='  typedef struct packed signed { tag_t tag; logic v; } entry_t;\n')+top()
for k,v in cells.items():
    os.makedirs(f'{root}/{k}',exist_ok=True)
    open(f'{root}/{k}/dut.sv','w').write(v)
print(len(cells))
