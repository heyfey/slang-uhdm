package p;
  typedef logic [3:0] pt_t;
endpackage
module top;
  import p::*;
  typedef logic [3:0] n_t;
    initial begin
      case (type(pt_t))
        type(logic [11:0]): ;
        default: $stop;
      endcase
    end
endmodule
