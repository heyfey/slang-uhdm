module top(output logic [3:0] o, output logic [3:0] p);
  let A = 1;
  logic [3:0] v = A;
  always_comb o = A;
  assign p = v;
endmodule
