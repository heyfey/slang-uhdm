module top (output logic [31:0] q);
  localparam int P = -3;
  realtime a;
  assign a = P;
  assign q = 0;
endmodule
