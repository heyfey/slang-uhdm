module sub(input logic [3:0] i, output logic [3:0] o);
  assign o = i;
endmodule
module top(output logic [3:0] o);
  sub u(.i(2'b11 + 2'b01), .o(o));
endmodule
