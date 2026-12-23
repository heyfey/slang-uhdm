module leaf #(parameter type T = logic) (input T a, output logic o);
  assign o = ^a;
endmodule
module dut #(parameter int W = 4) (input logic [W-1:0] a, output logic [1:0] o);
  localparam type T = logic [W-1:0];
  leaf #(.T(T)) u0 (.a(a), .o(o[0]));
  leaf #(.T(T)) u1 (.a(a), .o(o[1]));
endmodule
