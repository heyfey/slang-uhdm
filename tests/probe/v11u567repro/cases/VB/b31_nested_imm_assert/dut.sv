module chk (input logic clk, input logic x, input logic y);
  p_x: assert property (@(posedge clk) x) else begin : act
    i_y: assert (y) else begin : inner
      $error("y");
    end
  end
endmodule
module top (input logic clk, input logic x, input logic y);
  chk u_c (.clk(clk), .x(x), .y(y));
endmodule
