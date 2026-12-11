package p;
  typedef logic [3:0] pt_t;
endpackage
module top;
  typedef int a3_t[3];
  int i;
  initial begin
    case (type(a3_t))
      type(logic [11:0]): ;
      default: $stop;
    endcase
  end
endmodule
