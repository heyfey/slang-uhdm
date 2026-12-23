module dut(output logic [31:0] o);
  if (1) begin : g
    assign o = 1'b1 ? 8'd5 : '0;
  end
endmodule
