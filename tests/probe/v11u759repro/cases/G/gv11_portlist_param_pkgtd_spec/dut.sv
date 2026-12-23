package pk;
  typedef bit [3:0] nib_t;
  class c #(parameter nib_t P = 4'd2);
    int n;
  endclass
endpackage
module top;
  pk::c #(4'd5) h; initial h = new;
endmodule
