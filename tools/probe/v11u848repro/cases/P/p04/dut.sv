// v848 grid P: a net \f#(1)  beside a parameterized class f
class f #(parameter int N = 0);
  static int v = N;
endclass
module top(input logic i, output logic o);
  wire \f#(1) ;
  assign \f#(1) = i;
  assign o = \f#(1) ;
endmodule
