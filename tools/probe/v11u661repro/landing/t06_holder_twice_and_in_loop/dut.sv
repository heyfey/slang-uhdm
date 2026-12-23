module holder(input logic [2:0] d, output logic q);
  if (1) begin : g
    typedef struct packed { logic [1:0] a; } in_t;
    typedef struct packed { in_t x; logic z; } out_t;
    out_t v;
    assign v = d;
  end
  assign q = g.v.x.a[1] ^ g.v.z;
endmodule
module top(input logic [3:0] d, output logic [3:0] o);
  for (genvar i = 0; i < 2; i++) begin : l
    holder h (.d(d[2:0]), .q(o[i]));
  end
  holder h1 (.d(d[3:1]), .q(o[2]));
  holder h2 (.d(~d[2:0]), .q(o[3]));
endmodule
