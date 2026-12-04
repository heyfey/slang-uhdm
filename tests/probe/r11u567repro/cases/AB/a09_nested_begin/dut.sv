module chk (input logic clk, input logic x);
  p_x: assert property (@(posedge clk) x) else begin
    begin : inner
      $error("p_x failed");
    end
  end
endmodule
module top (input logic clk, input logic x);
  mid u_m (.clk(clk), .x(x));
endmodule
module mid (input logic clk, input logic x);
  chk u_c (.clk(clk), .x(x));
endmodule
