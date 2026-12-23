module top #(parameter int EN = 1)(output logic o);
  typedef bit [3:0] sc_t;
  if (EN) begin : gb
    sc_t [1:0] vv;
    assign vv = '0;
  end
  assign o = 1'b0;
endmodule
