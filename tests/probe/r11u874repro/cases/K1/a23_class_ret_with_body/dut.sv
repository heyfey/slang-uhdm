// K1: an extern function prototype returning its own class, WITH its out-of-block body (the base)
class c;
  extern function c f();
endclass
function c c::f();
endfunction
