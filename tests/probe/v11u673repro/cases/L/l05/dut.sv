module top;
  int r;
  initial begin
    r = 0;
    case (type(4'b10x0))
      type(logic [11:0]): ;
      default: $stop;
    endcase
  end
endmodule
