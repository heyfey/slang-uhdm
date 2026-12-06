package pk;
  localparam int P = 300;
endpackage
module top;
  wire [7:0] n = pk::P;
endmodule
