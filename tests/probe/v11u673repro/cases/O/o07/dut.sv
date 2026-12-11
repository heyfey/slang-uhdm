package p;
  typedef logic [3:0] pt_t;
endpackage
module top;
  typedef struct packed {logic a; logic b;} s_t;
  int i;
  initial begin
    case (type(s_t))
      type(logic [11:0]): ;
      default: $stop;
    endcase
  end
endmodule
