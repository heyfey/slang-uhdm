module mA_a03 (output logic [7:0] o);
  localparam P = {3{1'b1}};
  logic [P:0] q;
  assign o = 8'd0;
endmodule
