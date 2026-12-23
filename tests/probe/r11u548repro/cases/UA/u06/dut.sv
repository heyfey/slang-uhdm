typedef struct packed { logic [6:0] d; logic w; } o_t;
function automatic logic [6:0] f1(input o_t arr [2]);
  return arr[1].d;
endfunction
module dut(input logic [15:0] x, output logic [6:0] f);
  o_t v;
  assign v = x[7:0];
  o_t a [2];
  always_comb begin
    a[0] = v; a[1] = x[15:8];
    f = f1(a);
  end
endmodule
