interface bus_if (input logic clk);
  logic x;
  p_x: assert property (@(posedge clk) x) else begin : act
    $error("p_x failed");
  end
endinterface
module mid (input logic clk);
  bus_if u_i (.clk(clk));
endmodule
module top (input logic clk);
  mid u_m0 (.clk(clk));
  mid u_m1 (.clk(clk));
endmodule
