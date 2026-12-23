interface ifc #(parameter int EN = 1)();
  typedef logic [1:0] sc_t;
  if (EN) begin : gb
    sc_t [1:0] vv;
    assign vv = '0;
  end
endinterface
module top(output logic o);
  ifc u();
  assign o = 1'b0;
endmodule
