module top(input logic [1:0] sel, output int o, output int p);
  typedef int a_t [3];
  typedef a_t b_t;
  typedef b_t c_t;
  always_comb begin : blk
    b_t x;
    x[0] = 1; x[1] = 2; x[2] = 3;
    o = x[sel];
  end
  task automatic t(input logic [1:0] s, output int r);
    c_t y;
    y[0] = 4; y[1] = 5; y[2] = 6;
    r = y[s];
  endtask
  always_comb t(sel, p);
endmodule
