// r11u495 grid SV, cell sv05: the TASK/FUNCTION axis — an automatic
// function's local unpacked array sized by a module parameter, next to a
// module variable of the same shape.
module sv05_func_local #(parameter int N = 4) (input logic [7:0] a, output logic [7:0] o);
  function automatic logic [7:0] f(input logic [7:0] x);
    logic [7:0] t [N];
    t[0] = x;
    return t[0];
  endfunction
  logic [7:0] mv [N];
  assign mv[0] = a;
  assign o = f(mv[0]);
endmodule
