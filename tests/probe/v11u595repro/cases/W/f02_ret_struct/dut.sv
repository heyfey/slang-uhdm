typedef struct packed { int a; } s_t;
interface class ic;
  pure virtual function s_t f();
endclass
module dut (output int o);
  s_t r;
  initial begin r = 0; o = r.a; end
endmodule
