module top (output logic [31:0] q);
  localparam real P = 9007199254740992.0;
  assign q = P;
endmodule
