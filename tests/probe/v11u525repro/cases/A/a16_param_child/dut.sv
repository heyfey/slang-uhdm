package p;
  typedef struct packed { logic [3:0] a; logic b; } t;
  typedef t ta;
  typedef ta taa;
  typedef logic [3:0] w_t;
  typedef struct packed { w_t a; reg b; } tw;
  typedef struct packed { logic [1:0][1:0] a; logic b; } tpd;
  typedef struct packed signed { logic [3:0] a; logic b; } tsg;
  typedef struct packed { logic [3:0] a; logic [1:0] e; } tenumless;
  typedef struct { logic [3:0] a; logic b; } tu;
endpackage
module child #(parameter int N = 2) (input logic [4:0] x, output logic [4:0] y);
  p::t m [N];
  for (genvar g = 0; g < N; g++) begin : f
    assign m[g] = x ^ g;
  end
  assign y = m[0] ^ m[N-1];
endmodule
module dut(input logic [4:0] x, output logic [4:0] y0, y1);
  child #(2) c0(.x(x), .y(y0));
  child #(3) c1(.x(x), .y(y1));
endmodule
