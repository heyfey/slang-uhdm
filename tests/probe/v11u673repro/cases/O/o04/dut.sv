package p;
  typedef logic [3:0] pt_t;
endpackage
module top;
  typedef logic [3:0] n_t;
  typedef n_t m_t;
  int i;
  initial begin
    case (type(m_t))
      type(logic [11:0]): ;
      default: $stop;
    endcase
  end
endmodule
