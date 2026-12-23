module dut(output logic [15:0] o);
  if (1) begin : gb
    logic [15:0] q;
    assign q[7:0] = 1'b1 ? 8'd5 : 8'd0;
  end
endmodule
