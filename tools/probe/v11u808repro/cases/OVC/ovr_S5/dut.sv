module sub #(parameter a = 2'b10)(output int o);
  localparam p = 1'b1 ? (a + 2'b01) : 2'b00;
  assign o = p;
endmodule
module top(output int o1, o2);
  sub #(.a(2'b11)) u1(o1);
  sub u2(o2);
endmodule
