module top;
  int r;
  initial begin
    typedef int q_t[$];
    q_t q;
    foreach (q[i]) r += q[i];
  end
endmodule
