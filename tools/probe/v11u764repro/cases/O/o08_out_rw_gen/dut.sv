package pk;
  typedef struct packed {
    logic en;
    logic [3:0] cfg;
  } s_t;
  typedef enum logic [1:0] {A0, A1, A2} e_t;
  typedef logic [3:0] v_t;
endpackage
module top(
  input logic a,
  output pk::s_t [1:0] o,
  output logic [1:0] x
);
  if (1) begin : g
    assign o = '0;
  end
  for (genvar i = 0; i < 2; i++) begin : h
    assign x[i] = o[i].en;
  end
endmodule
