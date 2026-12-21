package pk;
  typedef struct packed {
    logic en;
    logic [3:0] cfg;
  } s_t;
  typedef enum logic [1:0] {A0, A1, A2} e_t;
  typedef logic [3:0] v_t;
endpackage
module top #(parameter bit R = 0) (
  input logic a,
  input pk::s_t ci,
  output pk::s_t [1:0] o
);
  if (!R) begin : gn
    assign o = '0;
  end else begin : gr
    assign o = {2{ci}};
  end
endmodule
