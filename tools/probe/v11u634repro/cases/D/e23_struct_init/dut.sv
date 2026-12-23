module top #(parameter int EN = 1)(output logic o);
  typedef struct packed { logic a; logic b; } sc_t;
  if (EN) begin : gb
    sc_t [1:0] vv = '0;
    assign vv = '0;
  end
  assign o = 1'b0;
endmodule
