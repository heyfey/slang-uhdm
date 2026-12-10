package pk;
  localparam int C = 2;
endpackage
module dut import pk::*; (input logic [7:0] r_i [C], output logic [7:0] w);
  assign w = r_i[0];
endmodule
