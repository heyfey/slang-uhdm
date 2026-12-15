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
      if (s == "x") begin end
      else if (m2(s, {s, $sformatf("[%0d]", k)})) begin end
    endfunction
  endclass
endpackage
module top; endmodule
