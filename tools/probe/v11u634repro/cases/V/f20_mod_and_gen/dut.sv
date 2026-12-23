module top #(parameter int EN = 1)(output logic o);
  typedef logic [8-1:0] td_t;
  td_t [1:0] vv;
  if (EN) begin : gb
    td_t [1:0] ww;
    assign ww = '0;
  end
  assign vv = '0;
  assign o = vv[0][0];
endmodule
