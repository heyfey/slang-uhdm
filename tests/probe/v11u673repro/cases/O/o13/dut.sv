package p;
  typedef logic [3:0] pt_t;
endpackage
module top;
  typedef struct {int a;} us_t;
  int i;
  initial begin
    case (type(us_t))
      type(logic [11:0]): ;
      default: $stop;
    endcase
  end
endmodule
