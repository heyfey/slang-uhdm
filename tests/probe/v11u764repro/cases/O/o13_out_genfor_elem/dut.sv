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
  output pk::s_t [1:0] o
);
  for (genvar i = 0; i < 2; i++) begin : g
    assign o[i] = '0;
  end
endmodule
