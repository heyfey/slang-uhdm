#!/usr/bin/env python3
# Grid G1: argument form x operator for the poison law. Every element is 16'd3.
import os,sys
out=sys.argv[1]
E="16'd3"
pat="'{"+",".join([E]*8)+"}"
cat="{"+",".join([E]*8)+"}"
forms={
 'pat': ("localparam t_l LIST = %s;"%pat, "LIST", ""),
 'repl':("localparam t_l LIST = {8{%s}};"%E, "LIST", ""),
 'cat': ("localparam t_l LIST = %s;"%cat, "LIST", ""),
 'dflt':("localparam t_l LIST = '{default:%s};"%E, "LIST", ""),
 'rpat':("localparam t_l LIST = '{8{%s}};"%E, "LIST", ""),
 'tpat':("localparam t_l LIST = t_l%s;"%pat, "LIST", ""),
 'hex': ("localparam t_l LIST = 128'h00030003000300030003000300030003;", "LIST", ""),
 'litpat':("localparam t_l LIST = '0;", "t_l'(%s)"%pat, ""),
 'litrepl':("localparam t_l LIST = '0;", "t_l'({8{%s}})"%E, ""),
 'pp':  ("localparam t_l L0 = %s;\n  localparam t_l LIST = L0;"%pat, "LIST", ""),
 'ppr': ("localparam t_l L0 = {8{%s}};\n  localparam t_l LIST = L0;"%E, "LIST", ""),
 'pkg': ("localparam t_l LIST = '0;", "pk::PL", "pat"),
 'pkgr':("localparam t_l LIST = '0;", "pk::PL", "repl"),
 'ovr': ("", "LIST", "ovr"),
 'ovrr':("", "LIST", "ovrr"),
}
ops={ # name: (expr, value per element 3)
 'and':("(l[i] & 1)",1), 'or':("(l[i] | 4)",7), 'xor':("(l[i] ^ 1)",2),
 'ne':("((l[i] != 0) ? 1 : 0)",1), 'add':("(l[i] + 1)",4),
}
def mk(form,op):
    decl,arg,extra=forms[form]; ex,v=ops[op]; T=8*v
    pkg=""; hdr="  parameter int N = 8"; inst="sub #(.N(8)) u0 (.o_result(r0));"
    if extra in('pat','repl'):
        val=pat if extra=='pat' else "{8{%s}}"%E
        pkg="package pk;\n  typedef bit [7:0][15:0] t_l;\n  localparam t_l PL = %s;\nendpackage\n\n"%val
    if extra in('ovr','ovrr'):
        hdr="  parameter int N = 8,\n  parameter bit [7:0][15:0] LIST = '0"
        val=pat if extra=='ovr' else "{8{%s}}"%E
        inst="sub #(.N(8), .LIST(%s)) u0 (.o_result(r0));"%val
    gens=[('g_pos','NEXT > 0'),('g_eqt','NEXT == %d'%T),('g_eq1','NEXT == 1'),('g_lt3','NEXT < 3')]
    g=""
    for k,(nm,cond) in enumerate(gens):
        a=chr(ord('a')+2*k); b=chr(ord('a')+2*k+1)
        g+=f"""    if ({cond}) begin : {nm}
      logic {a}_mark;
      always_comb begin
        {a}_mark = 1'b1;
      end
    end
    else begin : {nm}
      logic {b}_mark;
      always_comb begin
        {b}_mark = 1'b0;
      end
    end
"""
    return f"""{pkg}module sub #(
{hdr}
)(
  output logic o_result
);
  typedef bit [7:0][15:0] t_l;
  function automatic int cnt(t_l l);
    int r;
    r = 0;
    for (int i = 0;i < 8;++i) begin
      r += {ex};
    end
    return r;
  endfunction
  {decl}
  localparam int NEXT = cnt({arg});

  generate
{g}  endgenerate
endmodule

module top;
  logic r0;
  {inst}
endmodule
""".replace("  \n  localparam int NEXT","  localparam int NEXT")
for f in forms:
    for o in ops:
        d=os.path.join(out,f"{f}_{o}"); os.makedirs(d,exist_ok=True)
        open(os.path.join(d,'dut.sv'),'w').write(mk(f,o))
