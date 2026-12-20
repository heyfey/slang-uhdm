module top;
  bit [7:0] x;
  int y;
  initial begin
    typedef bit signed [3:0] i_t;
    y = i_t'(x);
  end
endmodule
