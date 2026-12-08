module dut(output logic [7:0] o);
  assign o = 1'b1 ? (8'd2 || 8'd0) : 8'd1;
endmodule
