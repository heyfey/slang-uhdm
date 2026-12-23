module top(input logic [3:0] b, output logic [3:0] o);
  let A = 1;
  always_comb o = b + A;
endmodule
