typedef struct packed { logic [3:0] f; } in_t;
typedef struct packed { in_t [1:0] i; logic v; } req_t;
module dut(input req_t a [3], input logic [1:0] k, input logic j, output int w);
  assign w = $countones(a[k].i[j].f);
endmodule
