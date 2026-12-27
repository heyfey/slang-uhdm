module top(input a, output o);
  function f;
    input i;
    reg this;
    begin this = i; f = this; end
  endfunction
  assign o = f(a);
endmodule
