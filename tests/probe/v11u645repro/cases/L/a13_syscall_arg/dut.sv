module top(output logic [3:0] o);
  let A = 5;
  assign o = $clog2(A);
endmodule
