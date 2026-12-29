module top(input logic a, output logic [3:0] z);
  logic [3:0] v;
  logic s;
  assign v = {4{a}};
  assign s = a;
  assign z = v ^ {4{s}};
endmodule
