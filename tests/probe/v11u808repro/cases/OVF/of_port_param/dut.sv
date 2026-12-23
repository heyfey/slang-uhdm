module top #(parameter a = 2'b11, parameter p = a + 2'b01)(output int o);
  assign o = p;
endmodule
