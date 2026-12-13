typedef logic [7:0] byte_t;
typedef byte_t [1:0] duo_t;
function automatic duo_t swap(input duo_t x);
  return {x[0], x[1]};
endfunction
module leaf (input duo_t a, output duo_t y);
  duo_t t;
  assign t = {a[0], a[1]};
  assign y = t;
endmodule
module top (input duo_t a, input logic [15:0] b, output duo_t y0, y1);
  leaf u0 (.a(a), .y(y0));
  leaf u1 (.a(b), .y(y1));
endmodule
