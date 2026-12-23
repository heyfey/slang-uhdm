module top(input logic clk, input logic c, input int a, output int o);
  task automatic run(input logic c, input int a, output int r);
    r = 0;
    if (c) begin
      forever begin
        int n;
        n = a;
        r = r + n;
        if (r > 10) break;
      end
    end
  endtask
  always @(posedge clk) run(c, a, o);
endmodule
