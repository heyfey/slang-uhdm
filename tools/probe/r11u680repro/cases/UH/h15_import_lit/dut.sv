package pk;
  localparam logic [8-1:0] RC [2] = '{8'h01, 8'h82};
endpackage
module top import pk::*; (output logic [7:0] o);
  assign o = RC[1];
endmodule
