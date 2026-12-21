package p;
  function automatic void f();
    int arr[4][2];
    foreach (arr[c, d]) arr[c][d] = c + d;
  endfunction
endpackage
import p::*;
module adder(input [8:0] c, input [8:0] d);
endmodule
module top;
  logic [8:0] w;
  adder u(.c(w), .d(w));
endmodule
