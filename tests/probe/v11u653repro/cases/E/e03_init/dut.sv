module top(output logic [3:0] o);
  enum logic [1:0] {M0, M1} [1:0] vi = '0;
  assign o = vi;
endmodule
