package p;
  class ph;
    typedef bit edges_t[ph];
    function void add(ref edges_t e);
      foreach (e[pred]) begin
        e[pred] = 0;
      end
    endfunction
  endclass
endpackage
module top; endmodule
