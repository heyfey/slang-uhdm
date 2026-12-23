module dut(output int y);
  localparam logic [3:0][7:0] PA [2] = '{32'h1, 32'h2};
  assign y = $bits(PA[1]);
endmodule
