package pk; localparam int W = 3; endpackage
module dut import pk::*; (output logic o);
  logic [W-1:0] s;
  assign s = '0;
  assign o = s[0];
endmodule
