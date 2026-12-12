module c(input logic [7:0] i, output logic [7:0] o);
  assign o = i;
endmodule
module top(output logic [7:0] wa);
  c u(.i($bits(4'h1)), .o(wa));
endmodule
