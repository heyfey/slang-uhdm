package p;
  typedef struct packed { logic known; logic [6:0] bytes; } meta_t;
  function automatic logic [6:0] nbytes(input logic [7:0] c);
    logic [6:0] b;
    case (c)
      8'h22: b = 7'd15;
      default: b = 7'd0;
    endcase
    return b;
  endfunction
  function automatic meta_t mk(input logic [7:0] c);
    meta_t m;
    begin
      m.known = (c == 8'h22) | (c == 8'h28);
      m.bytes = nbytes(c);
      return m;
    end
  endfunction
endpackage
module dut (input logic [7:0] c, output p::meta_t m_assign, output logic [7:0] m_flat);
  assign m_assign = p::mk(c);
  always_comb m_flat = p::mk(c);
endmodule
