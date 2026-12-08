module child #(parameter int size = 4) (output logic [3:0] o);
  typedef logic [size-1:0] v_t;
  child3 #(v_t) c();
  assign o = '0;
endmodule
module child3 #(parameter type T = logic, parameter T P = '0) ();
endmodule
module top #(parameter logic [3:0] X = '{0, 1, 0, 1}) (output logic [3:0] o);
  child3 #(.T(logic [3:0]), .P(~X)) u();
  assign o = '0;
endmodule
