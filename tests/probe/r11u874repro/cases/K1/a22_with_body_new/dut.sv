// K1: an extern constructor prototype WITH its out-of-block body (the base)
class c;
  extern function new(string name, int count = 2);
endclass
function c::new(string name, int count = 2);
endfunction
