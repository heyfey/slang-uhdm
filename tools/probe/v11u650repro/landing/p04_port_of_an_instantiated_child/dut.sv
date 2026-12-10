package pk;
  typedef enum logic [2:0] { A = 0, B, C } e_t;
endpackage
module child import pk::*; (input logic [7:0] r_i [C], output logic [7:0] w);
  assign w = r_i[0];
endmodule
module dut (output logic [7:0] w);
  logic [7:0] r [2];
  child u (.r_i(r), .w(w));
endmodule
