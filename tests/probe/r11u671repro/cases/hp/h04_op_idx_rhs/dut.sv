module dut (output logic o);
  typedef struct packed { logic a; logic b; } t;
  localparam int N = 4;
  t arr [N];
  always_comb begin
    arr[0] = '0; arr[1] = '0; arr[2] = '0; arr[3] = '1;
  end
  assign o = arr[N - 1].b;
endmodule
