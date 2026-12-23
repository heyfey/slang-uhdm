module dut(input logic [7:0] a, output logic [7:0] y);
  typedef struct packed { logic [3:0] hi; logic [3:0] lo; } pr_t;
  function automatic pr_t f(input logic [7:0] x);
    f = 8'h00;
    f.hi = x[3:0];
    f.lo = x[7:4];
  endfunction
  localparam pr_t P = f(8'h12);
  assign y = f(a) ^ P;
endmodule
