localparam D = 6;
module dut;
  if (1) begin : g
    for (genvar i = 0; i < 2; i++) begin : h
      logic u [D];
    end
  end
endmodule
