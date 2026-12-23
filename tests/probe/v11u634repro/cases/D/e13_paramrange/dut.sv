module top #(parameter int EN = 1)(output logic o);
  typedef logic [1:0] sc_t;
  localparam int N = 3;
  if (EN) begin : gb
    sc_t [N-1:0] vv;
    assign vv = '0;
  end
  assign o = 1'b0;
endmodule
