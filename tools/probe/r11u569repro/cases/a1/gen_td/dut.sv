module dut #(parameter int W = 8) (output logic [31:0] o);
  if (1) begin : g
    typedef logic [W-1:0] t_t;
    typedef struct packed { t_t a; logic b; } s_t;
    s_t x;
    assign o = x;
  end
endmodule
