module top(output logic [7:0] o);
  enum logic [7:0] {R[2] = 8'h10} rv;
  assign rv = R1;
  assign o = rv;
endmodule
