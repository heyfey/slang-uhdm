module mE_e16 (output logic [7:0] o);
  parameter A = 1'b1;
  parameter [3:0] P = A;
  logic [P:0] q;
  assign o = 8'd0;
endmodule
