module mid #(parameter int unsigned W = 9) (input logic [W:0] d, output wire wr);
  and g (wr, d[0], d[1]);
endmodule
module dut (input logic [9:0] d, output wire wr);
  mid u_mid (.*);
endmodule
