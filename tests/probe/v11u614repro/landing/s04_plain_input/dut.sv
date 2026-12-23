package pa;
  typedef enum logic [1:0] {LO, MID, HI} lvl_e;
endpackage
module top;
  import pa::*;
  function automatic int fm(input lvl_e m = HI); return int'(m); endfunction
endmodule
