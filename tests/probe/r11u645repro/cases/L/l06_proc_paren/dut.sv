module top(output logic [3:0] o);
  let A = 1;
  always_comb o = A();
endmodule
