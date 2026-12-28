module sub (input logic [7:0] a, output logic [7:0] o);
  assign o = a;
endmodule
module top (input logic [7:0] b, input logic [7:0] c, output logic [7:0] y);
  let w(x) = x;
  sub u(.a(w(b)), .o(y));
endmodule
