package p;
  parameter type T = logic [3:0];
  typedef T [1:0] arr_t;
endpackage
module top(input p::arr_t d, output p::arr_t q);
  assign q = d;
endmodule
