typedef logic [5:0] q_t;
module child #(parameter q_t V = 6'd3, parameter type T = q_t) ();
  T s;
endmodule
module top;
  child c ();
endmodule
