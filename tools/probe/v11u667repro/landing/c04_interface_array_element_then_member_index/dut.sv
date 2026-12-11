typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
interface ifa;
  s_t arr [4];
  logic [1:0] idx;
endinterface
module top(input logic [1:0] s, output logic [3:0] o, output logic [3:0] q [2]);
  ifa u [2] ();
  assign o = u[1].arr[s].a;
  for (genvar i = 0; i < 2; i++) begin : g
    assign q[i] = u[i].arr[s].b;
  end
endmodule
