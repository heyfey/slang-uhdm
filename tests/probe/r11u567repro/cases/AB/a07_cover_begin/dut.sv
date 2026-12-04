module chk (input logic clk, input logic x);
  c_x: cover property (@(posedge clk) x) begin
    $display("hit");
  end
endmodule
module top (input logic clk, input logic x);
  chk u_c (.clk(clk), .x(x));
endmodule
