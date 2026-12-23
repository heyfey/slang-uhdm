module dut (output logic [1:0] o);
  typedef struct packed { logic a; logic b; } t;
  localparam t P = '0;
  t v;
  always_comb v = P;
  assign o = v;
endmodule
