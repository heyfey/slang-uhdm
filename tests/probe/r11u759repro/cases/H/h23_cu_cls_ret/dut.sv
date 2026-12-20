class c;
  typedef bit [1:0] m_t;
  function m_t f(); return 2'b01; endfunction
endclass
module top;
  c h; initial h = new;
endmodule
