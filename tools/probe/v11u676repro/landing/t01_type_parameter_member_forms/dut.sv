module mid #(parameter type T = logic [3:0]) (input logic [7:0] d, output logic [7:0] c0, output logic [7:0] c1, output logic [7:0] c2 [2]);
  typedef struct packed { T a; logic [3:0] b; } mod_t;
  if (1) begin : g
    struct packed { T a; logic [3:0] b; } k;
    typedef struct packed { T a; logic [3:0] b; } gen_t;
    gen_t j;
    mod_t m;
    always_comb begin
      k.a = d[3:0]; k.b = d[7:4];
      j.a = d[7:4]; j.b = d[3:0];
      m = d;
    end
    assign c0 = k ^ j;
    assign c1 = m;
  end
  for (genvar i = 0; i < 2; i++) begin : h
    mod_t n;
    always_comb n = d;
    assign c2[i] = n;
  end
endmodule
module top (input logic [7:0] d, output logic [7:0] a0, output logic [7:0] a1, output logic [7:0] a2 [2], output logic [7:0] b0, output logic [7:0] b1, output logic [7:0] b2 [2]);
  typedef logic [3:0] n_t;
  mid u0 (.d(d), .c0(a0), .c1(a1), .c2(a2));
  mid #(.T(n_t)) u1 (.d(d), .c0(b0), .c1(b1), .c2(b2));
endmodule
