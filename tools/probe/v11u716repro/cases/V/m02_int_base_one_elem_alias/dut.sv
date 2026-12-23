package pw;
  typedef enum { W0, W1, W2 = 100 } wide_e;
  typedef wide_e [2:0] wide_arr_t;
  typedef enum logic [2:0] { T0 = 3'd0, T5 = 3'd5, T7 = 3'd7 } t_e;
  typedef t_e [0:0] one_arr_t;
  typedef t_e [0:4] five_arr_t;
  typedef five_arr_t five_alias_t;
endpackage
module top #(
  parameter pw::wide_arr_t WA = '{pw::W2, pw::W0, pw::W1},
  parameter pw::one_arr_t ONE = '{pw::T7},
  parameter pw::five_arr_t FIVE = '{pw::T7, pw::T5, pw::T0, pw::T7, pw::T5},
  parameter pw::five_alias_t ALIAS = '{default: pw::T5}
) (input logic [4:0] i, output logic [4:0] o, output logic w);
  assign w = (WA[0] == pw::W1) & (ONE[0] == pw::T7);
  for (genvar k = 0; k < 5; k++) begin : g
    if (FIVE[k] == pw::T7) begin : hi
      assign o[k] = i[k];
    end else begin : lo
      assign o[k] = ALIAS[k] == pw::T5 ? ~i[k] : 1'b0;
    end
  end
endmodule
