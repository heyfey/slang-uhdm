module chk (input logic clk, input logic x);
  p_x: assert property (@(posedge clk) x) else begin
    $error("p_x failed");
  end
endmodule
module top (input logic clk, input logic [2:0] x);
  for (genvar i = 0; i < 3; i++) begin : g
    chk u_c (.clk(clk), .x(x[i]));
  end
endmodule
