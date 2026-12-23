package pk;
  typedef struct { logic m; logic z; } s_t;
endpackage
module kid #(parameter type T = logic) (output logic o);
  T r;
  assign r.m = 1'b0;
  assign r.z = 1'b1;
  assign o = r.z;
endmodule
module dut (output logic o);
  kid #(.T(pk::s_t)) u (.o(o));
endmodule
