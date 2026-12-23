module chk (input logic clk, input logic x, input logic y);
  a_x: assume property (@(posedge clk) x) else begin
    $error("a_x");
  end
  c_s: cover sequence (@(posedge clk) x ##1 y) begin
    $display("seq");
  end
  c_p: cover property (@(posedge clk) y) begin : cp
    $display("cov");
  end
endmodule
module top (input logic clk, input logic x, input logic y);
  chk u_c (.clk(clk), .x(x), .y(y));
endmodule
