package pk; localparam int W = 3; endpackage
module dut (output logic [7:0] o);
  localparam int L = pk::W * 2;
  assign o = L;
endmodule
