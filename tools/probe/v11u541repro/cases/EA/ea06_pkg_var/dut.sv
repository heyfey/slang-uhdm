package pk;
  typedef enum logic [1:0] { A, B, C } e_t;
  e_t [1:0] tbl [2];
endpackage
module dut (input logic [3:0] x, output logic [3:0] o);
  assign o = x ^ pk::tbl[0];
endmodule
