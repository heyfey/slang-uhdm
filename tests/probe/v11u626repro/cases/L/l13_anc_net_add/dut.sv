module dut(output logic [7:0] o);
  if (1) begin : a1
    wire [7:0] q;
    if (1) begin : a2
      assign q = 1'b1 ? (8'd2 + 8'd3) : 8'd6;
    end
  end
endmodule
