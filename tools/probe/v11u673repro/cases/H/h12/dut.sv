package p;
  typedef logic [3:0] pt_t;
endpackage
module top;
  typedef logic [3:0] n_t;
  for (genvar i = 0; i < 2; i++) begin : o
    typedef logic [3:0] o_t;
    if (1) begin : g
    initial begin
      case (type(o_t))
        type(logic [11:0]): ;
        default: $stop;
      endcase
    end
  end
  end
endmodule
