module c(input logic [7:0] i, output logic [7:0] o);
  assign o = i;
endmodule
module top(output logic [7:0] wa);
  logic [7:0] w;
  assign w = $bits(4'h1);
  c u(.i(w), .o(wa));
endmodule
