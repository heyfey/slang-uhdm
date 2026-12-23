interface ifc #(parameter n_p = 2) (input [n_p-1:0] a);
  logic [n_p-1:0] o;
generate
  genvar i;
  assign o = a;
endgenerate
endinterface
module dut (input [1:0] a, output [1:0] o);
  assign o = a;
endmodule
module top; endmodule
