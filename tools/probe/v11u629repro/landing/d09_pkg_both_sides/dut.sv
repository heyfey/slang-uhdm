package pk; localparam int P = 255; localparam int unsigned W8 = 8; endpackage
module dut  (output logic [7:0] o);
  
  assign o = 8'(pk::P) - 8'(pk::P);
endmodule
