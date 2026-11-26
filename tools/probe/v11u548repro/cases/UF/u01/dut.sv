typedef struct packed { logic [6:0] d; logic w; } o_t;
task automatic t1(output o_t arr [2], input logic [7:0] v);
  arr[0] = v; arr[1] = ~v;
endtask
module dut(input logic [7:0] x, output logic [6:0] f);
  o_t a [2];
  always_comb begin
    t1(a, x);
    f = a[1].d;
  end
endmodule
