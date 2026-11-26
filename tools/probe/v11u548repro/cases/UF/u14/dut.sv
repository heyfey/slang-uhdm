typedef struct packed { logic [6:0] d; logic w; } o_t;
task automatic t1(input o_t arr [2], output logic [6:0] r);
  r = arr[1].d;
endtask
module dut(input logic [15:0] x, output logic [6:0] f);
  o_t a [2];
  always_comb begin
    a[0] = x[7:0]; a[1] = x[15:8];
    t1(a, f);
  end
endmodule
