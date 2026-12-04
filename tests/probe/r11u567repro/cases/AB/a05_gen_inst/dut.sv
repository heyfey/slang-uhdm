module chk (input logic clk, input logic x);
  p_x: assert property (@(posedge clk) x) else begin
    $error("p_x failed");
  end
endmodule
module top #(parameter bit EN = 1) (input logic clk, input logic x);
  if (EN) begin : g_on
    chk u_c (.clk(clk), .x(x));
  end
endmodule
