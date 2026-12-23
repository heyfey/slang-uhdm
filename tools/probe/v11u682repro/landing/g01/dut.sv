module top #(parameter int N = 4) (input logic [7:0] pf, input logic s, output logic [7:0] o);
  typedef logic [1:0][3:0] t;
  typedef struct packed { logic [3:0] h; logic [3:0] l; } st_t;
  typedef enum logic [1:0] { A, B, C } en_t;
  typedef t tt;
  typedef logic [N-1:0][1:0] pn_t;
  for (genvar x = 0; x < 3; x++) begin : g
    t a [2];
    st_t sa [2];
    en_t ea [0:1];
    tt ta [2][3];
    pn_t pa [2];
    assign a[0] = pf;
    assign sa[1] = pf;
  end
  if (N == 4) begin : gi
    t a [2];
    assign a[1][0] = pf[3:0];
  end else begin : ge
    t a [2];
  end
  case (N)
    4: begin : gc t a [2]; end
    default: begin : gd t a [2]; end
  endcase
  if (1) begin : n1
    for (genvar y = 0; y < 2; y++) begin : n2
      if (1) begin : n3
        t a [2];
        assign a[y][1] = pf[7:4];
      end
    end
  end
  assign o = g[0].a[0] ^ gi.a[1] ^ {4'h0, n1.n2[1].n3.a[1][1]};
endmodule
