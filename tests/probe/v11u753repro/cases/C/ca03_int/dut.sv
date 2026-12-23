module top;
  bit [7:0] x;
  int y;
  initial begin
    typedef int i_t;
    y = i_t'(x);
  end
endmodule
