module dut(input logic a, output logic [63:0] c);
  if (1) begin : g
    assign c = {1, 2};
  end
endmodule
