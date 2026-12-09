module top(output logic [3:0] o);
  let C = 2;
  let B = C;
  let A = B();
  assign o = A;
endmodule
