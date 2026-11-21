// v11u502 VA: a non-ANSI function with typedef'd struct, packed struct and enum locals, scalar and unpacked.
module top(input [7:0] a, output [7:0] y);
  typedef struct packed { logic [3:0] hi; logic [3:0] lo; } pk_t;
  typedef enum logic [1:0] { R, G, B } col_t;
  function [7:0] f;
    input [7:0] x;
    pk_t pk;
    pk_t pka [0:1];
    col_t c;
    col_t ca [2];
    begin
      pk = x; pka[0] = pk; pka[1] = ~pk; c = G; ca[0] = c; ca[1] = B;
      f = pka[1] ^ {6'b0, ca[0]};
    end
  endfunction
  assign y = f(a);
endmodule
