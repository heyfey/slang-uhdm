module top;
  int r;
  typedef int q_t[$];
  initial begin
    q_t q;
    foreach (q[i]) r += q[i];
  end
endmodule
