module mB_bs16 (output logic [7:0] o);
  parameter P = 3'b101;
  
  for (genvar i = 0; i < 3; i++) begin : g
    logic [P:0] q;
  end
  assign o = 8'd0;
endmodule
