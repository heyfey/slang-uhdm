package pk;
  localparam F = 5;
endpackage
module dut;
  if (1) begin : g
    logic [3:0] r [pk::F];
  end
endmodule
