module top #(parameter S = 2)(output logic [31:0] o);
  typedef enum {A, B, C = S, D} e_t;
  e_t e;
  logic m;
  always_comb begin
    case (e)
      C: m = 1'b1;
      default: m = 1'b0;
    endcase
  end
  assign o = e;
endmodule
