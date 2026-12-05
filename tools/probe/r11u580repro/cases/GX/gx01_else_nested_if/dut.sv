// RESIDUE (r11u580, not a law of this pass) — else branch holding a nested if-generate: the ELAB gen scopes are named work@top.c, golden work@top.b.c (gen_scope nesting; $unit binding agrees)
parameter int unsigned P = 1;
module top(output logic [3:0] o);
  if (P == 0) begin : a
    assign o = 0;
  end else begin : b
    if (P == 1) begin : c
      assign o = 1;
    end else begin : d
      assign o = 2;
    end
  end
endmodule
