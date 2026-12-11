module top;
  int r;
  initial begin
    r = 0;
    case (type(4'sd3))
      type(logic [11:0]): ;
      default: $stop;
    endcase
  end
endmodule
