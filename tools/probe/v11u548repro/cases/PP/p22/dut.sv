package pk;
  parameter Q = 9;
  typedef logic [3:0] n_t;
endpackage
module m #(parameter int W = 2, type T = pk::n_t, int K = 1) (input T a, output T o);
  import pk::*;
  assign o = a + K + Q;
endmodule
module dut (input logic [3:0] a, output logic [3:0] o);
  m u (.a(a), .o(o));
endmodule
