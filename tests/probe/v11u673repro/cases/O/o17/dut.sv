package p;
  typedef logic [3:0] pt_t;
endpackage
module top;
  int i;
  initial begin
    case (type(logic [3:0][1:0]))
      type(logic [11:0]): ;
      default: $stop;
    endcase
  end
endmodule
