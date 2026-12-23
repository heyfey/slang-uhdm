module dut (output logic [1:0] o);
  typedef struct packed { logic a; logic b; } t;
  localparam t P = '0;
  t arr [2];
  always_comb begin
    arr = '{default: P};
    arr[1].b = 1'b1;
  end
  assign o = arr[1];
endmodule
