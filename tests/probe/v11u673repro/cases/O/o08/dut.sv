package p;
  typedef logic [3:0] pt_t;
endpackage
module top;
  typedef union packed {logic [1:0] a; logic [1:0] b;} u_t;
  int i;
  initial begin
    case (type(u_t))
      type(logic [11:0]): ;
      default: $stop;
    endcase
  end
endmodule
