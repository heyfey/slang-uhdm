package pk;
  localparam int V = 8;
endpackage
module core import pk::*; #(parameter int W = 8) (output logic [7:0] o);
  localparam logic [V-1:0] RC [2] = '{8'h01, 8'h82};
  assign o = RC[1];
endmodule
module top(output logic [7:0] o);
  core u(.o);
endmodule
