module top(input logic a, b, output logic o);
  let c = a & b;
  assign o = c;
endmodule
