package pk;
  localparam int W = 8;
  localparam logic [W-1:0] RC [2] = '{8'h01, 8'h82};
endpackage
module top(output logic [7:0] o);
  assign o = pk::RC[1];
endmodule
