module chk (input logic clk, input logic x);
  if (1) begin : g
    p_x: assert property (@(posedge clk) x) else begin
      $error("p_x failed");
    end
  end
endmodule
module top (input logic clk, input logic x);
  chk u_c (.clk(clk), .x(x));
endmodule
