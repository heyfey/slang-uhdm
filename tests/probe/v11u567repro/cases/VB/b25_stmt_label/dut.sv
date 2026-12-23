module chk (input logic clk, input logic x);
  p_x: assert property (@(posedge clk) x) else e_lbl: begin
    $error("p_x failed");
  end
  c_x: cover property (@(posedge clk) x) f_lbl: fork
    $display("c");
  join
endmodule
module top (input logic clk, input logic x);
  chk u_c (.clk(clk), .x(x));
endmodule
