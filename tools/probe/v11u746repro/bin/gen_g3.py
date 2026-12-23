#!/usr/bin/env python3
# Grid G3: the boundaries of the pattern-argument poison.
import os,sys
out=sys.argv[1]; E="16'd3"
pat="'{"+",".join([E]*8)+"}"; cat="{"+",".join([E]*8)+"}"; repl="{8{%s}}"%E
def loopf(expr, extra_decl="", extra_stmt="", args="t_l l"):
    return f"""  function automatic int cnt({args});
    int r;{extra_decl}
    r = 0;{extra_stmt}
    for (int i = 0;i < 8;++i) begin
      r += {expr};
    end
    return r;
  endfunction"""
def gens(T):
    g=""
    for k,(nm,cond) in enumerate([('g_pos','NEXT > 0'),('g_eqt','NEXT == %d'%T),('g_eq1','NEXT == 1'),('g_lt3','NEXT < 3')]):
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
    return g
def mk(fn,decl,call,T,hdr="  parameter int N = 8",inst="sub #(.N(8)) u0 (.o_result(r0));",td="  typedef bit [7:0][15:0] t_l;"):
    return f"""module sub #(
{hdr}
)(
  output logic o_result
);
{td}
{fn}
{decl}
  localparam int NEXT = {call};

  generate
{gens(T)}  endgenerate
endmodule

module top;
  logic r0;
  {inst}
endmodule
"""
cells={}
AND=loopf("(l[i] & 1)"); NE=loopf("((l[i] != 0) ? 1 : 0)")
for v,val in (('pat',pat),('cat',cat)):
    cells[f'unrel_{v}']=mk(loopf("(m[i] & 1) + ((l[i] != 0) ? 1 : 0)","\n    t_l m;","\n    m = {8{16'd1}};"),f"  localparam t_l LIST = {val};","cnt(LIST)",16)
    cells[f'addand_{v}']=mk(loopf("((l[i] + 1) & 4)"),f"  localparam t_l LIST = {val};","cnt(LIST)",32)
    cells[f'lcl_and_{v}']=mk(loopf("(m & 1)","\n    bit [15:0] m;","" ).replace("      r += (m & 1);","      m = l[i];\n      r += (m & 1);"),f"  localparam t_l LIST = {val};","cnt(LIST)",8)
    cells[f'tern_{v}']=mk(loopf("((l[i] > 2) ? 1 : 0)"),f"  localparam t_l LIST = {val};","cnt(LIST)",8)
    cells[f'redor_{v}']=mk(loopf("(|l[i])"),f"  localparam t_l LIST = {val};","cnt(LIST)",8)
    cells[f'shl_{v}']=mk(loopf("(l[i] << 1)"),f"  localparam t_l LIST = {val};","cnt(LIST)",48)
# port parameter default pattern, not overridden / overridden with the same pattern
for nm,inst in (('dpat_noovr',"sub #(.N(8)) u0 (.o_result(r0));"),('dpat_ovr',f"sub #(.N(8), .LIST({pat})) u0 (.o_result(r0));")):
    for opn,fn in (('and',AND),('ne',NE)):
        cells[f'{nm}_{opn}']=mk(fn,"","cnt(LIST)",8,hdr=f"  parameter int N = 8,\n  parameter bit [7:0][15:0] LIST = {pat}",inst=inst)
# literals in the call
for nm,arg in (('call_pat',pat),('call_repl',repl),('call_dflt',"'{default:%s}"%E),('call_rpat',"'{8{%s}}"%E),('call_cat',cat)):
    for opn,fn in (('and',AND),('ne',NE)):
        cells[f'{nm}_{opn}']=mk(fn,"  localparam t_l LIST = '0;",f"cnt({arg})",8)
# 64-bit lists: a sized literal against a concatenation
td4="  typedef bit [3:0][15:0] t_l;"
f4=lambda e: loopf(e).replace("i < 8","i < 4")
for nm,val in (('hex64',"64'h0003000300030003"),('cat64',"{16'd3,16'd3,16'd3,16'd3}"),('pat64',"'{16'd3,16'd3,16'd3,16'd3}")):
    for opn,e in (('and',"(l[i] & 1)"),('ne',"((l[i] != 0) ? 1 : 0)"),('add',"(l[i] + 1)")):
        cells[f'{nm}_{opn}']=mk(f4(e),f"  localparam t_l LIST = {val};","cnt(LIST)",16 if opn=='add' else 4,td=td4)
# a dflt pattern and a sized literal through a parameter chain
cells['ppd_ne']=mk(NE,"  localparam t_l L0 = '{default:16'd3};\n  localparam t_l LIST = L0;","cnt(LIST)",8)
cells['pph_ne']=mk(NE,"  localparam t_l L0 = 128'h00030003000300030003000300030003;\n  localparam t_l LIST = L0;","cnt(LIST)",8)
for k,s in cells.items():
    d=os.path.join(out,k); os.makedirs(d,exist_ok=True); open(os.path.join(d,'dut.sv'),'w').write(s)
