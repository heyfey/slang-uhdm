typedef struct packed { logic [6:0] d; logic w; } o_t;
function automatic void f1(ref o_t arr [2], input logic [7:0] v);
  arr[1] = v;
endfunction
module dut(input logic [7:0] x, output logic [6:0] f);
  o_t a [2];
  always_comb begin
    a[0] = '0;
    f1(a, x);
    f = a[1].d;
  end
endmodule
