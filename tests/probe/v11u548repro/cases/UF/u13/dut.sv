typedef struct packed { logic [6:0] d; logic w; } o_t;
function automatic logic f1(output o_t arr [2], input logic [7:0] v);
  arr[0] = v; arr[1] = ~v;
  return 1'b1;
endfunction
module dut(input logic [7:0] x, output logic [6:0] f);
  o_t a [2];
  logic k;
  always_comb begin
    k = f1(a, x);
    f = a[1].d;
  end
endmodule
