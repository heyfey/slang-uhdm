module top;
  int r;
  initial begin
    typedef int q_t[2][3];
    q_t q;
    foreach (q[i, j]) r += q[i][j];
  end
endmodule
