module dut(input logic [3:0] a, output logic [31:0] q);
  typedef struct packed { logic [1:0][3:0] c; } b_t;
  typedef struct packed { b_t b; logic [3:0] z; } a_t;
  typedef struct packed { a_t [1:0] a; logic [3:0] y; } l_t;
  if (1) begin : g
    l_t l;
    always_comb begin l = '0; l.a[1].b.c[0] = a; end
    assign q = l;
  end
endmodule
