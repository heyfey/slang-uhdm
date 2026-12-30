module top(input logic clk, input logic [3:0] a);
  logic [3:0] r;
  always @(posedge clk) begin : outer
    logic [3:0] t;
    t = a;
    begin : inner
      r = t + $undefined_fn(a);
    end
    fork : fk
      $undefined_task(r);
      r = a;
    join
  end
  initial begin : init_blk
    $undefined_task(1.5, 2ns);
    disable init_blk;
  end
endmodule
