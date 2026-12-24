module D #(parameter int P) (input logic clk, input logic v, output logic o);
  assert property (@(posedge clk) v |-> v);
  assign o = v;
endmodule

module top;
  logic o;
endmodule
