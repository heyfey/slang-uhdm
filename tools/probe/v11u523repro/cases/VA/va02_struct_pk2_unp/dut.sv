typedef struct packed { logic [2:0] k; logic v; } fl_t;
module top(input logic [3:0] d, output logic [15:0] o);
  fl_t [1:0][1:0] q [2];
  always_comb begin
    q[0] = '0;
    q[1] = '0;
    q[0][1][0].k = d[2:0];
    q[1][0][1].v = d[3];
  end
  assign o = q[0] ^ q[1];
endmodule
