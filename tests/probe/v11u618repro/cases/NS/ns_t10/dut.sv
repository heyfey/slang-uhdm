module child #(parameter int size = 4) (output logic [3:0] o);
  typedef logic [size-1:0] v_t;
  child2 #(.P(4'h3)) c();
  assign o = '0;
endmodule
module child2 #(parameter int size = 4, parameter logic [size-1:0] P = '0) ();
endmodule
module top #(parameter logic [3:0] X = '{0, 1, 0, 1}) (output logic [3:0] o);
  child2 #(.size(4), .P(~X)) u();
  assign o = '0;
endmodule
