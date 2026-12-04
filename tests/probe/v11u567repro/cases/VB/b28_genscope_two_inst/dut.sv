module chk (input logic clk, input logic x);
  if (1) begin : g
    p_x: assert property (@(posedge clk) x) else begin : act
      $error("p_x failed");
    end
  end
endmodule
module top (input logic clk, input logic x, input logic y);
  chk u_c (.clk(clk), .x(x));
  chk u_d (.clk(clk), .x(y));
endmodule
