localparam D = 6;
module dut;
  for (genvar i = 0; i < 3; i++) begin : g
    logic [D-1:0] r;
    logic s [D];
  end
endmodule
