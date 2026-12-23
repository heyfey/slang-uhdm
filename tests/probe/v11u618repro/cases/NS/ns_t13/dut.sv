package pk; parameter int W = 4; typedef logic [W-1:0] v_t; endpackage
module child #(parameter pk::v_t P = '0) (output logic [3:0] o);
  assign o = P;
endmodule
module top #(parameter logic [3:0] X = '{0, 1, 0, 1}) (output logic [3:0] o);
  child #(.P(~X)) u(.o(o));
endmodule
