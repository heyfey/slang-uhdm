interface bus_if (input logic clk);
  logic x;
  modport mp (input x);
  p_x: assert property (@(posedge clk) x) else begin : act
    $error("p_x failed %b", x);
  end
endinterface
module m (bus_if.mp b); endmodule
module top (input logic clk);
  for (genvar i = 0; i < 2; i++) begin : g
    bus_if u_b (.clk(clk));
    m u_m (.b(u_b));
  end
endmodule
