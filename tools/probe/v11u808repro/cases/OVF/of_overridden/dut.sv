module sub #(parameter a = 2'b10)(output int o);
  localparam p = a + 2'b01;
  assign o = p;
endmodule
module top(output int o);
  sub #(.a(2'b11)) u(o);
endmodule
