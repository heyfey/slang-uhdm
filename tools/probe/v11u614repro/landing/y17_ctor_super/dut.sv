class B;
  extern function new(string name = "b");
endclass
function B::new(string name); endfunction
class R extends B;
  function new(string name = "r"); super.new(name); endfunction
endclass
