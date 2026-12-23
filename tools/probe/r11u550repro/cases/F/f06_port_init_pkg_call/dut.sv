// r11u550 F/f06: a port initialized by a PACKAGE function call.
package p;
  function automatic integer bar(integer a);
    return a * 3;
  endfunction
endpackage
module gate(w);
  output integer w = p::bar(4);
endmodule
