module top;
  int r;
  initial begin
    typedef int q_t[$];
    q_t q;
    begin
      foreach (q[i]) r += q[i];
    end
  end
endmodule
