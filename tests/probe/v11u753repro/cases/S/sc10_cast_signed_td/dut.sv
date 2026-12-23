module top;
  int r;
  initial begin
    typedef int signed i_t;
    r = i_t'(4'hF);
  end
endmodule
