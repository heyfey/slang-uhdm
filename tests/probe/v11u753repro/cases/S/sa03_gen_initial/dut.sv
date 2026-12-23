module top;
  for (genvar i = 0; i < 3; i++) begin : g
    int r;
    initial begin
      typedef int q_t[$];
      q_t q;
      q.push_back(i);
      r = q.size();
    end
  end
endmodule
