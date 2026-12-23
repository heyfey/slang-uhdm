typedef struct packed { logic [6:0] d; logic w; } o_t;
function automatic logic [6:0] f1(input o_t arr []);
  return arr[0].d;
endfunction
module dut(input logic [7:0] x, output logic [6:0] f);
  o_t a [];
  always_comb begin
    a = new[1];
    a[0] = x;
    f = f1(a);
  end
endmodule
