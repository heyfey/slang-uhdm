module top;
  reg c;
  integer i;
  initial begin : b
    case (c) default: disable b; endcase
  end
endmodule
