package p;
  typedef logic [3:0] pt_t;
endpackage
module top;
  class C; endclass
  int i;
  initial begin
    case (type(C))
      type(logic [11:0]): ;
      default: $stop;
    endcase
  end
endmodule
