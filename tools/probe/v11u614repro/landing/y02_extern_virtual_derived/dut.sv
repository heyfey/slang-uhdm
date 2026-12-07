class base; endclass
class B;
  extern virtual function void g(base b = null);
endclass
function void B::g(base b); endfunction
class R extends B;
  function void g(base b = null); endfunction
endclass
