package pk;
  class c;
    typedef bit b_t;
    localparam b_t X = 1'b1;
  endclass
endpackage
module top;
  pk::c h; initial h = new;
endmodule
