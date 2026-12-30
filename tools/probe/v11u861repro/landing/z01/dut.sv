module top(input logic clk, input logic [3:0] a, output logic [3:0] y);
  logic [3:0] r;
  initial begin
    $my_task(a, "s", 2.5, r[1:0]);
    if ($my_fn(a) > 2) r = 4'd1;
  end
  always_ff @(posedge clk) begin
    r <= $other_fn(a, 3ns) + 4'd1;
    $my_task;
  end
  function automatic logic [3:0] f(input logic [3:0] x);
    return x + $my_fn(x);
  endfunction
  assign y = f(a);
endmodule
