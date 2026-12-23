module top;
  int r;
  initial begin
    typedef int q_t[$];
    q_t a = {1, 2};
    r = a.size();
  end
endmodule
