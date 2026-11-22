interface dut #(parameter n_p = 2) (input [n_p-1:0] a);
  logic [n_p-1:0] o, p;
generate
  assign o = a;
  assign p = ~a;
endgenerate
endinterface
module top; endmodule
