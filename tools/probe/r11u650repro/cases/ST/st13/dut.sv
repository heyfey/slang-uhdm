module dut (output logic [1:0] o);
  typedef struct packed { logic x; logic y; } s_t;
  localparam s_t D = 2'b10;
  if (1) begin : g
    s_t arr [2];
    assign arr[0] = D;
    assign o = arr[0];
  end
endmodule
