module mB_hs16 (output logic [7:0] o);
  parameter P = 'h5;
  
  for (genvar i = 0; i < 3; i++) begin : g
    logic [P:0] q;
  end
  assign o = 8'd0;
endmodule
