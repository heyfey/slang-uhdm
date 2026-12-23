module dut (output logic [1:0] o);
  typedef struct packed { logic a; logic b; } t;
  localparam t P = '0;
  assign o = P;
endmodule
