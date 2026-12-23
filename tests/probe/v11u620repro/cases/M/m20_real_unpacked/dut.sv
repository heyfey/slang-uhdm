package pk;
  typedef struct { real m; logic z; } s_t;
endpackage
module kid #(parameter type T = logic) (output logic o);
  T r;
  initial r.m = 1.0;
  assign r.z = 1'b1;
  assign o = r.z;
endmodule
module dut (output logic o);
  kid #(.T(pk::s_t)) u (.o(o));
endmodule
