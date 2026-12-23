module dut (output logic [1:0] o);
  typedef struct packed { logic a; logic b; } t;
  localparam t P = '0;
  t arr [2];
  always_comb begin
    arr = '{default: P};
  end
  assign o = arr[0];
endmodule
