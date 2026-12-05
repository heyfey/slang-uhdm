module top (output logic [31:0] q);
  localparam realtime P = 3.0;
  realtime a;
  assign a = P;
  assign q = 0;
endmodule
