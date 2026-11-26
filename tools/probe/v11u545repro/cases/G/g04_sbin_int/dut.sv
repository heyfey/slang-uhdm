module top #(parameter int P = 0) (input logic [7:0] x, output int o);
  assign o = (P != 0) ? x + 8'd1 : 4'sb1010;
endmodule
