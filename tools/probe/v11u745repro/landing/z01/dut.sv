package p;
  typedef enum logic [1:0] { KA, KB, KC } kind_e;
  typedef struct packed {
    kind_e      kind;
    logic [3:0] page;
    logic [7:0] addr;
  } info_t;
  parameter int N = 3;
  parameter info_t [N-1:0] Tab = '{
    '{kind: KC, page: 4'd9, addr: 8'h30},
    '{kind: KB, page: 4'd5, addr: 8'h20},
    '{kind: KA, page: 4'd1, addr: 8'h10}
  };
  parameter info_t One = '{kind: KB, page: 4'd5, addr: 8'h20};
endpackage
module leaf import p::*; #(parameter info_t Sel = One, parameter int W = 4)
  (input logic [7:0] d, output logic [7:0] q, output logic [2:0] hit);
  for (genvar k = 0; k < N; k++) begin : g_k
    if (Tab[k] == Sel) begin : g_same
      assign hit[k] = d[k];
    end else if (Tab[k].kind == KA) begin : g_ka
      assign hit[k] = 1'b0;
    end else begin : g_other
      assign hit[k] = 1'b1;
    end
  end
  if (W > 2) begin : g_w
    if (Tab[1] == One) begin : g_one
      assign q = d;
    end else begin : g_not
      assign q = ~d;
    end
  end else begin : g_n
    case (Tab[0].kind)
      KA: begin : c_a assign q = 8'h00; end
      default: begin : c_d assign q = 8'hFF; end
    endcase
  end
endmodule
module top import p::*; (input logic [7:0] d, output logic [7:0] q0, q1, q2, output logic [2:0] h0, h1, h2);
  leaf u0 (.d(d), .q(q0), .hit(h0));
  leaf #(.Sel(Tab[2])) u1 (.d(d), .q(q1), .hit(h1));
  leaf #(.Sel('{kind: KC, page: 4'd9, addr: 8'h30}), .W(2)) u2 (.d(d), .q(q2), .hit(h2));
endmodule
