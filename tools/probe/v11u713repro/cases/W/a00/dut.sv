typedef logic [7:0] byte_t;
typedef byte_t [1:0] duo_t;
typedef struct packed { duo_t d; logic v; } rec_t;
function automatic duo_t swap(input duo_t x);
  return {x[0], x[1]};
endfunction
module leaf (input duo_t a, output duo_t y, output rec_t rr);
  duo_t t;
  assign t = swap(a);
  assign y = t;
  assign rr = '{d: t, v: 1'b1};
endmodule
module top (input duo_t a, input logic [15:0] b, output duo_t y0, y1, output rec_t r0, r1);
  leaf u0 (.a(a), .y(y0), .rr(r0));
  leaf u1 (.a(b), .y(y1), .rr(r1));
endmodule
