localparam MAP = {16};
module GOOD(); endmodule
module BAD(); endmodule
module top();
  parameter D = MAP;
  case (D)
    16: begin : c1
      GOOD good();
    end
    default: begin : c2
      BAD bad();
    end
  endcase
endmodule
