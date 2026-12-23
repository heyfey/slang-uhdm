module sub (input logic [6:0] s, output logic h);
  assign h = s[0];
endmodule
module top (input logic [6:0] a, b, input logic c, output logic [1:0] h);
  for (genvar i = 0; i < 2; i++) begin : g
    sub u (.s(c ? a : b), .h(h[i]));
  end
endmodule
