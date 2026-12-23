module top(output logic [2:0] o);
  typedef enum logic [2:0] {A, B, C} ctrl_t;
  localparam ctrl_t D = B;
  ctrl_t m [2];
  always_comb begin
    m = '{default: D};
  end
  assign o = m[1];
endmodule
