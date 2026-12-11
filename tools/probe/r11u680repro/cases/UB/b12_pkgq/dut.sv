package pk;
  localparam int W = 8;
endpackage
module core #(parameter int W = 8) (output logic [7:0] o);
  localparam logic [pk::W-1:0] RC [2] = '{8'h01, 8'h82};
  assign o = RC[1];
endmodule
module top(output logic [7:0] o);
  core u(.o);
endmodule
