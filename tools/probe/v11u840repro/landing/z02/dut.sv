package p;
  typedef struct packed { logic [3:0] h; logic [3:0] l; } s_t;
endpackage
module top import p::*; #(parameter int N = 3) (
  input  s_t         s [N],
  output logic [8:0] y [N],
  output logic [1:0] k [N]
);
  for (genvar i = 0; i < N; i++) begin : g
    if (i % 2 == 0) begin : e
      assign y[i] = ($bits(s[i]) + 1)'(i);
    end else begin : o
      assign y[i] = ($bits(s[i].h) + $bits(s[i].l) + 1)'(s[i]);
    end
    assign k[i] = $clog2(N)'(i);
  end
endmodule
