package q;
  typedef struct packed { logic [15:0] data; logic last; } beat_t;
  function automatic beat_t f(input logic [7:0] x, input logic [3:0] y);
    beat_t bb [2];
    bb[0] = '0; bb[1] = '0;
    bb[1].data[y*2 +: 8] = x;
    return bb[1];
  endfunction
endpackage
module dut (input logic [7:0] v, input logic [3:0] k, output logic [16:0] q);
  assign q = q::f(v, k);
endmodule
