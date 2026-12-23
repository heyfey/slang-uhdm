module top(input logic [3:0] b, output logic [3:0] o, output logic [3:0] p);
  let A = 1;
  initial p = A;
  assign o = b + A;
endmodule
