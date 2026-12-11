package p;
  typedef logic [3:0] pt_t;
endpackage
module top;
  typedef logic [3:0] n_t;
  if (1) begin : g
    initial begin
      case (type(n_t [1:0]))
        type(logic [11:0]): ;
        default: $stop;
      endcase
    end
  end
endmodule
