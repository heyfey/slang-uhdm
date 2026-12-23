package q;
  parameter int W = 4;
  typedef logic [7:0] byte8;
  typedef logic signed [5:0] s6;
  typedef logic one;
  typedef logic [1:0][3:0] pa2;
  typedef byte8 b8alias;
  typedef logic [W-1:0] wv;
endpackage
module top (input q::byte8 [2:0] i1, output q::byte8 [2:0] o1);
  function automatic q::byte8 [2:0] f(input q::byte8 [2:0] a);
    return a;
  endfunction
  assign o1 = f(i1);
endmodule
