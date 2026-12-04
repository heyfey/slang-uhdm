interface bus_if (input logic clk);
  logic x;
  p_x: assert property (@(posedge clk) x) else begin
    $error("p_x failed");
  end
endinterface
module top (input logic clk);
  bus_if u_a (.clk(clk));
  bus_if u_b (.clk(clk));
endmodule
