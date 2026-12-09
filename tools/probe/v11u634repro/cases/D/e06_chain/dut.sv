module top #(parameter int EN = 1)(output logic o);
  typedef logic [1:0] s0_t;
  typedef s0_t sc_t;
  if (EN) begin : gb
    sc_t [1:0] vv;
    assign vv = '0;
  end
  assign o = 1'b0;
endmodule
