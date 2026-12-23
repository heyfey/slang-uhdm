module top (output logic [1:0] o);
  typedef struct packed { logic a; logic b; } s_t;
  localparam s_t D = '{a: 1'b0, b: 1'b1};
  s_t arr [2];
  always_comb begin
    arr = '{default: D};
    arr[0].a = 1'b1;
  end
  assign o = arr[0];
endmodule
