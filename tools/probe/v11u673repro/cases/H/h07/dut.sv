package p;
  typedef logic [3:0] pt_t;
endpackage
module top;
  typedef logic [3:0] n_t;
  if (1) begin : g
    typedef logic [3:0] m_t;
    initial begin
      case (type(m_t))
        type(logic [11:0]): ;
        default: $stop;
      endcase
    end
  end
endmodule
