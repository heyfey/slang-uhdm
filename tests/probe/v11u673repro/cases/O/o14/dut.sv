package p;
  typedef logic [3:0] pt_t;
endpackage
module top;
  typedef int da_t[];
  int i;
  initial begin
    case (type(da_t))
      type(logic [11:0]): ;
      default: $stop;
    endcase
  end
endmodule
