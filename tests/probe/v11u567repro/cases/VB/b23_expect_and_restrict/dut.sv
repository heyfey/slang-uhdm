module chk (input logic clk, input logic x);
  r_x: restrict property (@(posedge clk) x);
  initial begin
    expect (@(posedge clk) x) else begin
      $error("expect");
    end
  end
  p_x: assert property (@(posedge clk) x) else begin
    $error("p_x failed");
  end
endmodule
module top (input logic clk, input logic x);
  chk u_c (.clk(clk), .x(x));
endmodule
