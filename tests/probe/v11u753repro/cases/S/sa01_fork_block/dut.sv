module top;
  int r;
  initial begin
    fork
      begin
        typedef int q_t[$];
        q_t q;
        q.push_back(1);
        r = q.size();
      end
    join
  end
endmodule
