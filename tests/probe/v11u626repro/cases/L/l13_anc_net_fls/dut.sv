module dut(output logic [7:0] o);
  if (1) begin : a1
    wire [7:0] q;
    if (1) begin : a2
      assign q = 1'b0 ? 8'd5 : 8'd6;
    end
  end
endmodule
