typedef struct packed { logic [6:0] d; logic w; } o_t;
function automatic logic [6:0] f1(input o_t arr [$]);
  return arr[0].d;
endfunction
module dut(input logic [7:0] x, output logic [6:0] f);
  o_t q [$];
  always_comb begin
    q.push_back(x);
    f = f1(q);
  end
endmodule
