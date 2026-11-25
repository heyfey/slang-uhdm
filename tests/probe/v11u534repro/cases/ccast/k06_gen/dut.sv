module dut(input logic [7:0] a, output logic [7:0] y);
  if (1) begin : g
    assign y = const'(a);
  end
endmodule
