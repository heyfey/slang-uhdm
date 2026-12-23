typedef logic [5:0] q_t;
module child #(parameter type T = q_t [1:0]) ();
  T s;
endmodule
module top;
  child c ();
endmodule
