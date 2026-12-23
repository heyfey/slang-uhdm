module top #(parameter type T = logic [3:0]) (output int o);
  localparam int P = $bits(T) -> 1;
  assign o = P;
endmodule
