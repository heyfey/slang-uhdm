package pk;
  typedef enum logic [2:0] { A = 0, B, C } e_t;
endpackage
module dut import pk::*; (output logic [7:0] r_o [C]);
  assign r_o[0] = 8'd1;
endmodule
