import os, sys
OUT = sys.argv[1]
C = {}
def m(name, desc, body):
    C[name] = (desc, body.strip('\n') + '\n')
M2 = 'module dut #(parameter {t} W = {v}) (input logic [{iw}:0] a, output logic [{ow}:0] o);\n  assign o = W\'(a);\nendmodule'
# VT: parameter types and widths
for n,(t,v,iw,ow) in {
 't01_integer':('integer','8',15,15), 't02_logic7':('logic [7:0]','8',15,15),
 't03_logic31':('logic [31:0]','5',15,15), 't04_bit5':('bit [5:0]','6',15,15),
 't05_shortint':('shortint','4',15,15), 't06_longint':('longint','12',15,15),
 't07_byte':('byte','3',15,15), 't08_signedlogic':('logic signed [7:0]','8',15,15),
 't09_w1':('int','1',15,15), 't10_w32':('int','32',63,63), 't11_w33':('int','33',63,63),
 't12_w64':('int','64',127,127), 't13_w65':('int','65',127,127), 't14_w100':('int','100',127,127),
 't15_wider_than_dst':('int','24',15,15), 't16_untyped_sized':('','8\'d8',15,15),
 't17_int_unsigned_hex':('int unsigned','\'h10',31,31), 't18_bit_param':('bit','1',3,3),
}.items():
    m('VT/'+n, n, M2.format(t=t,v=v,iw=iw,ow=ow))
m('VT/t19_localparam_body_logic', 'localparam logic [7:0] in body', '''
module dut (input logic [15:0] a, output logic [15:0] o);
  localparam logic [7:0] W = 8'd6;
  assign o = W'(a);
endmodule''')
m('VT/t20_localparam_hdr', 'header localparam', '''
module dut #(parameter int A = 4, localparam int W = A * 2) (input logic [15:0] a, output logic [15:0] o);
  assign o = W'(a);
endmodule''')
m('VT/t21_param_from_clog2', 'parameter computed by $clog2', '''
module dut #(parameter int N = 200, parameter int W = $clog2(N)) (input logic [15:0] a, output logic [15:0] o);
  assign o = W'(a);
endmodule''')
m('VT/t22_untyped_body', 'untyped body parameter', '''
module dut (input logic [15:0] a, output logic [15:0] o);
  parameter W = 5;
  assign o = W'(a);
endmodule''')
m('VT/t23_two_params', 'two different width params', '''
module dut #(parameter int W = 8, parameter int V = 4) (input logic [15:0] a, output logic [15:0] o, output logic [15:0] p);
  assign o = W'(a);
  assign p = V'(a);
endmodule''')
m('VT/t24_upper_name', 'long upper-case name', '''
module dut #(parameter int unsigned DATA_WIDTH_P = 12) (input logic [15:0] a, output logic [15:0] o);
  assign o = DATA_WIDTH_P'(a);
endmodule''')
m('VT/t25_same_name_var', 'param name used also as width of decl', '''
module dut #(parameter int W = 8) (input logic [W-1:0] a, output logic [2*W-1:0] o);
  assign o = W'(a) + W'(a);
endmodule''')
# VC: contexts
H = 'module dut #(parameter int W = 8) (input logic clk, input logic [15:0] a, input logic [15:0] b, input logic s, output logic [15:0] o);\n'
for n,body in {
 'c01_always_ff':'  always_ff @(posedge clk) o <= W\'(a);',
 'c02_always_comb':'  always_comb o = W\'(a);',
 'c03_always_star_if':'  always @* if (s) o = W\'(a); else o = b;',
 'c04_concat':'  assign o = {W\'(a[7:0]), b[7:0]};',
 'c05_ternary':'  assign o = s ? W\'(a) : b;',
 'c06_ternary_cond':'  assign o = W\'(a) != 0 ? a : b;',
 'c07_nested_same':'  assign o = W\'(W\'(a));',
 'c08_cast_of_int':'  assign o = W\'(int\'(a));',
 'c09_int_of_cast':'  assign o = int\'(W\'(a));',
 'c10_signed_of_cast':'  assign o = signed\'(W\'(a));',
 'c11_add':'  assign o = W\'(a) + W\'(b);',
 'c12_shift':'  assign o = W\'(a) << 2;',
 'c13_case':'  always_comb case (W\'(a)) 8\'d0: o = b; default: o = a; endcase',
 'c14_for_loop':'  always_comb begin o = 0; for (int i = 0; i < 2; i++) o = o + W\'(a); end',
 'c15_task':'  task automatic t(output logic [15:0] r); r = W\'(a); endtask\n  always_comb t(o);',
 'c16_func_arg':'  function automatic logic [15:0] f(input logic [15:0] x); return x + 1; endfunction\n  assign o = f(W\'(a));',
 'c17_func_local_var':'  function automatic logic [15:0] f(input logic [15:0] x); logic [15:0] t; t = W\'(x); return t; endfunction\n  assign o = f(a);',
 'c18_initial':'  initial o = W\'(16\'h1234);',
 'c19_replication':'  assign o = {2{W\'(a[3:0])}};',
 'c20_select_operand':'  assign o = W\'(a[11:2]);',
 'c21_unary':'  assign o = ~W\'(a);',
 'c22_reduction':'  assign o = {15\'d0, ^W\'(a)};',
 'c23_compare_lit':'  assign o = (W\'(a) == 8\'hff) ? a : b;',
 'c24_net_decl_assign':'  wire [15:0] w = W\'(a);\n  assign o = w;',
 'c25_var_init':'  logic [15:0] v = W\'(16\'h0f0f);\n  assign o = v;',
 'c26_nonblocking_gen_block':'  always_ff @(posedge clk) begin : blk o <= W\'(a); end',
 'c27_named_begin_fn':'  function automatic logic [15:0] f(input logic [15:0] x); begin : bb return W\'(x); end endfunction\n  assign o = f(a);',
 'c28_mult_lit':'  assign o = W\'(a * 3);',
}.items():
    m('VC/'+n, n, H + body + '\nendmodule')
m('VC/c29_param_init', 'parameter initializer of another param', '''
module dut #(parameter int W = 8, parameter logic [15:0] P = W'(16'h1ff)) (output logic [15:0] o);
  assign o = P;
endmodule''')
m('VC/c30_range', 'cast in a packed range', '''
module dut #(parameter int W = 4) (input logic [15:0] a, output logic [15:0] o);
  logic [W'(7):0] t;
  assign t = a[7:0];
  assign o = t;
endmodule''')
m('VC/c31_port_conn', 'cast in a port connection', '''
module sub (input logic [15:0] x, output logic [15:0] y);
  assign y = x;
endmodule
module dut #(parameter int W = 8) (input logic [15:0] a, output logic [15:0] o);
  sub u (.x(W'(a)), .y(o));
endmodule''')
m('VC/c32_param_override_conn', 'cast in a parameter override', '''
module sub #(parameter logic [15:0] K = 0) (output logic [15:0] y);
  assign y = K;
endmodule
module dut #(parameter int W = 8) (output logic [15:0] o);
  sub #(.K(W'(16'h1ff))) u (.y(o));
endmodule''')
m('VC/c33_localparam_fold', 'localparam initializer fold', '''
module dut #(parameter int W = 4) (output logic [15:0] o);
  localparam logic [15:0] L = W'(16'hff);
  assign o = L;
endmodule''')
m('VC/c34_dyn_index', 'cast as index', '''
module dut #(parameter int W = 2) (input logic [15:0] a, input logic [7:0] i, output logic o);
  assign o = a[W'(i)];
endmodule''')
# VG: generate scopes
for n,(pre,post) in {
 'g01_genfor':('  for (genvar i = 0; i < 1; i++) begin : g\n','  end'),
 'g02_gencase':('  case (W) 8: begin : g\n','  end default: begin : h assign o = a; end endcase'),
 'g03_genif_else':('  if (W < 1) begin : h assign o = a; end else begin : g\n','  end'),
 'g04_nested_gen':('  if (W > 1) begin : g if (W > 2) begin : g2\n','  end end'),
 'g05_unnamed_genif':('  if (W > 1)\n','  '),
}.items():
    m('VG/'+n, n, 'module dut #(parameter int W = 8) (input logic [15:0] a, output logic [15:0] o);\n'+pre+'    assign o = W\'(a);\n'+post+'\nendmodule')
m('VG/g06_gen_localparam', 'cast by a generate-local localparam', '''
module dut #(parameter int W = 8) (input logic [15:0] a, output logic [15:0] o);
  if (W > 1) begin : g
    localparam int V = W / 2;
    assign o = V'(a);
  end
endmodule''')
m('VG/g07_genvar_cast', 'cast by a genvar', '''
module dut (input logic [15:0] a, output logic [15:0] o [3]);
  for (genvar i = 1; i < 4; i++) begin : g
    assign o[i-1] = i'(a);
  end
endmodule''')
m('VG/g08_gen_always', 'always inside generate', '''
module dut #(parameter int W = 8) (input logic [15:0] a, output logic [15:0] o);
  if (W > 1) begin : g
    always_comb o = W'(a);
  end
endmodule''')
m('VG/g09_gen_func', 'function in module called from generate', '''
module dut #(parameter int W = 8) (input logic [15:0] a, output logic [15:0] o);
  function automatic logic [15:0] f(input logic [15:0] x); return W'(x); endfunction
  if (W > 1) begin : g
    assign o = f(a);
  end
endmodule''')
m('VG/g10_genfor_twoinst', 'for generate with 2 iterations', '''
module dut #(parameter int W = 8) (input logic [15:0] a, output logic [15:0] o [2]);
  for (genvar i = 0; i < 2; i++) begin : g
    assign o[i] = W'(a) + i;
  end
endmodule''')
# VP: packages
P = 'package p;\n  parameter int unsigned W = 8;\nendpackage\n'
m('VP/p01_imp_explicit_hdr', 'explicit import in header', P+'''module dut import p::W; (input logic [15:0] a, output logic [15:0] o);
  assign o = W'(a);
endmodule''')
m('VP/p02_two_pkgs', 'two packages imported', P+'''package q;
  parameter int unsigned V = 4;
endpackage
module dut (input logic [15:0] a, output logic [15:0] o, output logic [15:0] o2);
  import p::*;
  import q::*;
  assign o = W'(a);
  assign o2 = V'(a);
endmodule''')
m('VP/p03_func_local_import', 'import inside a function body', P+'''module dut (input logic [15:0] a, output logic [15:0] o);
  function automatic logic [15:0] f(input logic [15:0] x);
    import p::*;
    return W'(x);
  endfunction
  assign o = f(a);
endmodule''')
m('VP/p04_pkg_to_pkg_import', 'package function using another package param by import', P+'''package q;
  import p::*;
  function automatic logic [15:0] f(input logic [15:0] x); return W'(x); endfunction
endpackage
module dut (input logic [15:0] a, output logic [15:0] o);
  assign o = q::f(a);
endmodule''')
m('VP/p05_pkg_localparam_fn', 'package localparam in package function', '''package p;
  localparam int W = 6;
  function automatic logic [15:0] f(input logic [15:0] x); return W'(x); endfunction
endpackage
module dut (input logic [15:0] a, output logic [15:0] o);
  assign o = p::f(a);
endmodule''')
m('VP/p06_pkg_param_init_chain', 'package param init by cast of other param', '''package p;
  parameter int W = 4;
  parameter logic [15:0] K = W'(16'hff);
endpackage
module dut (output logic [15:0] o);
  assign o = p::K;
endmodule''')
m('VP/p07_pkg_fn_imported_call', 'package function called through import', '''package p;
  parameter int W = 8;
  function automatic logic [15:0] f(input logic [15:0] x); return W'(x) + 1; endfunction
endpackage
module dut import p::*; (input logic [15:0] a, output logic [15:0] o);
  assign o = f(a);
endmodule''')
m('VP/p08_shadow_local', 'module param shadows imported package param', P+'''module dut import p::*; #(parameter int W = 4) (input logic [15:0] a, output logic [15:0] o);
  assign o = W'(a);
endmodule''')
m('VP/p09_imp_unit_and_func', 'file import used in module function', P+'''import p::*;
module dut (input logic [15:0] a, output logic [15:0] o);
  function automatic logic [15:0] f(input logic [15:0] x); return W'(x); endfunction
  assign o = f(a);
endmodule''')
m('VP/p10_pkg_two_fns', 'package with two functions casting', '''package p;
  parameter int W = 8;
  parameter int V = 3;
  function automatic logic [15:0] f(input logic [15:0] x); return W'(x); endfunction
  function automatic logic [15:0] g(input logic [15:0] x); return V'(x) | W'(x); endfunction
endpackage
module dut (input logic [15:0] a, output logic [15:0] o, output logic [15:0] o2);
  assign o = p::f(a);
  assign o2 = p::g(a);
endmodule''')
m('VP/p11_pkg_param_used_twice_listing', 'package function, package also imported by module', '''package p;
  parameter int W = 8;
  function automatic logic [15:0] f(input logic [15:0] x); return W'(x); endfunction
endpackage
module dut import p::*; (input logic [15:0] a, output logic [15:0] o, output logic [15:0] o2);
  assign o = f(a);
  assign o2 = W'(a);
endmodule''')
m('VP/p12_pkg_unit_param', '$unit parameter', '''parameter int W = 8;
module dut (input logic [15:0] a, output logic [15:0] o);
  assign o = W'(a);
endmodule''')
m('VP/p13_pkg_task', 'package task cast', '''package p;
  parameter int W = 8;
  task automatic t(input logic [15:0] x, output logic [15:0] y); y = W'(x); endtask
endpackage
module dut (input logic [15:0] a, output logic [15:0] o);
  always_comb p::t(a, o);
endmodule''')
# VI: interface/program/class
m('VI/i01_iface_func', 'interface function cast', '''interface ifc #(parameter int W = 8);
  logic [15:0] d;
  function automatic logic [15:0] f(input logic [15:0] x); return W'(x); endfunction
endinterface
module dut (input logic [15:0] a, output logic [15:0] o);
  ifc #(.W(4)) u ();
  assign u.d = a;
  assign o = u.f(a);
endmodule''')
m('VI/i02_iface_always', 'interface always_comb cast', '''interface ifc #(parameter int W = 8) (input logic [15:0] a);
  logic [15:0] d;
  always_comb d = W'(a);
endinterface
module dut (input logic [15:0] a, output logic [15:0] o);
  ifc u (.a(a));
  assign o = u.d;
endmodule''')
m('VI/i03_program', 'program cast', '''program prg #(parameter int W = 8) (input logic [15:0] a, output logic [15:0] o);
  assign o = W'(a);
endprogram
module dut (input logic [15:0] a, output logic [15:0] o);
  prg u (.a(a), .o(o));
endmodule''')
m('VI/i04_class_param_method', 'class parameter in method', '''package p;
  class C #(parameter int W = 8);
    function logic [15:0] f(logic [15:0] x); return W'(x); endfunction
  endclass
endpackage
module dut (input logic [15:0] a, output logic [15:0] o);
  initial begin
    p::C #(4) c;
    c = new;
    o = c.f(a);
  end
endmodule''')
m('VI/i05_class_localparam', 'class localparam in method', '''package p;
  class C;
    localparam int W = 6;
    function logic [15:0] f(logic [15:0] x); return W'(x); endfunction
  endclass
endpackage
module dut (input logic [15:0] a, output logic [15:0] o);
  initial begin
    p::C c;
    c = new;
    o = c.f(a);
  end
endmodule''')
m('VI/i06_class_pkg_param', 'class method reaching package param', '''package p;
  parameter int W = 8;
  class C;
    function logic [15:0] f(logic [15:0] x); return W'(x); endfunction
  endclass
endpackage
module dut (input logic [15:0] a, output logic [15:0] o);
  initial begin
    p::C c;
    c = new;
    o = c.f(a);
  end
endmodule''')
m('VI/i07_iface_port_param', 'interface port param dotted cast', '''interface ifc #(parameter int W = 8);
  logic [15:0] d;
endinterface
module m (ifc bus, input logic [15:0] a, output logic [15:0] o);
  assign o = bus.W'(a);
endmodule
module dut (input logic [15:0] a, output logic [15:0] o);
  ifc #(.W(4)) u ();
  m mm (.bus(u), .a(a), .o(o));
endmodule''')
m('VI/i08_module_class_param', 'module-local class param', '''module dut (input logic [15:0] a, output logic [15:0] o);
  class C #(parameter int W = 8);
    static function logic [15:0] f(logic [15:0] x); return W'(x); endfunction
  endclass
  assign o = C#(4)::f(a);
endmodule''')
# VO: overrides / instances
m('VO/o01_two_inst', 'two instances different W', '''module sub #(parameter int W = 8) (input logic [15:0] a, output logic [15:0] o);
  assign o = W'(a);
endmodule
module dut (input logic [15:0] a, output logic [15:0] o1, output logic [15:0] o2);
  sub #(.W(4)) u1 (.a(a), .o(o1));
  sub #(.W(12)) u2 (.a(a), .o(o2));
endmodule''')
m('VO/o02_positional', 'positional override', '''module sub #(parameter int W = 8) (input logic [15:0] a, output logic [15:0] o);
  assign o = W'(16'hffff) & a;
endmodule
module dut (input logic [15:0] a, output logic [15:0] o);
  sub #(3) u (.a(a), .o(o));
endmodule''')
m('VO/o03_defparam', 'defparam override', '''module sub #(parameter int W = 8) (input logic [15:0] a, output logic [15:0] o);
  assign o = W'(a);
endmodule
module dut (input logic [15:0] a, output logic [15:0] o);
  sub u (.a(a), .o(o));
  defparam u.W = 5;
endmodule''')
m('VO/o04_fold_override_two', 'fold with two overrides', '''module sub #(parameter int W = 8) (output logic [15:0] o);
  assign o = W'(16'h1ff);
endmodule
module dut (output logic [15:0] o1, output logic [15:0] o2);
  sub #(.W(4)) u1 (.o(o1));
  sub u2 (.o(o2));
endmodule''')
m('VO/o05_param_chain', 'param passed down chain', '''module leaf #(parameter int W = 8) (input logic [15:0] a, output logic [15:0] o);
  assign o = W'(a);
endmodule
module mid #(parameter int N = 8) (input logic [15:0] a, output logic [15:0] o);
  leaf #(.W(N - 2)) l (.a(a), .o(o));
endmodule
module dut (input logic [15:0] a, output logic [15:0] o);
  mid #(.N(10)) m (.a(a), .o(o));
endmodule''')
# VS: signed / negative / mask boundaries
F = 'module dut #(parameter int W = {w}) (output logic [{ow}:0] o);\n  assign o = W\'({e});\nendmodule'
for n,(w,ow,e) in {
 's01_neg_lit':(8,15,'-8\'sd3'), 's02_signed_based':(4,7,'8\'sd127'), 's03_mask_eq':(16,15,'16\'hffff'),
 's04_mask_w1':(1,15,'16\'h3'), 's05_mask_w32':(32,63,'40\'hff_ffff_ffff'), 's06_mask_w33':(33,63,'40\'hff_ffff_ffff'),
 's07_mask_w63':(63,63,'64\'hffff_ffff_ffff_ffff'), 's08_mask_w64':(64,63,'64\'hffff_ffff_ffff_ffff'),
 's09_mask_w65':(65,127,'72\'hff_ffff_ffff_ffff_ffff'), 's10_unsized':(4,15,'\'1'), 's11_dec':(4,15,'100'),
 's12_xz':(4,15,'8\'bxx11_zz01'), 's13_wider':(20,15,'16\'hffff'), 's14_negdec':(4,15,'-1'),
 's15_paren_expr':(4,15,'(8\'d200 + 8\'d100)'), 's16_dst_narrow':(12,7,'16\'hfff'),
}.items():
    m('VS/'+n, n, F.format(w=w,ow=ow,e=e))
m('VS/s17_signed_operand', 'signed input operand', '''module dut #(parameter int W = 4) (input logic signed [7:0] a, output logic signed [15:0] o);
  assign o = W'(a);
endmodule''')
m('VS/s18_param_operand', 'parameter operand fold', '''module dut #(parameter int W = 4, parameter int V = 255) (output logic [15:0] o);
  assign o = W'(V);
endmodule''')
m('VS/s19_signed_param_operand', 'signed negative param operand', '''module dut #(parameter int W = 4, parameter int V = -3) (output logic [15:0] o);
  assign o = W'(V);
endmodule''')
m('VS/s20_always_fold', 'fold inside always', '''module dut #(parameter int W = 8) (output logic [15:0] o);
  always_comb o = W'(16'h1ff);
endmodule''')
# VD: dotted
CP = '''package cp;
  typedef struct packed { int unsigned XLEN; int unsigned VLEN; } cfg_t;
  localparam cfg_t DefaultCfg = '{XLEN: 32'd8, VLEN: 32'd4};
endpackage
'''
DM = 'module dut #(parameter cp::cfg_t Cfg = cp::DefaultCfg) (input logic clk, input logic [15:0] a, output logic [15:0] o);\n'
for n,body in {
 'd01_always_ff':'  always_ff @(posedge clk) o <= Cfg.XLEN\'(a);',
 'd02_func':'  function automatic logic [15:0] f(input logic [15:0] x); return Cfg.VLEN\'(x); endfunction\n  assign o = f(a);',
 'd03_genfor':'  for (genvar i = 0; i < 1; i++) begin : g assign o = Cfg.XLEN\'(a); end',
 'd04_gencase':'  case (Cfg.XLEN) 8: begin : g assign o = Cfg.XLEN\'(a); end default: begin : h assign o = a; end endcase',
 'd05_concat':'  assign o = {Cfg.VLEN\'(a), 12\'d0};',
 'd06_ternary':'  assign o = a[0] ? Cfg.XLEN\'(a) : a;',
 'd07_nested_with_bare':'  localparam int W = 4;\n  assign o = W\'(Cfg.XLEN\'(a));',
 'd08_two_members':'  assign o = Cfg.XLEN\'(a) + Cfg.VLEN\'(a);',
 'd09_lit_always':'  always_comb o = Cfg.VLEN\'(16\'hfff);',
}.items():
    m('VD/'+n, n, CP + DM + body + '\nendmodule')
m('VD/d10_nested_struct', 'three-level dotted cast', '''package cp;
  typedef struct packed { int unsigned M; } in_t;
  typedef struct packed { in_t sub; int unsigned N; } cfg_t;
  localparam cfg_t DefaultCfg = '{sub: '{M: 32'd6}, N: 32'd4};
endpackage
module dut #(parameter cp::cfg_t Cfg = cp::DefaultCfg) (input logic [15:0] a, output logic [15:0] o);
  assign o = Cfg.sub.M'(a);
endmodule''')
m('VD/d11_imported_pkg_struct', 'dotted base is imported package localparam', CP + '''module dut import cp::*; (input logic [15:0] a, output logic [15:0] o);
  assign o = DefaultCfg.XLEN'(a);
endmodule''')
m('VD/d12_localparam_struct', 'dotted base is module localparam struct', CP + '''module dut (input logic [15:0] a, output logic [15:0] o);
  localparam cp::cfg_t L = '{XLEN: 32'd5, VLEN: 32'd3};
  assign o = L.XLEN'(a);
endmodule''')
m('VD/d13_two_inst', 'dotted two instances different override', CP + '''module sub #(parameter cp::cfg_t Cfg = cp::DefaultCfg) (input logic [15:0] a, output logic [15:0] o);
  assign o = Cfg.XLEN'(a);
endmodule
module dut (input logic [15:0] a, output logic [15:0] o1, output logic [15:0] o2);
  sub #(.Cfg('{XLEN: 32'd4, VLEN: 32'd2})) u1 (.a(a), .o(o1));
  sub u2 (.a(a), .o(o2));
endmodule''')
m('VD/d14_pkg_fn', 'dotted in a package function', '''package cp;
  typedef struct packed { int unsigned XLEN; int unsigned VLEN; } cfg_t;
  localparam cfg_t DefaultCfg = '{XLEN: 32'd8, VLEN: 32'd4};
  function automatic logic [15:0] f(input logic [15:0] x); return DefaultCfg.XLEN'(x); endfunction
endpackage
module dut (input logic [15:0] a, output logic [15:0] o);
  assign o = cp::f(a);
endmodule''')
m('VD/d15_iface_struct', 'dotted in interface', CP + '''interface ifc #(parameter cp::cfg_t Cfg = cp::DefaultCfg) (input logic [15:0] a);
  logic [15:0] d;
  always_comb d = Cfg.XLEN'(a);
endinterface
module dut (input logic [15:0] a, output logic [15:0] o);
  ifc u (.a(a));
  assign o = u.d;
endmodule''')
m('VD/d16_fold_w1', 'dotted fold width 1', '''package cp;
  typedef struct packed { int unsigned XLEN; } cfg_t;
endpackage
module dut #(parameter cp::cfg_t Cfg = '{XLEN: 32'd1}) (output logic [15:0] o);
  assign o = Cfg.XLEN'(16'h3);
endmodule''')
m('VD/d17_genif_func', 'dotted in function inside generate-if', CP + '''module dut2 #(parameter cp::cfg_t Cfg = cp::DefaultCfg) (input logic [15:0] a, output logic [15:0] o);
  if (Cfg.VLEN > 1) begin : g
    always_comb o = Cfg.VLEN'(a) + 1;
  end
endmodule
module dut (input logic [15:0] a, output logic [15:0] o);
  dut2 #(.Cfg('{XLEN: 32'd8, VLEN: 32'd6})) u (.a(a), .o(o));
endmodule''')
for k,(desc,body) in C.items():
    d = os.path.join(OUT, k); os.makedirs(d, exist_ok=True)
    with open(os.path.join(d,'dut.sv'),'w') as f:
        f.write(f'// v11u506 {k}: attack grid of pass 506 ({desc}).\n// The grid and its README: tools/probe/v11u506repro/README.md.\n' + body)
print(len(C))
C.clear()
m('VN/n01_comp_func', 'computed param, bare cast only in a module function', '''module dut #(parameter int A = 3, parameter W = A + 2) (input logic [15:0] a, output logic [15:0] o);
  function automatic logic [15:0] f(input logic [15:0] x); return W'(x); endfunction
  assign o = f(a);
endmodule''')
m('VN/n02_comp_class', 'computed param, bare cast in a module-local class', '''module dut #(parameter int A = 3, parameter W = A + 2) (input logic [15:0] a, output logic [15:0] o);
  class C;
    static function logic [15:0] f(logic [15:0] x); return W'(x); endfunction
  endclass
  assign o = C::f(a);
endmodule''')
m('VN/n03_noddefault', 'default-less param bare cast', '''module sub #(parameter W) (input logic [15:0] a, output logic [15:0] o);
  assign o = W'(a);
endmodule
module dut (input logic [15:0] a, output logic [15:0] o);
  sub #(.W(5)) u (.a(a), .o(o));
endmodule''')
m('VN/n04_comp_bare_and_paren', 'computed param, bare then paren cast', '''module dut #(parameter int A = 3, parameter W = A + 2) (input logic [15:0] a, output logic [15:0] o, output logic [15:0] p);
  assign o = W'(a);
  assign p = (W)'(a);
endmodule''')
m('VN/n05_comp_paren_then_bare', 'computed param, paren then bare cast', '''module dut #(parameter int A = 3, parameter W = A + 2) (input logic [15:0] a, output logic [15:0] o, output logic [15:0] p);
  assign p = (W)'(a);
  assign o = W'(a);
endmodule''')
m('VN/n06_comp_genif', 'computed param bare cast in generate', '''module dut #(parameter int A = 3, parameter W = A + 2) (input logic [15:0] a, output logic [15:0] o);
  if (A > 1) begin : g
    assign o = W'(a);
  end
endmodule''')
m('VN/n07_comp_localparam_always', 'computed localparam bare cast in always', '''module dut #(parameter int A = 3) (input logic [15:0] a, output logic [15:0] o);
  localparam W = A * 2;
  always_comb o = W'(a);
endmodule''')
m('VN/n08_comp_two_inst', 'computed param, two instances', '''module sub #(parameter int A = 3, parameter W = A + 2) (input logic [15:0] a, output logic [15:0] o);
  assign o = W'(a);
endmodule
module dut (input logic [15:0] a, output logic [15:0] o1, output logic [15:0] o2);
  sub #(.A(1)) u1 (.a(a), .o(o1));
  sub #(.A(6)) u2 (.a(a), .o(o2));
endmodule''')
m('VN/n09_comp_iface', 'computed interface param bare cast', '''interface ifc #(parameter int A = 3, parameter W = A + 2) (input logic [15:0] a);
  logic [15:0] d;
  always_comb d = W'(a);
endinterface
module dut (input logic [15:0] a, output logic [15:0] o);
  ifc u (.a(a));
  assign o = u.d;
endmodule''')
for k,(desc,body) in C.items():
    d = os.path.join(OUT, k); os.makedirs(d, exist_ok=True)
    with open(os.path.join(d,'dut.sv'),'w') as f:
        f.write(f'// v11u506 {k}: attack grid of pass 506 ({desc}).\n// The grid and its README: tools/probe/v11u506repro/README.md.\n' + body)
print(len(C))
