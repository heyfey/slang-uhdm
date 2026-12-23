module dut(output logic [15:0] o);
  if (1) begin : gb
    logic [15:0] q;
    assign q = 1'b1 ? 16'd5 : 16'd0;
  end
endmodule
