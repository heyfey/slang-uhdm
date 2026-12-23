module top(input logic [3:0] a, output logic o);
  let one(x) = $countones(x) == 1;
  assign o = one(a);
endmodule
