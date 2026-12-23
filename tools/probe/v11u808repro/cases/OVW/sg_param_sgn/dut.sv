module top #(parameter a = 2'sb11)(output int o);
  localparam p = a + 2'b01;
  assign o = p;
endmodule
