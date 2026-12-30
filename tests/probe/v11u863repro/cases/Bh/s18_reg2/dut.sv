module mB_hs18 (output logic [7:0] o);
  parameter P = 'h5;
  
  reg [P:0] q [0:1];
  assign o = 8'd0;
endmodule
