package pk;
  class c #(int W = 2);
    typedef bit [W-1:0] w_t;
    localparam w_t X = 1;
  endclass
endpackage
module top;
  pk::c #(2) a; pk::c #(4) b; initial begin a = new; b = new; end
endmodule
