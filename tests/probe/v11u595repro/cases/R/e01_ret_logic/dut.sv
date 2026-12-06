interface class hc;
  typedef logic [3:0] n_t;
endclass
class User;
  function hc::n_t pick(); return 4'h1; endfunction
endclass
module top;
endmodule
