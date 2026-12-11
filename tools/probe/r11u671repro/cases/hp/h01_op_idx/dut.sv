module dut (output logic o);
  typedef struct packed { logic a; logic b; } t;
  localparam int N = 4;
  t arr [N];
  always_comb begin
    arr[0] = '0; arr[1] = '0; arr[2] = '0; arr[3] = '0;
    arr[N - 1].b = 1'b1;
  end
  assign o = arr[3].b;
endmodule
