module dut (output logic o);
  typedef struct packed { logic a; logic b; } t;
  localparam int N = 4;
  t arr [N];
  assign arr[N - 1].b = 1'b1;
  assign o = arr[3].b;
endmodule
