// v11u550 F/fa06_pkg_func
package pk;
  function automatic integer bar(integer a);
    return a + 2;
  endfunction
endpackage
module gate(w);
  output integer w = pk::bar(4);
endmodule
