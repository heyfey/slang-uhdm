package p;
  typedef logic [3:0] pt_t;
endpackage
module top;
  typedef string str_t;
  int i;
  initial begin
    case (type(str_t))
      type(logic [11:0]): ;
      default: $stop;
    endcase
  end
endmodule
