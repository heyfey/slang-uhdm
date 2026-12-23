package pk; localparam int P = 255; localparam int unsigned W8 = 8; endpackage
module dut import pk::*; (output logic [15:0] o);
  
  assign o = 8'(P) + 8'd1;
endmodule
