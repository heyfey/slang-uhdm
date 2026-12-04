module chk (input logic clk, input logic x);
  p_x: assert property (@(posedge clk) x) else begin
    $error("p_x failed");
  end
endmodule
module zz_top (input logic clk, input logic x); chk u_z (.clk(clk), .x(x)); endmodule
module aa_top (input logic clk, input logic x); chk u_a (.clk(clk), .x(x)); endmodule
