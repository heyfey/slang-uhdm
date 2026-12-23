package pk;
  typedef struct packed {
    logic en;
    logic [3:0] cfg;
  } s_t;
  typedef enum logic [1:0] {A0, A1, A2} e_t;
  typedef logic [3:0] v_t;
endpackage
module top(
  input pk::s_t [1:0] i,
  output logic [1:0] x
);
  if (1) begin : g
    assign x = {i[1].en, i[0].en};
  end
endmodule
