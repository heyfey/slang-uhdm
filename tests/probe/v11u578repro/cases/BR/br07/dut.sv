package pk;
  localparam [7:0] p = 8'h5;
endpackage
module dut (input logic [2:0] x, output logic [1:0] y);
  assign y = pk::p[x +: 2];
endmodule
