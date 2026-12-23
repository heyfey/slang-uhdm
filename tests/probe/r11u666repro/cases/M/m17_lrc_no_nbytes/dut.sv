package p;
  typedef struct packed { logic known; logic [6:0] bytes; } meta_t;
  function automatic meta_t mk(input logic [7:0] c);
    meta_t m;
    begin
      m.known = (c == 8'h22) | (c == 8'h28);
      m.bytes = c[6:0];
      return m;
    end
  endfunction
endpackage
module dut (input logic [7:0] c, output p::meta_t m_assign);
  assign m_assign = p::mk(c);
endmodule
