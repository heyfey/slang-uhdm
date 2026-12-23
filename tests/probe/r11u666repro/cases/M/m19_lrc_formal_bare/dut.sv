package p;
  typedef struct packed { logic [3:0] known; logic [3:0] bytes; } meta_t;
  function automatic meta_t mk(input logic [3:0] c, input logic [3:0] d);
    meta_t m;
    begin
      m.known = c;
      m.bytes = d;
      return m;
    end
  endfunction
endpackage
module dut (input logic [3:0] c, d, output p::meta_t m_assign);
  assign m_assign = p::mk(c, d);
endmodule
