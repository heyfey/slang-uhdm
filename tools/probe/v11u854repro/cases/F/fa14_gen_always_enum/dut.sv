module top(input logic clk);
  int x;
  for (genvar k = 0; k < 2; k = k + 1) begin : g
    always @(posedge clk) begin
      typedef enum {S0, S1} st_t;
      st_t ii;
      ii = st_t'(x);
    end
  end
endmodule
