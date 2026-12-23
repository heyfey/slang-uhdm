package pa;
  typedef enum logic [1:0] {LO, MID, HI} lvl_e;
endpackage
class k;
  function int fc(input pa::lvl_e l = pa::HI); return int'(l); endfunction
endclass
