package pk;
  typedef bit [3:0] nib_t;
  class c;
    parameter nib_t X = 4'h3;
  endclass
endpackage
module top;
  pk::c h; initial h = new;
endmodule
