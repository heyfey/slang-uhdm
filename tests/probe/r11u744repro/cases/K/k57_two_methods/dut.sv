package p;
  class c;
    function void f(string s);
      if ({s, s} == "") begin end
    endfunction
    function void g(string s);
      if (s == "") begin end
      else if ({s, s} == "") begin end
    endfunction
  endclass
  class d extends c;
    function void h(string s);
      if ({s} == "") begin end
    endfunction
  endclass
endpackage
module top; endmodule
