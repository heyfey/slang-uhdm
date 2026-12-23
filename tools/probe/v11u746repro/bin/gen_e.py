#!/usr/bin/env python3
# Grid E: the argument-form boundaries in the template of the implementer's
# equal cases (no typedef, a packed formal), every element 3.
import os,sys
out=sys.argv[1]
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
def mk(ew, expr, T, decl, call, hdr_extra="", inst_extra="", pre=""):
    t=f"bit [7:0][{ew-1}:0]"
    return f"""{pre}module sub #(
  parameter int N = 8{hdr_extra}
)(
  output logic o_result
);
  function automatic int cnt({t} l);
    int r;
    r = 0;
    for (int i = 0;i < 8;++i) begin
      r += {expr};
    end
    return r;
  endfunction
{decl}
  localparam int NEXT = {call};

  generate
{gens(T)}  endgenerate
endmodule

module top;
  logic r0;
  sub #(.N(8){inst_extra}) u0 (.o_result(r0));
endmodule
"""
AND=("(l[i] & 1)",8); OR=("(l[i] | 4)",56); XOR=("(l[i] ^ 1)",16); NE=("((l[i] != 0) ? 1 : 0)",8); ADD=("(l[i] + 1)",32)
p16="'{"+",".join(["16'd3"]*8)+"}"; c16="{"+",".join(["16'd3"]*8)+"}"; r16="{8{16'd3}}"
u="'{3,3,3,3,3,3,3,3}"
T16="bit [7:0][15:0]"; T8="bit [7:0][7:0]"
cells={}
for opn,(e,T) in (('and',AND),('or',OR),('xor',XOR),('ne',NE)):
    cells[f'repl_{opn}']=mk(16,e,T,f"  localparam {T16} LIST = {r16};","cnt(LIST)")
    cells[f'pat_{opn}']=mk(16,e,T,f"  localparam {T16} LIST = {p16};","cnt(LIST)")
    cells[f'cat_{opn}']=mk(16,e,T,f"  localparam {T16} LIST = {c16};","cnt(LIST)")
# width: unsized elements, 8 x 8 bits against 8 x 16 bits
for opn,(e,T) in (('and',AND),('ne',NE)):
    cells[f'w64_pat_{opn}']=mk(8,e,T,f"  localparam {T8} LIST = {u};","cnt(LIST)")
    cells[f'w128_pat_{opn}']=mk(16,e,T,f"  localparam {T16} LIST = {u};","cnt(LIST)")
    cells[f'w64_hex_{opn}']=mk(8,e,T,f"  localparam {T8} LIST = 64'h0303030303030303;","cnt(LIST)")
    cells[f'w128_hex_{opn}']=mk(16,e,T,f"  localparam {T16} LIST = 128'h00030003000300030003000300030003;","cnt(LIST)")
    # override at the instance against none
    cells[f'ovr_pat_{opn}']=mk(16,e,T,"","cnt(LIST)",hdr_extra=f",\n  parameter {T16} LIST = {p16}",inst_extra=f", .LIST({p16})")
    cells[f'novr_pat_{opn}']=mk(16,e,T,"","cnt(LIST)",hdr_extra=f",\n  parameter {T16} LIST = {p16}")
    # in-call forms: replication, default pattern, a size cast of the replication
    cells[f'call_repl_{opn}']=mk(16,e,T,f"  localparam {T16} LIST = '0;",f"cnt({r16})")
    cells[f'call_dflt_{opn}']=mk(16,e,T,f"  localparam {T16} LIST = '0;","cnt('{default:16'd3})")
    cells[f'call_cast_{opn}']=mk(16,e,T,f"  localparam {T16} LIST = '0;",f"cnt(128'({r16}))")
    # a parameter chain to a pattern and to a replication
    cells[f'chain_pat_{opn}']=mk(16,e,T,f"  localparam {T16} L0 = {p16};\n  localparam {T16} LIST = L0;","cnt(LIST)")
    cells[f'chain_repl_{opn}']=mk(16,e,T,f"  localparam {T16} L0 = {r16};\n  localparam {T16} LIST = L0;","cnt(LIST)")
# the bitwise flow under WIDEPAT: an explicit cast, a local copy, an unrelated local
cells['pat_castand']=mk(16,"(int'(l[i]) & 1)",8,f"  localparam {T16} LIST = {p16};","cnt(LIST)")
cells['cat_castand']=mk(16,"(int'(l[i]) & 1)",8,f"  localparam {T16} LIST = {c16};","cnt(LIST)")
cells['pat_add']=mk(16,ADD[0],ADD[1],f"  localparam {T16} LIST = {p16};","cnt(LIST)")
cells['pat_shl']=mk(16,"(l[i] << 1)",48,f"  localparam {T16} LIST = {p16};","cnt(LIST)")
for k,s in cells.items():
    d=os.path.join(out,k); os.makedirs(d,exist_ok=True); open(os.path.join(d,'dut.sv'),'w').write(s)
print(len(cells))
