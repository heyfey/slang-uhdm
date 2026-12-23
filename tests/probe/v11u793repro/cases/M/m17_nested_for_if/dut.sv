localparam D = 6;
module dut;
  for (genvar i = 0; i < 2; i++) begin : g
    if (i == 1) begin : h
      logic [D-1:0] r;
    end
  end
endmodule
