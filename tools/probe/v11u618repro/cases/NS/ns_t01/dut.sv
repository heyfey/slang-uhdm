module child #(parameter int size = 4, parameter bit [size-1:0] P0 = '0) (output logic [3:0] o);
  typedef bit [size-1:0] v_t;
  assign o = P0;
endmodule
module child2 #(parameter int size = 4) (output logic [3:0] o);
  typedef bit [size-1:0] v_t;
  assign o = '0;
endmodule
module top #(parameter logic [3:0] X = '{0, 1, 0, 1}) (output logic [3:0] o);
  child #(.P0(~X)) u(.o(o));
endmodule
