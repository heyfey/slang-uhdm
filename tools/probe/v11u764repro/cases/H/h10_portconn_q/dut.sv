package pk;
  parameter logic [1:0] SD = 2'd1;
  parameter logic [3:0] SO = 4'o11;
endpackage
module c(input logic [3:0] i, output logic [3:0] o);
  assign o = i;
endmodule
module top(output logic [3:0] o, output logic [3:0] p);
  c u0(.i(pk::SD), .o(o));
  c u1(.i(pk::SO), .o(p));
endmodule
