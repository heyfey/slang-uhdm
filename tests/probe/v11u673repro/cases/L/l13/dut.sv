module top;
  int r;
  logic [3:0] a;
  initial begin
    r = 0;
    case (type(a[1]))
      type(logic [11:0]): ;
      default: $stop;
    endcase
  end
endmodule
