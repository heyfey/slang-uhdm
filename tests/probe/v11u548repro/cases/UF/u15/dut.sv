typedef struct packed { logic [6:0] d; logic w; } o_t;
task automatic t1(input o_t v, output logic [6:0] r);
  r = v.d;
endtask
module dut(input logic [7:0] x, output logic [6:0] f);
  o_t a;
  always_comb begin
    a = x;
    t1(a, f);
  end
endmodule
