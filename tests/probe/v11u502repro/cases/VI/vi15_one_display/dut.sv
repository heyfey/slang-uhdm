// v11u502 VI: a void paren-less function whose single statement is a system task.
module top;
  function void f;
    string s = "hi";
    $display("%s", s);
  endfunction
  initial f();
endmodule
