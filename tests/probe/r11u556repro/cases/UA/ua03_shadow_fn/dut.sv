// the only reference is shadowed by a function local
string label = "S";
module top;
  function automatic string f();
    string label;
    label = "q";
    return label;
  endfunction
  initial $display("%s", f());
endmodule
