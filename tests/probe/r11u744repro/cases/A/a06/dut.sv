package p;
  class c;
    function void f(string s);
      int k;
      if (s == "") begin end
      else if ($sformatf("[%0d]", k) == s) begin end
    endfunction
  endclass
endpackage
module top; endmodule
