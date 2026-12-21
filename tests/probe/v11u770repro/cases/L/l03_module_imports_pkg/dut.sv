package p;
  function automatic void f();
    int arr[4];
    foreach (arr[c]) arr[c] = 0;
  endfunction
endpackage
module adder(input [8:0] c);
  import p::*;
endmodule
module top;
  logic [8:0] w;
  adder d(.c(w));
  initial p::f();
endmodule
