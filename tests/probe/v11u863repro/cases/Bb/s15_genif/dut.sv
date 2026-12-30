module mB_bs15 (output logic [7:0] o);
  parameter P = 3'b101;
  
  if (1) begin : g
    logic [P:0] q;
  end
  assign o = 8'd0;
endmodule
