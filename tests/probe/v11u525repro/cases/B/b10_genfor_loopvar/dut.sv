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
module dut(input logic [4:0] x, output logic [9:0] y);
  for (genvar g = 0; g < 2; g++) begin : gl
    p::t r;
    always_comb begin
      r = x;
      r.a[g] = 1'b1;
    end
    assign y[g*5 +: 5] = r;
  end
endmodule
