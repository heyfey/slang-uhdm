module top;
  int r;
  initial begin
    typedef int q_t[$];
    q_t q;
    q.push_back(1);
    foreach (q[i]) r += q[i];
  end
endmodule
