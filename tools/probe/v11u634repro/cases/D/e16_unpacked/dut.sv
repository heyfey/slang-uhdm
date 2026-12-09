module top #(parameter int EN = 1)(output logic o);
  typedef logic [1:0] sc_t;
  if (EN) begin : gb
    sc_t vv [2];
    assign vv = '{default:'0};
  end
  assign o = 1'b0;
endmodule
