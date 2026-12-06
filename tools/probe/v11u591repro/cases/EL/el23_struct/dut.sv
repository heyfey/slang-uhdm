module dut(output logic o);
  typedef struct { real r; time t; int i; } s_t;
  class C;
    s_t s = '{4'h1, 4'h2, 4'h3};
  endclass
  C c = new;
  assign o = 1'b0;
endmodule
