module dut(output logic [7:0] o);
  logic [7:0] r;
  if (1) begin : a1
    if (1) begin : a2
      if (1) begin : a3
        assign r = 1'b1 ? 8'd5 : 8'd0;
      end
    end
  end
  assign o = r;
endmodule
