module sub(output logic [2:0] o);
  typedef struct packed {
    logic a;
    logic [1:0] b;
  } ctrl_t;
  localparam ctrl_t D = '0;
  ctrl_t m [2];
  always_comb begin
    m = '{default: D};
  end
  assign o = m[1];
endmodule
module top(output logic [2:0] o1, o2, o3);
  sub u1(o1);
  sub u2(o2);
  sub u3(o3);
endmodule
