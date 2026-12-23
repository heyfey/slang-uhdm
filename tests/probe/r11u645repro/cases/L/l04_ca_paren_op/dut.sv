module top(output logic [3:0] o);
  let A = 1;
  assign o = A() + 1;
endmodule
