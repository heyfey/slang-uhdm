module top();
  parameter p = 1'b0;
  case (p == 12.12)
    1'b1: begin : g
      wire w;
    end
    default: begin : h
      wire v;
    end
  endcase
endmodule
