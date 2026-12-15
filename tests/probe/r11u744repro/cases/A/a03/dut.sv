package p;
  function bit m(string a, string b); return 1; endfunction
  class c;
    function void f(string s);
      int k;
      if (s == "") begin end
      else if (m(s, $sformatf("[%0d]", k))) begin end
    endfunction
  endclass
endpackage
module top; endmodule
