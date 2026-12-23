localparam D = 6;
module dut;
  if (1) begin : g
    for (genvar i = 0; i < 2; i++) begin : h
      logic [D-1:0] t;
    end
  end
endmodule
