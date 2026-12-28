package pk;
  localparam integer M = 2;
  localparam integer Y = (M == 2) ? M - 1 : 0;
endpackage
module sub #(parameter integer N = 2) (output logic [31:0] o);
  assign o = pk::Y;
endmodule

module top(output logic [31:0] o);
  sub u0(.o(o));
endmodule
