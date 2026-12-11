package p;
  typedef logic [3:0] pt_t;
endpackage
module top;
  typedef bit signed [7:0] sb_t;
  int i;
  initial begin
    case (type(sb_t))
      type(logic [11:0]): ;
      default: $stop;
    endcase
  end
endmodule
