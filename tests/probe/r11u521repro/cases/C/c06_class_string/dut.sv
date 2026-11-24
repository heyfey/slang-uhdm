package p;
  function string f(string s, byte sep = ".");
    int n;
    n = 0;
    case (sep)
      "[": n = 1;
      default: n = 2;
    endcase
    return s;
  endfunction
  class c;
    function string m(string id, byte sep = ".");
      return f(id, sep);
    endfunction
  endclass
endpackage
module dut(output int y);
  assign y = 1;
endmodule
