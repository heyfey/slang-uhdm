typedef struct packed { logic [6:0] d; logic w; } o_t;
task automatic t1(output o_t v, input logic [7:0] x);
  v = x;
endtask
module dut(input logic [7:0] x, output logic [6:0] f);
  o_t a;
  always_comb begin
    t1(a, x);
    f = a.d;
  end
endmodule
