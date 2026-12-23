typedef struct packed { logic [6:0] d; logic w; } o_t;
function automatic logic [6:0] f1(input o_t arr [2], input o_t b);
  return arr[1].d ^ b.d;
endfunction
module dut(input logic [15:0] x, output logic [6:0] f);
  o_t a [2];
  o_t c;
  always_comb begin
    a[0] = x[7:0]; a[1] = x[15:8]; c = x[7:0];
    f = f1(a, c);
  end
endmodule
