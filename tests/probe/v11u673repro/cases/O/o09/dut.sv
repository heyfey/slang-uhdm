package p;
  typedef logic [3:0] pt_t;
endpackage
module top;
  typedef chandle ch_t;
  int i;
  initial begin
    case (type(ch_t))
      type(logic [11:0]): ;
      default: $stop;
    endcase
  end
endmodule
