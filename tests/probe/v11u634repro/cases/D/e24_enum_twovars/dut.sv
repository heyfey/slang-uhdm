module top #(parameter int EN = 1)(output logic o);
  typedef enum logic [1:0] { EA, EB } sc_t;
  if (EN) begin : gb
    sc_t [1:0] vv, ww;
    assign vv = '0;
  end
  assign o = 1'b0;
endmodule
