package p;
  function bit m2(string a, string b); return 1; endfunction
  class c;
    function void f(string s);
      int k;
      if (m2(s, {s, s})) begin end
      if ({k, k} == 2) begin end
    endfunction
  endclass
endpackage
module top; import p::*; c o = new; initial o.f("a"); endmodule
