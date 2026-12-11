package p;
  typedef logic [3:0] pt_t;
endpackage
module top;
  class C; endclass
  typedef C c_t;
  int i;
  initial begin
    case (type(c_t))
      type(logic [11:0]): ;
      default: $stop;
    endcase
  end
endmodule
