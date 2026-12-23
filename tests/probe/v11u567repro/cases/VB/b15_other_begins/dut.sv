module chk (input logic clk, input logic x);
  logic r;
  function automatic logic f(input logic a);
    begin
      return ~a;
    end
  endfunction
  always @(posedge clk) begin : blk
    r <= f(x);
  end
  initial begin
    r = 0;
  end
  if (1) begin : g
    always @(posedge clk) begin
      r <= x;
    end
  end
  p_x: assert property (@(posedge clk) x) else begin
    $error("p_x failed");
  end
endmodule
module top (input logic clk, input logic x);
  chk u_c (.clk(clk), .x(x));
endmodule
