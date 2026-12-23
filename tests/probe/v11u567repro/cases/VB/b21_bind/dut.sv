module chk (input logic clk, input logic x);
  p_x: assert property (@(posedge clk) x) else begin
    $error("p_x failed");
  end
endmodule
module dut (input logic clk, input logic x);
endmodule
module top (input logic clk, input logic x);
  dut u_dut (.clk(clk), .x(x));
endmodule
bind dut chk u_chk (.clk(clk), .x(x));
