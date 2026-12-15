package p;
  function bit m(string a); return 1; endfunction
  function bit m2(string a, string b); return 1; endfunction
  function bit mi(int a); return 1; endfunction
  class c;
    function void f(string s);
      int k;
      if (m(s) && ({s, s} == "")) begin end
    endfunction
  endclass
endpackage
module top; endmodule
