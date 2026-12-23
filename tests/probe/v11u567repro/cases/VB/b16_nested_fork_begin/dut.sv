module chk (input logic clk, input logic x);
  p_x: assert property (@(posedge clk) x) begin : pass_b
    fork : f1
      begin : b1
        $display("a");
      end
      begin
        $display("b");
      end
    join_none
  end else fork
    begin : e1
      $error("e");
    end
  join_any
endmodule
module top (input logic clk, input logic x);
  chk u_c (.clk(clk), .x(x));
  chk u_d (.clk(clk), .x(x));
endmodule
