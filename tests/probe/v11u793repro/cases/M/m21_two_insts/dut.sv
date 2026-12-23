localparam D = 6;
module sub;
  if (1) begin : g
    logic [D-1:0] r;
  end
endmodule
module dut;
  sub a();
  sub b();
endmodule
