module top(input logic a, output logic [3:0] z);
  logic [3:0] v;
  assign v = {4{a}};
  assign z = v;
endmodule
