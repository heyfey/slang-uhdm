package p;
  function bit m(string a, string b); return 1; endfunction
  function void f(string s);
    int k;
    if (s == "") begin end
    else if (m(s, {s, $sformatf("[%0d]", k)})) begin end
  endfunction
endpackage
module top; endmodule
