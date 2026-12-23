module sub #(parameter a = 2'b11)(output int o);
  localparam p = (a + 2'b01) === 3'b100;
  assign o = p;
endmodule
module top(output int o1, o2);
  sub #(.a(2'b10)) u1(o1);
  sub u2(o2);
endmodule
