module top;
  parameter p = 1;
  case (p > 0.5)
    1: begin : g wire w; end
    default: begin : h wire w; end
  endcase
endmodule
