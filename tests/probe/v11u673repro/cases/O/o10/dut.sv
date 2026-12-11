package p;
  typedef logic [3:0] pt_t;
endpackage
module top;
  typedef p::pt_t lt_t;
  int i;
  initial begin
    case (type(lt_t))
      type(logic [11:0]): ;
      default: $stop;
    endcase
  end
endmodule
