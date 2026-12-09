package pk; localparam int W = 8; endpackage
module top #(parameter int EN = 1)(output logic o);
  typedef logic [pk::W-1:0] td_t;
  if (EN) begin : gb
    td_t [1:0] vv;
    assign vv = '0;
  end
  assign o = 1'b0;
endmodule
