package pk;
  typedef struct packed {
    logic en;
    logic [3:0] cfg;
  } s_t;
  typedef enum logic [1:0] {A0, A1, A2} e_t;
  typedef logic [3:0] v_t;
endpackage
module top #(parameter int K = 1) (
  input logic a,
  output pk::s_t [1:0] o
);
  case (K)
    1: begin : g
      assign o = '0;
    end
    default: begin : h
      assign o = '1;
    end
  endcase
endmodule
