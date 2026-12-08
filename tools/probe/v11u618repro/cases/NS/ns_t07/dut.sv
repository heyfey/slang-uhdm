module child #(parameter int size = 4, parameter logic [3:0][size-1:0] P = '0) (output logic [3:0] o);
  assign o = P[0];
endmodule
module top #(parameter logic [15:0] X = '{16{1'b1}}) (output logic [3:0] o);
  child #(.P(~X)) u(.o(o));
endmodule
