package p;
  typedef logic [3:0] pt_t;
endpackage
module top;
  typedef logic [3:0] n_t;
  for (genvar i = 0; i < 3; i++) begin : g
    import p::*;
    initial begin
      case (type(pt_t))
        type(logic [11:0]): ;
        default: $stop;
      endcase
    end
  end
endmodule
