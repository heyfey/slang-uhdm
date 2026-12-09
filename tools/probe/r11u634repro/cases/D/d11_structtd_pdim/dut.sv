module dut(output logic [3:0] y);
  typedef struct packed { logic a; logic b; } s_t;
  if (1) begin : g
    s_t [1:0] be;
    assign be = '1;
    assign y = be;
  end
endmodule
