module top(input enum logic [1:0] {A, B} p, output logic [1:0] o);
  localparam logic [1:0] L = B;
  assign o = L;
endmodule
