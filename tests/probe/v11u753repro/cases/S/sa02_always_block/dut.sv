module top;
  logic clk;
  int r;
  always @(posedge clk) begin
    typedef int q_t[$];
    q_t q;
    q.push_back(1);
    r = q.size();
  end
endmodule
