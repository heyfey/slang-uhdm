package q2;
  typedef logic [1:0] ut_e;
  typedef ut_e [0:2] row_t;
  typedef logic [5:0] flat_t;
  typedef struct packed { logic [2:0] a; logic [2:0] b; } st_t;
  typedef enum logic [5:0] { E0 = 6'd21, E1 = 6'd42 } en_t;
  typedef struct packed {
    logic [3:0]  pad;
    row_t [0:1] M;
  } impl_t;
  localparam impl_t IMPL = '{pad: 4'h9, M: {2'b01, 2'b01, 2'b01, 2'b10, 2'b10, 2'b10}};
endpackage

module leaf #(parameter q2::row_t UT = '0) (output logic [5:0] o);
  assign o = UT;
endmodule
module top (output logic [5:0] o);
  for (genvar g = 0; g < 1; g++) begin : gg
    localparam q2::row_t UT = q2::IMPL.M[g];
    leaf #(.UT(UT)) u (.o(o));
  end
endmodule
