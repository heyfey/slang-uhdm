interface ifc;
  class c;
    function void f(string s);
      int k;
      if ({s, s} == "") begin end
      if ({k, k} == 2) begin end
    endfunction
  endclass
endinterface
module top; ifc u(); endmodule
