package pk; parameter int W = 4; endpackage
module child (output logic [3:0] o);
  parameter bit [pk::W-1:0] P = '0;
  assign o = P;
endmodule
module top #(parameter logic [3:0] X = '{0, 1, 0, 1}) (output logic [3:0] o);
  child #(.P(~X)) u(.o(o));
endmodule
