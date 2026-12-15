#!/usr/bin/env python3
# Grid G4: the compound write-back shape (an escaping write index, demanded by a
# scalar parameter) against the operator, the literal form, the place and the count.
import os,sys
out=sys.argv[1]
def body(step, init="0", pkg=False):
    return f"""  function automatic bit [N-1:0][15:0] get_sub_n_list(int n);
    bit [N-1:0][15:0] list;
    int               list_index;
    bit [15:0]        current_n;
    bit [15:0]        half_n;
    list        = '0;
    list_index  = {init};
    current_n   = 16'(n);
    while (current_n > 0) begin
      half_n  = current_n / 2;
      if ((current_n > 4) && (half_n <= 4)) begin
        list[list_index]  = half_n;
      end
      else if (current_n >= 4) begin
        list[list_index]  = 4;
      end
      else begin
        list[list_index]  = current_n;
      end
      current_n   -= list[list_index];
      {step}
    end
    return list;
  endfunction
  function automatic int get_next_n(bit [N-1:0][15:0] sub_n_list);
    int next_n;
    next_n  = 0;
    for (int i = 0;i < N;++i) begin
      next_n  += ((sub_n_list[i] != 0) ? 1 : 0);
    end
    return next_n;
  endfunction
"""
def mod(step, init="0", extra=""):
    return f"""module orv #(
  parameter int WIDTH = 2,
  parameter int N     = 20
)(
  input   logic [N-1:0][WIDTH-1:0]  i_data,
  output  logic [WIDTH-1:0]         o_result
);
{extra}{body(step, init)}  localparam  bit [N-1:0][15:0] SUB_N_LIST  = get_sub_n_list(N);
  localparam  int               NEXT_N      = get_next_n(SUB_N_LIST);
  assign o_result = SUB_N_LIST[0][WIDTH-1:0] ^ WIDTH'(NEXT_N);
endmodule
"""
def top(k, gen=False):
    outs=", ".join(f"output logic [1:0] o{i}" for i in range(k))
    insts="\n".join(f"  orv #(.N(25)) u{i} (.i_data(d), .o_result(o{i}));" for i in range(k))
    if gen:
        insts="  if (1) begin : g\n"+"\n".join("  "+l for l in insts.split("\n"))+"\n  end"
    return f"""module top (input logic [24:0][1:0] d, {outs});
{insts}
endmodule
"""
cells={
 'add1_x2': mod("list_index  += 1;")+top(2),
 'add1_x1': mod("list_index  += 1;")+top(1),
 'add1_x3': mod("list_index  += 1;")+top(3),
 'add1_gen3': mod("list_index  += 1;")+top(3,True),
 'add2_x2': mod("list_index  += 2;")+top(2),
 'addsz_x2': mod("list_index  += 32'd1;")+top(2),
 'addbit_x2': mod("list_index  += 1'b1;")+top(2),
 'addlp_x2': mod("list_index  += STEP;", extra="  localparam int STEP = 1;\n")+top(2),
 'inc_x2': mod("list_index++;")+top(2),
 'plain_x2': mod("list_index  = list_index + 1;")+top(2),
 'sub1_x2': mod("list_index  -= -1;")+top(2),
 'or_x2': mod("list_index  |= 0; list_index += 1;")+top(2),
 'shl_x2': mod("list_index  <<= 0; list_index += 1;")+top(2),
 'mul_x2': mod("list_index  *= 1; list_index += 1;")+top(2),
}
for k,s in cells.items():
    d=os.path.join(out,k); os.makedirs(d,exist_ok=True); open(os.path.join(d,'dut.sv'),'w').write(s)
