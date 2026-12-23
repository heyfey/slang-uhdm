package pk;
  parameter Q = 9;
endpackage
module m import pk::*; #(parameter int W = 2, type T = logic [W-1:0]) (input T a, output T o);
  localparam L = W * Q;
  assign o = a + L;
endmodule
module dut (input logic [3:0] a, output logic [3:0] o);
  m #(.W(4)) u (.a(a), .o(o));
endmodule
