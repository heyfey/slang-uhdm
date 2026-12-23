localparam D = 6;
module dut;
  if (0) begin : g
    logic a;
  end else begin : e
    logic [D-1:0] r;
  end
endmodule
