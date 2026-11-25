module top #(parameter int R = 3) (input bit a, output bit o);
  bit m [R:0];
  assign m[0] = a;
  assign o = m[0];
endmodule
