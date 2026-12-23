package p1;
  typedef union packed {
    logic [7:0] a;
    logic [7:0] b;
  } u_t;
  u_t uv;
endpackage
module top(output logic [7:0] o);
  import p1::uv;
  assign o = uv;
endmodule
