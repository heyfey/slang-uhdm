module mB_bs13 (output logic [7:0] o);
  parameter P = 3'b101;
  
  parameter [P:0] R = 1;
  logic [R:0] q;
  assign o = 8'd0;
endmodule
