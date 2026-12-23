module top(output logic [3:0] o, output logic [3:0] p);
  let A = 1;
  initial p = A;
  always_comb o = A + 1;
endmodule
