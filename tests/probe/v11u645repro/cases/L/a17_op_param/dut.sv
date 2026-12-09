module top(output logic [3:0] o);
  localparam P = 2;
  let A = 1;
  assign o = A + P;
endmodule
