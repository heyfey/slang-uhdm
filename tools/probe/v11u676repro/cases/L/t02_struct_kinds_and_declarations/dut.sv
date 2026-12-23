package p;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } pk_t;
endpackage
module mid #(parameter type T = logic [3:0]) (input logic [7:0] d, output logic [7:0] c [6]);
  if (1) begin : g
    typedef struct packed { T a; logic [3:0] b; } gen_t;
    typedef union packed { gen_t s; logic [7:0] r; } un_t;
    typedef struct { T a; logic [3:0] b; } up_t;
    p::pk_t   k0;
    un_t      k1;
    up_t      k2;
    gen_t     k3 [2];
    var gen_t k4;
    wire gen_t k5;
    always_comb begin
      k0 = d;
      k1.r = d;
      k2.a = d[3:0]; k2.b = d[7:4];
      k3[0] = d; k3[1] = ~d;
      k4 = d;
    end
    assign k5 = d;
    assign c[0] = k0;
    assign c[1] = k1;
    assign c[2] = {k2.a, k2.b};
    assign c[3] = k3[1];
    assign c[4] = k4;
    assign c[5] = k5;
  end
endmodule
module top (input logic [7:0] d, output logic [7:0] c [6]);
  mid u (.d(d), .c(c));
endmodule
