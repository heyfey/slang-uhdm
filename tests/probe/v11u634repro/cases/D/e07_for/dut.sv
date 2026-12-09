module top #(parameter int EN = 1)(output logic o);
  typedef logic [1:0] sc_t;
  for (genvar gi = 0; gi < 2; gi++) begin : gb
    sc_t [1:0] vv;
    assign vv = '0;
  end
  assign o = 1'b0;
endmodule
