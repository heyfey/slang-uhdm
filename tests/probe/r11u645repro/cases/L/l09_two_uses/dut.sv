module top(output logic [3:0] o, output logic [3:0] p);
  let A = 1;
  assign o = A;
  assign p = A + 2;
endmodule
