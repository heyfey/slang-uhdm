// K2: a method returns a package-scoped class type
package p;
  class d;
  endclass
endpackage
class c;
  function p::d f();
  endfunction
endclass
