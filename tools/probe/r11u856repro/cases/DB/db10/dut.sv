module top;
  reg c;
  integer i;
  initial begin : b
    case (c) 1: disable b; endcase
  end
endmodule
