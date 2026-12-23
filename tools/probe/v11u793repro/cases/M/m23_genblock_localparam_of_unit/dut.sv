localparam D = 6;
module dut;
  if (1) begin : g
    localparam E = D;
    logic [E-1:0] r;
  end
endmodule
