module ae (input [3:0] i, output [3:0] o, input [7:0] r);
  assign o = i ^ r[3:0];
endmodule
module dut_top;
  wire [3:0] k0, k1, i, o;
  wire [7:0] k2, r;
  for (genvar j = 0; j < 3; j++) begin : gf
    ae a1 (.i((* keep *) k0), .o(k1), .r(k2));
  end
endmodule
