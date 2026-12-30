module mB_bs03 (output logic [7:0] o);
  parameter P = 3'b101;
  
  logic [P:P] q;
  assign o = 8'd0;
endmodule
