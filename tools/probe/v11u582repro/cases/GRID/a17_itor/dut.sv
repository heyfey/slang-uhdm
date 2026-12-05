module top (output logic [31:0] q);
  localparam real P = $itor(2);
  assign q = P;
endmodule
