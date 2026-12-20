package p;
  class ph;
    typedef bit edges_t[ph];
    extern function void add(ref edges_t e);
  endclass
  function void ph::add(ref edges_t e);
    foreach (e[pred]) begin
      e[pred] = 0;
    end
  endfunction
endpackage
module top; endmodule
