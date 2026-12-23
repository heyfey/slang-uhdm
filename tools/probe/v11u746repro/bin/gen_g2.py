#!/usr/bin/env python3
# Grid G2: expression shape x {pat, cat, repl} argument, every element 16'd3.
import os,sys
out=sys.argv[1]; E="16'd3"
vals={'pat':"'{"+",".join([E]*8)+"}", 'cat':"{"+",".join([E]*8)+"}", 'repl':"{8{%s}}"%E}
def loopf(expr, extra_decl="", extra_stmt="", args="t_l l"):
    return f"""  function automatic int cnt({args});
    int r;{extra_decl}
    r = 0;{extra_stmt}
    for (int i = 0;i < 8;++i) begin
      r += {expr};
    end
    return r;
  endfunction"""
shapes={
 'andR':  (loopf("(1 & l[i])"), "cnt(LIST)", 8),
 'castand':(loopf("(int'(l[i]) & 1)"), "cnt(LIST)", 8),
 'negand':(loopf("((-l[i]) & 1)"), "cnt(LIST)", 8),
 'andne': (loopf("(((l[i] & 1) != 0) ? 1 : 0)"), "cnt(LIST)", 8),
 'andsh': (loopf("((l[i] & 3) >> 1)"), "cnt(LIST)", 8),
 'xnor':  (loopf("((l[i] ~^ 16'hFFFF) & 16'hF)"), "cnt(LIST)", 24),
 'localcp':(loopf("(m[i] & 1)", "\n    t_l m;", "\n    m = l;"), "cnt(LIST)", 8),
 'twof':  (loopf("(l[i] & k[i])", args="t_l l, t_l k"), "cnt(LIST, LIST)", 24),
 'nested':(loopf("(l[i] & 1)")+"\n  function automatic int outer(t_l l);\n    return cnt(l);\n  endfunction", "outer(LIST)", 8),
 'bitsel':(loopf("(l[i][0] & 1)"), "cnt(LIST)", 8),
 'eltsel_ne':(loopf("((l[i][1:0] != 0) ? 1 : 0)"), "cnt(LIST)", 8),
}
gens=lambda T:[('g_pos','NEXT > 0'),('g_eqt','NEXT == %d'%T),('g_eq1','NEXT == 1'),('g_lt3','NEXT < 3')]
def mk(fn,call,T,val):
    g=""
    for k,(nm,cond) in enumerate(gens(T)):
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
    return f"""module sub #(
  parameter int N = 8
)(
  output logic o_result
);
  typedef bit [7:0][15:0] t_l;
{fn}
  localparam t_l LIST = {val};
  localparam int NEXT = {call};

  generate
{g}  endgenerate
endmodule

module top;
  logic r0;
  sub #(.N(8)) u0 (.o_result(r0));
endmodule
"""
for s,(fn,call,T) in shapes.items():
    for v,val in vals.items():
        d=os.path.join(out,f"{s}_{v}"); os.makedirs(d,exist_ok=True)
        open(os.path.join(d,'dut.sv'),'w').write(mk(fn,call,T,val))
# unpacked array and struct formals
up="""module sub #(
  parameter int N = 8
)(
  output logic o_result
);
  function automatic int cnt(int l [8]);
    int r;
    r = 0;
    for (int i = 0;i < 8;++i) begin
      r += (l[i] & 1);
    end
    return r;
  endfunction
  localparam int LIST [8] = %s;
  localparam int NEXT = cnt(LIST);
"""
for nm,val in (('unp_pat',"'{3,3,3,3,3,3,3,3}"),('unp_dflt',"'{default:3}")):
    d=os.path.join(out,nm); os.makedirs(d,exist_ok=True)
    s=mk("","",8,"") ; body=s[s.index("  generate"):]
    open(os.path.join(d,'dut.sv'),'w').write(up%val+"\n"+body)
