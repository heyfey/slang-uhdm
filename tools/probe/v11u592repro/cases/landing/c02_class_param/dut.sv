package pk;
  class C #(parameter real R = 5);
    real x = R;
  endclass
endpackage
module top;
  pk::C #(7) c;
endmodule
