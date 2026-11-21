module child(input logic [7:0] i = 4'bx1, output logic [7:0] o);
  assign o = i;
endmodule
module top(output logic [7:0] o);
  child c(.o(o));
endmodule
