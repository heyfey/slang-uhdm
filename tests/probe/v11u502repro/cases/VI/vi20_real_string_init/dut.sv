// v11u502 VI: real, string and packed initialised locals in a paren-less function.
module top;
  function int f;
    real r = 1.5;
    string s = "abc";
    logic [7:0] p = 8'hA5;
    begin
      f = int'(r) + s.len() + p;
    end
  endfunction
  int r;
  initial r = f();
endmodule
