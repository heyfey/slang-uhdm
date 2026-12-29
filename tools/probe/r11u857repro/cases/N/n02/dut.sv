module sub(input logic a, output logic [3:0] z);
  logic [3:0] v;
  logic s;
  assign v = {4{a}};
  assign s = a;
  assign z = v ^ {4{s}};
endmodule
module top(input logic a, output logic [3:0] z);
  sub u(.a(a), .z(z));
endmodule
