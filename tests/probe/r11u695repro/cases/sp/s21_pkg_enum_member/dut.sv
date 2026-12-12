package p;
  typedef enum logic [1:0] {A, B, C} e_t;
endpackage
module top(output logic [3:0] o);
  typedef struct packed {
    logic a;
    p::e_t b;
    logic c;
  } ctrl_t;
  localparam ctrl_t D = '0;
  ctrl_t m [2];
  always_comb begin
    m = '{default: D};
  end
  assign o = m[1];
endmodule
