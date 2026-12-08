module child (output logic [3:0] o);
  parameter bit [3:0] P = '0;
  assign o = P;
endmodule
module top #(parameter logic [3:0] X = '{0, 1, 0, 1}) (output logic [3:0] o1, output logic [3:0] o2);
  child #(.P(~X)) u1(.o(o1));
  child #(.P(~X)) u2(.o(o2));
endmodule
