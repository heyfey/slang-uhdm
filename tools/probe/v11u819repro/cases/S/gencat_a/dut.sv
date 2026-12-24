module dut #(parameter int PN = 2) (output logic o);
  if (1) begin : g
    logic [63:0] w;
    assign w = {(4'd1 << 3), 8'd0};
  end
endmodule
