module dut_top(output [3:0] ad, input [3:0] d, input [3:0] bd);
  localparam N = 4;
  and sw [1:0] (ad[1:0], d[N-1:N-2], bd[1:0]);
endmodule
