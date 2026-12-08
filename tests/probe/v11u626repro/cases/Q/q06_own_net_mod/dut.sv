module dut(output logic [7:0] o);
  wire [7:0] q;
  if (1) begin : a1
    assign q = 1'b1 ? 8'd5 : 8'd6;
  end
endmodule
