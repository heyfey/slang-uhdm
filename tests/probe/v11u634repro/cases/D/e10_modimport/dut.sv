package pk; typedef logic [1:0] sc_t; endpackage
module top #(parameter int EN = 1)(output logic o);
  import pk::*;
  if (EN) begin : gb
    sc_t [1:0] vv;
    assign vv = '0;
  end
  assign o = 1'b0;
endmodule
