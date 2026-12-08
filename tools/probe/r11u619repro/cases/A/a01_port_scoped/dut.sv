package pk; localparam int W = 3; endpackage
module dut (input logic [pk::W-1:0] s, output logic o);
  assign o = s[0];
endmodule
