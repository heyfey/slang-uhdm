// a $unit function with locals, a typedef'd return and a struct argument
typedef logic [7:0] byte_t;
typedef struct packed { logic [3:0] hi; logic [3:0] lo; } pr_t;
function automatic byte_t f(pr_t p);
  byte_t acc;
  int i;
  acc = '0;
  for (i = 0; i < 4; i++) acc[i] = p.hi[i] ^ p.lo[i];
  return acc;
endfunction
module dut(input pr_t a, output byte_t z);
  always_comb z = $unit::f(a);
endmodule
