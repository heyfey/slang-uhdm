module chk (input logic clk, input logic [1:0] x);
  p_x: assert property (@(posedge clk) x != 0) else begin
    case (x)
      2'b00: begin $error("zero"); end
      default: begin : dflt $error("other"); end
    endcase
  end
endmodule
module top (input logic clk, input logic [1:0] x);
  chk u_c (.clk(clk), .x(x));
endmodule
