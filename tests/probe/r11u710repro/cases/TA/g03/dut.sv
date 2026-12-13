module sub (input logic [6:0] s, output logic h);
  assign h = s[0];
endmodule
module top (input logic [6:0] a, b, c, output logic [2:0] h);
  for (genvar i = 0; i < 3; i++) begin : g
    sub u (.s(i == 0 ? a : (i == 1 ? b : c)), .h(h[i]));
  end
endmodule
