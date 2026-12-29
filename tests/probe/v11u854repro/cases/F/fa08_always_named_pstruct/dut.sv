module top(input logic clk);
  int x;
  always @(posedge clk) begin : blk
    typedef struct packed {int a, b;} st_t;
    st_t ii;
    ii.b = x;
  end
endmodule
