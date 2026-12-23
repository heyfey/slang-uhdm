package p;
  typedef logic [3:0] pt_t;
endpackage
module top;
  import p::*;
  typedef logic [3:0] n_t;
  for (genvar i = 0; i < 3; i++) begin : g
    initial begin
      case (type(p::pt_t))
        type(logic [11:0]): ;
        default: $stop;
      endcase
    end
  end
endmodule
