module top(input logic [3:0] b, output logic o);
  let A = 1;
  assign o = b[A];
endmodule
