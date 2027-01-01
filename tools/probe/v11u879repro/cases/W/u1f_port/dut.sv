module sub(input logic [15:0] i, output logic [15:0] o);
  assign o = i;
endmodule
module top(output logic [15:0] o);
  parameter P = 'h1f;
  localparam RD = P;
  sub s(.i(RD), .o(o));
endmodule
