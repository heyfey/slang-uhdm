module chk (input logic clk, input logic x);
  logic [3:0] s;
  p_x: assert property (@(posedge clk) x) else begin : act
    int k;
    k = s[1];
    for (int i = 0; i < 2; i++) begin : lp
      $error("p_x %0d %0d %b", k, i, s);
    end
    if (s[0]) begin
      $display("s0");
    end
  end
endmodule
module top (input logic clk, input logic x);
  chk u_c (.clk(clk), .x(x));
endmodule
