module top #(parameter type T = int) (output int r);
  always_comb r = (type(T) == type(int)) ? 1 : (type(int) == type(integer)) ? 2 : 3;
endmodule
