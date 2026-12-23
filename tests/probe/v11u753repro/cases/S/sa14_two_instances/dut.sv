module m;
  int r;
  initial begin
    typedef int q_t[$];
    q_t q;
    q.push_back(1);
    r = q.size();
  end
endmodule
module top;
  m u0();
  m u1();
endmodule
