module top;
  int r;
  initial begin
    typedef int q_t[$];
    begin
      q_t q;
      q.push_back(1);
      r = q.size();
    end
  end
endmodule
