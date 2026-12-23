module top (output logic [1:0] o);
  typedef struct packed { logic a; logic b; } s_t;
  localparam s_t D = 2'b10;
  s_t arr [2];
  always_comb begin
    arr = '{default: D};
    arr[0].a = 1'b1;
  end
  assign o = arr[0];
endmodule
