typedef enum int {RED = 5} u_t;
package pk;
  typedef enum int {RED = 1, GREEN = 2} c_t;
endpackage
module top(output int a, output int x);
  assign a = RED;
  initial begin : blk
    import pk::*;
    x = GREEN;
  end
endmodule
