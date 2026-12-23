module top;
  int r;
  initial begin
    typedef int q_t[$];
    q_t a, b;
    a.push_back(1);
    b = a;
    r = b.size();
  end
endmodule
