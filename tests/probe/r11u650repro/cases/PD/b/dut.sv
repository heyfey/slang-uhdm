package pk;
  typedef enum logic [2:0] { A = 0, B, C } e_t;
endpackage
module dut (output logic [7:0] w);
  import pk::*;
  logic [7:0] x [B];
  child u (.r_i(x), .w(w));
endmodule
module child import pk::*; (input logic [7:0] r_i [B], output logic [7:0] w);
  assign w = r_i[0];
endmodule
