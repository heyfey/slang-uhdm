module chk (input logic clk, input logic x, input logic y);
  property p_xy; @(posedge clk) x |-> y; endproperty
  p_x: assert property (p_xy) else begin : act
    $error("p_x failed %b %b", x, y);
  end
endmodule
module top (input logic clk, input logic x, input logic y);
  chk u_a (.clk(clk), .x(x), .y(y));
  chk u_b (.clk(clk), .x(y), .y(x));
endmodule
