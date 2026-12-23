package p;
  parameter int PP = 3;
  function bit m(string a); return 1; endfunction
  function bit m2(string a, string b); return 1; endfunction
  function bit mi(int a); return 1; endfunction
  function int fi(int a); return a; endfunction
  class c;
    string ps;
    int pk;
    function void f(string s);
      int k;
      for (int i = 0; i < 2; i++) if ({s, s} == "") begin end
    endfunction
  endclass
endpackage
module top; endmodule
