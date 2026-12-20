module top;
  int r;
  initial begin
    typedef bit signed [3:0] q_t[$];
    q_t q;
    q.push_back(-1);
    r = q[0];
  end
endmodule
