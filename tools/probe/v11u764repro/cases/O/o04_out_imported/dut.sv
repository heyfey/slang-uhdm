package pk;
  typedef struct packed {
    logic en;
    logic [3:0] cfg;
  } s_t;
  typedef enum logic [1:0] {A0, A1, A2} e_t;
  typedef logic [3:0] v_t;
endpackage
module top import pk::*; (
  input logic a,
  output s_t [1:0] o
);
  if (1) begin : g
    assign o = '0;
  end
endmodule
