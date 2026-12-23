interface bus_if (input logic clk);
  logic x;
  p_x: assert property (@(posedge clk) x) else begin
    $error("p_x failed");
  end
endinterface
module m (bus_if b); endmodule
module top (input logic clk);
  bus_if u_b (.clk(clk));
  m u_m1 (.b(u_b));
  m u_m2 (.b(u_b));
endmodule
