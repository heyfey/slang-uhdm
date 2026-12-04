module chk (input logic clk, input logic x);
  always @(posedge clk) begin
    p_x: assert property (x) else begin
      $error("p_x failed");
    end
  end
endmodule
module top (input logic clk, input logic x);
  chk u_c (.clk(clk), .x(x));
endmodule
