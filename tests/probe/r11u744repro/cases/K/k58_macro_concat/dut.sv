`define CHK(ARG) \
  begin \
    int index__; \
    if (s == "x") begin end \
    else if (m2(s, {s, $sformatf("[%0d]", index__)})) begin \
      if (index__ + 1 > ARG) begin end \
    end \
  end
package p;
  function bit m2(string a, string b); return 1; endfunction
  class c;
    int q;
    function void f(string s);
      `CHK(q)
    endfunction
  endclass
endpackage
module top; endmodule
