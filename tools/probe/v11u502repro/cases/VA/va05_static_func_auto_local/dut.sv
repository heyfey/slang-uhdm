// v11u502 VA: `function static` non-ANSI, locals written automatic and plain.
module top(input [3:0] a, output [3:0] y);
  function static [3:0] f;
    input [3:0] x;
    automatic logic [3:0] ar [2];
    logic [3:0] pl [2];
    automatic int sc;
    begin
      ar[0] = x; pl[1] = ~x; sc = 1;
      f = ar[0] ^ pl[1];
    end
  endfunction
  assign y = f(a);
endmodule
