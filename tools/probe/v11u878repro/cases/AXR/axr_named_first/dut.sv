module dut_top;
  wire [3:0] k0, k1, i, o;
  wire [7:0] k2, r;
  ax a1 [1:0] (.i((* keep *) k0), .o(k1), .r(k2));
endmodule
