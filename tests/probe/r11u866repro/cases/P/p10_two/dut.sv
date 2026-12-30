// two bare-parameter overrides, sorted by name
module top(input logic a);
  parameter P = 2;
  parameter PS = "OPT";
  foo #(.W(P), .D(PS)) u1(.x(a));
endmodule
