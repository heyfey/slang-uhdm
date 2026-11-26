package pk;
  typedef enum logic [1:0] { A, B, C } e_t;
endpackage
module dut (input logic [7:0] a, output logic [1:0] o);
  assign o = pk::e_t'(a[1:0]);
endmodule
