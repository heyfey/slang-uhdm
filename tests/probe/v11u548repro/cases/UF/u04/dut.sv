typedef struct packed { logic [6:0] d; logic w; } o_t;
function automatic logic [6:0] f1(input o_t arr [2][3]);
  return arr[1][2].d;
endfunction
module dut(input logic [7:0] x, output logic [6:0] f);
  o_t a [2][3];
  always_comb begin
    a = '{default: x};
    f = f1(a);
  end
endmodule
