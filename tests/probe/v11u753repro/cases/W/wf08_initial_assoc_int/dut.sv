module top;
  int r;
  initial begin
    typedef byte q_t[int];
    q_t q;
    foreach (q[k]) r += k;
  end
endmodule
