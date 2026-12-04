module chk (input logic clk, input logic x);
  d0: assert #0 (x) else $error("d0");
  df: assert final (x) else $error("df");
  always_comb begin
    im: assert (x) else begin
      $error("im");
    end
  end
  initial begin : ib
    assert (x) begin : okb
      $display("ok");
    end
  end
  p_x: assert property (@(posedge clk) x) else begin
    $error("p_x failed");
  end
endmodule
module top (input logic clk, input logic x);
  chk u_c (.clk(clk), .x(x));
endmodule
