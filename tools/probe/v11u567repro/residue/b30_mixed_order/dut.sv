module chk (input logic clk, input logic x);
  p_x: assert property (@(posedge clk) x) begin
    $display("p");
  end else begin : fail
    $error("p_x failed");
  end
endmodule
module mid (input logic clk, input logic x);
  chk u_c (.clk(clk), .x(x));
endmodule
module top (input logic clk, input logic [3:0] x);
  for (genvar i = 0; i < 2; i++) begin : g
    chk u_g (.clk(clk), .x(x[i]));
  end
  mid u_arr [1:0] (.clk(clk), .x(x[3:2]));
  chk u_last (.clk(clk), .x(x[0]));
  mid u_tail (.clk(clk), .x(x[1]));
endmodule
