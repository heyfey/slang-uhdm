typedef struct packed { byte a; byte b; } p_t;
interface class ic;
  pure virtual function void f(int k, p_t y);
  pure virtual task t(p_t z);
endclass
module dut (output byte o);
  p_t r;
  initial begin r = 0; o = r.b; end
endmodule
