package pk;
  class c;
    typedef int i_t;
    localparam i_t X = 3;
  endclass
endpackage
module top;
  pk::c h; initial h = new;
endmodule
