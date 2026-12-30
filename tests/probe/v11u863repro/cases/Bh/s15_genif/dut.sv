module mB_hs15 (output logic [7:0] o);
  parameter P = 'h5;
  
  if (1) begin : g
    logic [P:0] q;
  end
  assign o = 8'd0;
endmodule
