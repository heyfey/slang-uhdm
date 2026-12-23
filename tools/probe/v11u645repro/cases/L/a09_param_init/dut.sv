module top(output logic [3:0] o);
  let A = 1;
  localparam int P = A;
  assign o = P;
endmodule
